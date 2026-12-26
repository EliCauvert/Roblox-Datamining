-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local PromiseModule = require(Parent.Promise)
local StatusCodes = require(Parent.Http).StatusCodes
local CreatorApiHttpModule = require(DataHydration.creatorApiHttp)
local _ = require(script.Parent.GamePassConfigTypes)
local IncompleteListCodeModule = require(script.Parent.incompleteListCode)
local FFlagDataHydrationPreserveIncompleteCatalogResultsModule = require(DataHydration.Flags.FFlagDataHydrationPreserveIncompleteCatalogResults)

local function collectionUrl(BaseUrlResult, p1): string
	return ("%s/game-passes/v1/universes/%d/game-passes"):format(BaseUrlResult, p1)
end

local function passUrl(BaseUrlResult, p1, GamePassId): string
	return ("%s/%d"):format(("%s/game-passes/v1/universes/%d/game-passes"):format(BaseUrlResult, p1), GamePassId)
end

local function requestParts(p1)
	-- upvalues: CreatorApiHttpModule (copy)
	local List = {}
	
	if p1.name ~= nil then
		table.insert(List, { name = "name", value = p1.name })
	end
	if p1.description ~= nil then
		table.insert(List, { name = "description", value = p1.description })
	end
	if p1.priceInRobux ~= nil then
		table.insert(List, { name = "price", value = tostring(p1.priceInRobux) })
	end
	if p1.isForSale ~= nil then
		table.insert(List, { name = "isForSale", value = tostring(p1.isForSale) })
	end
	if p1.isManagedPricingEnabled ~= nil then
		table.insert(List, {
			name = "isManagedPricingEnabled",
			value = tostring(p1.isManagedPricingEnabled)
		})
	end
	if p1.imageFile ~= nil then
		table.insert(List, CreatorApiHttpModule.imagePart(p1.imageFile))
	end
	return List
end

local function listPage(p1, PageToken, p2)
	-- upvalues: CreatorApiHttpModule (copy), collectionUrl (copy)
	local WithQueryResult = CreatorApiHttpModule.withQuery(("%s/creator"):format(collectionUrl(CreatorApiHttpModule.baseUrl(p2), p1)), { pageToken = PageToken })
	
	return CreatorApiHttpModule.get(p2, WithQueryResult, "game-pass.list", function(p3)
		return p3
	end)
end

return {
	list = function(p1, p2)
		-- upvalues: listPage (copy), FFlagDataHydrationPreserveIncompleteCatalogResultsModule (copy), PromiseModule (copy), IncompleteListCodeModule (copy)
		local GamePasses = {}
		local T = {}
		local T1 = {}
		
		local function fetchNext(NextPageToken, A)
			-- upvalues: listPage (upval), p1 (copy), p2 (copy), FFlagDataHydrationPreserveIncompleteCatalogResultsModule (upval), T1 (copy), GamePasses (copy), T (copy), PromiseModule (upval), IncompleteListCodeModule (upval), fetchNext (copy)
			return listPage(p1, NextPageToken, p2):andThen(function(Result)
				-- upvalues: FFlagDataHydrationPreserveIncompleteCatalogResultsModule (upval), T1 (upval), GamePasses (upval), T (upval), A (copy), PromiseModule (upval), IncompleteListCodeModule (upval), fetchNext (upval)
				for _, GamePass in Result.gamePasses do
					if FFlagDataHydrationPreserveIncompleteCatalogResultsModule then
						assert(not T1[GamePass.gamePassId], "Game Pass list contains a duplicate ID")
						T1[GamePass.gamePassId] = true
					end
					table.insert(GamePasses, GamePass)
				end
				local NextPageToken = Result.nextPageToken
				
				if NextPageToken == nil or NextPageToken == "" then
					return { gamePasses = GamePasses }
				elseif T[NextPageToken] or A >= 50 then
					return PromiseModule.reject({
						code = IncompleteListCodeModule,
						message = if T[NextPageToken] then "Repeated page token" else "Page limit reached",
						gamePasses = GamePasses,
						nextPageToken = NextPageToken
					})
				else
					T[NextPageToken] = true
					
					return fetchNext(NextPageToken, A + 1)
				end
			end)
		end
		
		return fetchNext(nil, 1)
	end,
	get = function(p3, CreatorName, p4)
		-- upvalues: CreatorApiHttpModule (copy), passUrl (copy)
		return CreatorApiHttpModule.get(p4, ("%s/creator"):format(passUrl(CreatorApiHttpModule.baseUrl(p4), p3, CreatorName)), "game-pass.get", function(p5)
			-- upvalues: CreatorName (copy)
			assert(p5.gamePassId == CreatorName, "Game Pass response ID does not match the requested ID")
			
			return p5
		end)
	end,
	batchGet = function(p3, GamePassIds, p4)
		-- upvalues: CreatorApiHttpModule (copy), collectionUrl (copy)
		return CreatorApiHttpModule.json(CreatorApiHttpModule.mutatingNetwork(p4), "POST", ("%s/creator:batchGet"):format(collectionUrl(CreatorApiHttpModule.baseUrl(p4), p3)), { gamePassIds = GamePassIds }, "game-pass.batch-get", CreatorApiHttpModule.jsonDecoder(function(p5)
			-- upvalues: GamePassIds (copy)
			local T = {}
			
			for _, GamePassId in GamePassIds do
				T[GamePassId] = true
			end
			for _, GamePass in p5.gamePasses do
				assert(T[GamePass.gamePassId], "Game Pass batch contains an unexpected or duplicate ID")
				T[GamePass.gamePassId] = nil
			end
			return p5
		end))
	end,
	create = function(p6, p7, p8)
		-- upvalues: requestParts (copy), CreatorApiHttpModule (copy)
		local RequestPartsResult = requestParts({
			name = p7.name,
			description = p7.description,
			priceInRobux = p7.priceInRobux,
			isForSale = p7.isForSale ~= nil and p7.isForSale,
			isManagedPricingEnabled = p7.isManagedPricingEnabled,
			imageFile = p7.imageFile
		})
		
		return CreatorApiHttpModule.multipart(CreatorApiHttpModule.mutatingNetwork(p8), "POST", ("%s/game-passes/v1/universes/%d/game-passes"):format(CreatorApiHttpModule.baseUrl(p8), p6), RequestPartsResult, "game-pass.create", CreatorApiHttpModule.jsonDecoder(function(p9)
			assert(type(p9.gamePassId) == "number" and p9.gamePassId % 1 == 0 and p9.gamePassId > 0, "Created Game Pass response has an invalid ID")
			
			return p9
		end))
	end,
	update = function(p6, GamePassId, p7, p8)
		-- upvalues: CreatorApiHttpModule (copy), requestParts (copy)
		return CreatorApiHttpModule.multipart(CreatorApiHttpModule.mutatingNetwork(p8), "PATCH", ("%s/%d"):format(("%s/game-passes/v1/universes/%d/game-passes"):format(CreatorApiHttpModule.baseUrl(p8), p6), GamePassId), requestParts(p7), "game-pass.update", CreatorApiHttpModule.noContentDecoder(function()
			-- upvalues: GamePassId (copy)
			return { gamePassId = GamePassId }
		end))
	end,
	setArchived = function(p6, p7, p8, p9)
		-- upvalues: CreatorApiHttpModule (copy)
		return CreatorApiHttpModule.multipart(CreatorApiHttpModule.mutatingNetwork(p9), "PATCH", ("%s/%d"):format(("%s/game-passes/v1/universes/%d/game-passes"):format(CreatorApiHttpModule.baseUrl(p9), p6), p7), { { name = "isArchived", value = tostring(p8) } }, "game-pass.set-archived", CreatorApiHttpModule.noContentDecoder(function()
			return nil
		end))
	end,
	removeFromInventory = function(GamePassId, p6)
		-- upvalues: CreatorApiHttpModule (copy), StatusCodes (copy)
		return CreatorApiHttpModule.json(CreatorApiHttpModule.mutatingNetwork(p6), "POST", ("%s/game-passes/v1/game-passes/%d:revokeOwnership"):format(CreatorApiHttpModule.baseUrl(p6), GamePassId), nil, "game-pass.remove-from-inventory", function(p7)
			-- upvalues: StatusCodes (upval), GamePassId (copy), CreatorApiHttpModule (upval)
			if p7.statusCode == StatusCodes.CONFLICT then
				return { wasOwned = false, gamePassId = GamePassId }, nil, nil
			else
				return CreatorApiHttpModule.noContentDecoder(function()
					-- upvalues: GamePassId (upval)
					return { wasOwned = true, gamePassId = GamePassId }
				end)(p7)
			end
		end)
	end,
	getSalesLimit = function(p6, p7)
		-- upvalues: CreatorApiHttpModule (copy)
		return CreatorApiHttpModule.get(p7, ("%s/game-passes/v1/game-passes/universes/%d/sales-limit"):format(CreatorApiHttpModule.baseUrl(p7), p6), "game-pass.sales-limit", function(p8)
			return p8
		end)
	end
}