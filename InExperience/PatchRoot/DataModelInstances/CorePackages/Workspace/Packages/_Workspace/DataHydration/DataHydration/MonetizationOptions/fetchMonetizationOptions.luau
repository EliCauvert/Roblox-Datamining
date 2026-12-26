-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local HttpModule = require(Parent.Http)
local StatusCodes = HttpModule.StatusCodes
local PromiseModule = require(Parent.Promise)
local TModule = require(Parent.t)
local UrlBuilderModule = require(Parent.UrlBuilder)
local CreatorApiHttpModule = require(DataHydration.creatorApiHttp)
local _ = require(script.Parent.MonetizationOptionsTypes)
local FetchGamePassConfigModule = require(DataHydration.GamePassConfig.fetchGamePassConfig)
local _ = require(DataHydration.GamePassConfig.GamePassConfigTypes)
local InterfaceResult = TModule.interface({
	status = TModule.union(TModule.literal("Disabled"), TModule.literal("Pending"), TModule.literal("Accepted"))
})
local InterfaceResult1 = TModule.interface({
	errorCode = TModule.optional(TModule.string),
	errorMessage = TModule.optional(TModule.string),
	field = TModule.optional(TModule.string),
	hint = TModule.optional(TModule.string)
})
local InterfaceResult2 = TModule.interface({ productId = TModule.integer, error = InterfaceResult1 })
local InterfaceResult3 = TModule.interface({ errors = TModule.array(InterfaceResult2) })
local InterfaceResult4 = TModule.interface({
	errors = TModule.array((TModule.interface({ gamePassId = TModule.integer, error = InterfaceResult1 })))
})
local InterfaceResult5 = TModule.interface({
	shopId = TModule.integer,
	entryPoints = TModule.array((TModule.interface({ name = TModule.string, isEnabled = TModule.boolean })))
})
local InterfaceResult6 = TModule.interface({
	shopId = TModule.integer,
	status = TModule.union(TModule.literal("Draft"), TModule.literal("Active"))
})
local InterfaceResult7 = TModule.interface({ shops = TModule.array(InterfaceResult5) })
local InterfaceResult8 = TModule.interface({ createdCategories = TModule.array(TModule.table) })
local InterfaceResult9 = TModule.interface({ monetizeExperience = TModule.boolean })
local InterfaceResult10 = TModule.interface({
	status = TModule.union(TModule.literal("Invalid"), TModule.literal("NotMigrated"), TModule.literal("Migrating"), TModule.literal("Migrated"))
})
local InterfaceResult11 = TModule.interface({
	permissions = TModule.optional(TModule.map(TModule.string, TModule.boolean))
})

local function validateResponse(p1, Callback, p2)
	local CallbackResult, CallbackResult2 = Callback(p2)
	assert(CallbackResult, `Invalid {p1} response: {tostring(CallbackResult2)}`)
	
	return p2
end

local function decodeManagedPricingResponse(p1)
	-- upvalues: InterfaceResult (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult(p1)
	assert(InterfaceResultResult, `Invalid Managed Pricing response: {tostring(InterfaceResultResult2)}`)
	
	return p1
end

local function decodeBulkDeveloperProductUpdateResponse(p1)
	-- upvalues: InterfaceResult3 (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult3(p1)
	assert(InterfaceResultResult, `Invalid bulk developer product update response: {tostring(InterfaceResultResult2)}`)
	
	return p1
end

local function decodeBulkGamePassUpdateResponse(p1, p2)
	-- upvalues: InterfaceResult4 (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult4(p2)
	assert(InterfaceResultResult, `Invalid bulk Game Pass update response: {tostring(InterfaceResultResult2)}`)
	local T = {}
	
	for _, Error in p2.errors do
		assert(p1[Error.gamePassId], "Bulk Game Pass update error has an unexpected ID")
		assert(not T[Error.gamePassId], "Bulk Game Pass update error has a duplicate ID")
		T[Error.gamePassId] = true
	end
	return p2
end

local function decodeCreatedShop(p3)
	-- upvalues: InterfaceResult6 (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult6(p3)
	assert(InterfaceResultResult, `Invalid created Shop response: {tostring(InterfaceResultResult2)}`)
	
	return p3
end

local function decodeShopListResponse(p3)
	-- upvalues: InterfaceResult7 (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult7(p3)
	assert(InterfaceResultResult, `Invalid Shop list response: {tostring(InterfaceResultResult2)}`)
	
	return p3
end

local function decodeUniversePermissionResponse(p3)
	-- upvalues: InterfaceResult9 (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult9(p3)
	assert(InterfaceResultResult, `Invalid universe permission response: {tostring(InterfaceResultResult2)}`)
	
	return { canMonetize = p3.monetizeExperience }
end

local function decodeGroupMigrationResponse(p3)
	-- upvalues: InterfaceResult10 (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult10(p3)
	assert(InterfaceResultResult, `Invalid group migration response: {tostring(InterfaceResultResult2)}`)
	
	return p3
end

local function decodeGroupPermissionResponse(p3)
	-- upvalues: InterfaceResult11 (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult11(p3)
	assert(InterfaceResultResult, `Invalid group permission response: {tostring(InterfaceResultResult2)}`)
	
	return {
		canMonetize = p3.permissions ~= nil and p3.permissions.canMonetize == true
	}
end

local function decodeBatchUpdateShopItemsResponse(p3)
	-- upvalues: InterfaceResult8 (copy)
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult8(p3)
	assert(InterfaceResultResult, `Invalid Shop item update response: {tostring(InterfaceResultResult2)}`)
	
	return p3
end

local function decodeEmptyResponse(_)
	return nil
end

local function transportOptions(p3)
	local p4 = p3 or {}
	
	return {
		retryReads = false,
		network = p4.network,
		readNetwork = p4.readNetwork,
		mutatingNetwork = p4.mutatingNetwork,
		baseUrl = p4.baseUrl
	}
end

local function resolveBase(p3)
	-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy)
	return CreatorApiHttpModule.baseUrl((transportOptions(p3)))
end

local function get(PermissionsName, p3, p4, DecodeUniversePermissionResponse)
	-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy)
	return CreatorApiHttpModule.get(transportOptions(p4), PermissionsName, p3, DecodeUniversePermissionResponse)
end

local function mutate(p3, ShopsName, p4, p5, p6, DecodeBatchUpdateShopItemsResponse)
	-- upvalues: transportOptions (copy), CreatorApiHttpModule (copy)
	return CreatorApiHttpModule.json(CreatorApiHttpModule.mutatingNetwork((transportOptions(p6))), p3, ShopsName, p4, p5, CreatorApiHttpModule.jsonDecoder(DecodeBatchUpdateShopItemsResponse))
end

local function bulkUpdateGamePasses(p3, Tbl, p4, ChangedProperties, Callback, p5, p6)
	-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy), PromiseModule (copy), FetchGamePassConfigModule (copy), decodeBulkGamePassUpdateResponse (copy), StatusCodes (copy)
	local BaseUrlResult = CreatorApiHttpModule.baseUrl((transportOptions(p6)))
	local Copy = table.clone(Tbl)
	local Data = {
		baseUrl = BaseUrlResult,
		network = CreatorApiHttpModule.readNetwork((transportOptions(p6)))
	}
	local Errors = {}
	local List = {}
	local Total = 1
	local Frozen = table.freeze({
		errorMessage = "The local user changed while the bulk Game Pass request was running"
	})
	
	local function isRequestCurrent() --[[ Line: 273 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p6 (copy)
		return p6 == nil or (p6.isRequestCurrent == nil or p6.isRequestCurrent())
	end
	
	local function appendSessionChanged(GamePassIds, p7)
		-- upvalues: List (copy), Frozen (copy)
		for _, GamePassId in GamePassIds do
			local v1 = if p7 == nil then nil else p7[GamePassId]
			table.insert(List, if v1 == nil then {
				status = "unverified",
				reason = "session_changed",
				gamePassId = GamePassId,
				error = Frozen
			} else {
				status = "failed",
				reason = "service_error",
				gamePassId = GamePassId,
				error = v1.error
			})
		end
	end
	
	local function updateNextBatch()
		-- upvalues: p6 (copy), Total (ref), Copy (copy), appendSessionChanged (copy), PromiseModule (upval), Errors (copy), List (copy), p4 (copy), ChangedProperties (copy), updateNextBatch (copy), FetchGamePassConfigModule (upval), p3 (copy), Data (copy), Callback (copy), BaseUrlResult (copy), p5 (copy), decodeBulkGamePassUpdateResponse (upval), transportOptions (upval), CreatorApiHttpModule (upval), StatusCodes (upval), isRequestCurrent (copy)
		if isRequestCurrent() then
			local GamePassUpdates = {}
			local List2 = {}
			
			for i1 = Total, math.min(Total + 30 - 1, #Copy) do
				table.insert(List2, Copy[i1])
				table.insert(GamePassUpdates, {
					gamePassId = Copy[i1],
					changedPropertyNames = { p4 },
					changedProperties = ChangedProperties
				})
			end
			if #GamePassUpdates == 0 then
				return PromiseModule.resolve({ errors = Errors, results = List })
			end
			Total += #GamePassUpdates
			local T = {}
			
			for _, GamePassUpdate in GamePassUpdates do
				T[GamePassUpdate.gamePassId] = true
			end
			local function readBack(p8, MutationError)
				-- upvalues: Errors (upval), GamePassUpdates (copy), p6 (upval), appendSessionChanged (upval), List2 (copy), updateNextBatch (upval), FetchGamePassConfigModule (upval), p3 (upval), Data (upval), List (upval), Callback (upval), isRequestCurrent (upval)
				local T = {}
				local GamePassIds = {}
				
				if p8 ~= nil then
					for _, Error in p8.errors do
						table.insert(Errors, Error)
						T[Error.gamePassId] = Error
					end
				end
				for _, GamePassUpdate in GamePassUpdates do
					if T[GamePassUpdate.gamePassId] == nil then
						table.insert(GamePassIds, GamePassUpdate.gamePassId)
					end
				end
				if isRequestCurrent() then
					return FetchGamePassConfigModule.batchGet(p3, GamePassIds, Data):andThen(function(Result)
						-- upvalues: p6 (upval), appendSessionChanged (upval), List2 (upval), T (copy), updateNextBatch (upval), GamePassUpdates (upval), List (upval), MutationError (copy), Callback (upval)
						if p6 ~= nil and (p6.isRequestCurrent ~= nil and not p6.isRequestCurrent()) then
							appendSessionChanged(List2, T)
							
							return updateNextBatch()
						end
						local T1 = {}
						
						for _, GamePass in Result.gamePasses do
							T1[GamePass.gamePassId] = GamePass
						end
						for _, GamePassUpdate in GamePassUpdates do
							local GamePassId = GamePassUpdate.gamePassId
							local Entry = T[GamePassId]
							local Entry1 = T1[GamePassId]
							
							if Entry ~= nil then
								table.insert(List, {
									status = "failed",
									reason = "service_error",
									gamePassId = GamePassId,
									error = Entry.error
								})
								continue
							end
							if Entry1 == nil then
								table.insert(List, {
									status = "unverified",
									reason = "readback_failed",
									gamePassId = GamePassId,
									mutationError = MutationError
								})
							else
								local CallbackResult = Callback(Entry1)
								table.insert(List, {
									gamePassId = GamePassId,
									status = if CallbackResult then "confirmed" else "unverified",
									reason = if CallbackResult then nil else "readback_mismatch",
									config = Entry1,
									mutationError = MutationError
								})
							end
						end
						return updateNextBatch()
					end, function(p9)
						-- upvalues: p6 (upval), appendSessionChanged (upval), List2 (upval), T (copy), updateNextBatch (upval), GamePassUpdates (upval), List (upval), MutationError (copy)
						if p6 ~= nil and (p6.isRequestCurrent ~= nil and not p6.isRequestCurrent()) then
							appendSessionChanged(List2, T)
							
							return updateNextBatch()
						end
						for _, GamePassUpdate in GamePassUpdates do
							local Entry = T[GamePassUpdate.gamePassId]
							table.insert(List, if Entry == nil then {
								status = "unverified",
								reason = "readback_failed",
								gamePassId = GamePassUpdate.gamePassId,
								error = p9,
								mutationError = MutationError
							} else {
								status = "failed",
								reason = "service_error",
								gamePassId = GamePassUpdate.gamePassId,
								error = Entry.error
							})
						end
						return updateNextBatch()
					end)
				else
					appendSessionChanged(List2, T)
					
					return updateNextBatch()
				end
			end
			
			local UniversesName: string = ("%s/game-passes/v1/game-passes/universes/%d/bulk-update"):format(BaseUrlResult, p3)
			
			return CreatorApiHttpModule.json(CreatorApiHttpModule.mutatingNetwork((transportOptions(p6))), "POST", UniversesName, { gamePassUpdates = GamePassUpdates }, p5, CreatorApiHttpModule.jsonDecoder(function(p9)
				-- upvalues: decodeBulkGamePassUpdateResponse (upval), T (copy)
				return (decodeBulkGamePassUpdateResponse(T, p9))
			end)):andThen(function(Result)
				-- upvalues: readBack (copy)
				return readBack(Result, nil)
			end, function(MutationError)
				-- upvalues: StatusCodes (upval), Copy (upval), Total (upval), GamePassUpdates (copy), List (upval), Errors (upval), updateNextBatch (upval), readBack (copy)
				local ResponseCode = if typeof(MutationError) == "table" then MutationError.responseCode else nil
				
				if ResponseCode == nil or not (StatusCodes.BAD_REQUEST <= ResponseCode) or not (ResponseCode < StatusCodes.INTERNAL_SERVER_ERROR) or ResponseCode == StatusCodes.REQUEST_TIMEOUT then
					return readBack(nil, MutationError)
				end
				local IsResponseCodeMatch: boolean = ResponseCode == StatusCodes.UNAUTHORIZED or (ResponseCode == StatusCodes.FORBIDDEN or ResponseCode == StatusCodes.TOO_MANY_REQUESTS)
				local CountCopy: number = if IsResponseCodeMatch then #Copy else Total - 1
				for i = Total - #GamePassUpdates, CountCopy do
					table.insert(List, {
						status = "failed",
						reason = "service_error",
						gamePassId = Copy[i],
						error = MutationError
					})
				end
				if IsResponseCodeMatch then
					return { errors = Errors, results = List }
				else
					return updateNextBatch()
				end
			end)
		else
			local List1 = {}
			
			for i = Total, #Copy do
				table.insert(List1, Copy[i])
			end
			Total = #Copy + 1
			appendSessionChanged(List1)
			
			return PromiseModule.resolve({ errors = Errors, results = List })
		end
	end
	
	return updateNextBatch()
end

return {
	getManagedPricing = function(p9, p10)
		-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy), get (copy), decodeManagedPricingResponse (copy)
		return get(("%s/price-configuration-api/v1/universes/%d/managed-pricing"):format(CreatorApiHttpModule.baseUrl((transportOptions(p10))), p9), "monetization-options.managed-pricing.get", p10, decodeManagedPricingResponse)
	end,
	acceptManagedPricing = function(p9, p10)
		-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy), mutate (copy), decodeEmptyResponse (copy)
		return mutate("POST", ("%s/price-configuration-api/v1/universes/%d/managed-pricing:accept"):format(CreatorApiHttpModule.baseUrl((transportOptions(p10))), p9), nil, "monetization-options.managed-pricing.accept", p10, decodeEmptyResponse)
	end,
	updateDeveloperProductsManagedPricing = function(p9, p10, IsManagedPricingEnabled, p11)
		-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy), PromiseModule (copy), decodeBulkDeveloperProductUpdateResponse (copy)
		local BaseUrlResult = CreatorApiHttpModule.baseUrl((transportOptions(p11)))
		local Errors = {}
		local Total = 1
		
		local function updateNextBatch()
			-- upvalues: Total (ref), p10 (copy), IsManagedPricingEnabled (copy), PromiseModule (upval), Errors (copy), BaseUrlResult (copy), p9 (copy), p11 (copy), decodeBulkDeveloperProductUpdateResponse (upval), transportOptions (upval), CreatorApiHttpModule (upval), updateNextBatch (copy)
			local DeveloperProductUpdates = {}
			
			for i = Total, math.min(Total + 30 - 1, #p10) do
				table.insert(DeveloperProductUpdates, {
					productId = p10[i],
					changedProperties = { isManagedPricingEnabled = IsManagedPricingEnabled }
				})
			end
			if #DeveloperProductUpdates == 0 then
				return PromiseModule.resolve({ errors = Errors })
			else
				Total += #DeveloperProductUpdates
				local DeveloperName: string = ("%s/developer-products/v1/universes/%d/developer-products"):format(BaseUrlResult, p9)
				
				return CreatorApiHttpModule.json(CreatorApiHttpModule.mutatingNetwork((transportOptions(p11))), "PATCH", DeveloperName, { developerProductUpdates = DeveloperProductUpdates }, "monetization-options.managed-pricing.update-products", CreatorApiHttpModule.jsonDecoder(decodeBulkDeveloperProductUpdateResponse)):andThen(function(Result)
					-- upvalues: Errors (upval), updateNextBatch (upval)
					for _, Value in Result.errors or {} do
						table.insert(Errors, Value)
					end
					return updateNextBatch()
				end)
			end
		end
		
		return updateNextBatch()
	end,
	updateGamePassesManagedPricing = function(p12, p13, ManagedPricing, p14)
		-- upvalues: bulkUpdateGamePasses (copy)
		return bulkUpdateGamePasses(p12, p13, "ManagedPricing", { ManagedPricing = ManagedPricing }, function(p15): boolean
			-- upvalues: ManagedPricing (copy)
			return p15.isManagedPricingEnabled == ManagedPricing
		end, "monetization-options.managed-pricing.update-game-passes", p14)
	end,
	updateGamePassesArchived = function(p12, p13, Archived, p14)
		-- upvalues: bulkUpdateGamePasses (copy)
		return bulkUpdateGamePasses(p12, p13, "Archived", { Archived = Archived }, function(p15): boolean
			-- upvalues: Archived (copy)
			return p15.isArchived == Archived and (not Archived or p15.isForSale == false)
		end, "monetization-options.archive.update-game-passes", p14)
	end,
	listShops = function(p12, p13)
		-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy), UrlBuilderModule (copy), get (copy), decodeShopListResponse (copy)
		return get(UrlBuilderModule.UrlBuilder.addQueryString(("%s/shops-api/v1/shops"):format((CreatorApiHttpModule.baseUrl((transportOptions(p13))))), {
			["scope.type"] = "Universe",
			["scope.scopeId"] = tostring(p12)
		}), "monetization-options.shops.list", p13, decodeShopListResponse)
	end,
	createShop = function(p12, IsEnabled, p13)
		-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy), mutate (copy), decodeCreatedShop (copy)
		return mutate("POST", ("%s/shops-api/v1/shops"):format((CreatorApiHttpModule.baseUrl((transportOptions(p13))))), {
			scope = { type = "Universe", scopeId = tostring(p12) },
			entryPoints = {
				{
					name = "InExperienceGlobalIconEnabled",
					isEnabled = IsEnabled
				}
			}
		}, "monetization-options.shops.create", p13, decodeCreatedShop)
	end,
	setShopGlobalIcon = function(p12, IsEnabled, p13)
		-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy), mutate (copy), decodeBatchUpdateShopItemsResponse (copy)
		return mutate("PATCH", ("%s/shops-api/v1/shops/%d/items"):format(CreatorApiHttpModule.baseUrl((transportOptions(p13))), p12), {
			changedEntryPoints = {
				{
					name = "InExperienceGlobalIconEnabled",
					isEnabled = IsEnabled
				}
			}
		}, "monetization-options.shops.update-global-icon", p13, decodeBatchUpdateShopItemsResponse)
	end,
	getMonetizationPermission = function(p12, p13, p14, p15)
		-- upvalues: CreatorApiHttpModule (copy), transportOptions (copy), get (copy), decodeUniversePermissionResponse (copy), HttpModule (copy), decodeGroupMigrationResponse (copy), PromiseModule (copy), decodeGroupPermissionResponse (copy)
		local BaseUrlResult = CreatorApiHttpModule.baseUrl((transportOptions(p15)))
		
		if p13 == "Group" and p14 ~= nil then
			local GroupsBaseUrl = p15 and p15.groupsBaseUrl or HttpModule.Url.GROUPS_URL
			
			local function getLegacyPermission()
				-- upvalues: get (upval), BaseUrlResult (copy), p12 (copy), p15 (copy), decodeUniversePermissionResponse (upval)
				return get(("%s/orgs/v2/universes/%d/permissions/resolved"):format(BaseUrlResult, p12), "monetization-options.permission.universe", p15, decodeUniversePermissionResponse)
			end
			
			local MigrationName: string = ("%sv1/groups/%d/migration"):format(GroupsBaseUrl, p14)
			
			return CreatorApiHttpModule.get(transportOptions(p15), MigrationName, "monetization-options.permission.group-migration", decodeGroupMigrationResponse):catch(function(Err)
				-- upvalues: PromiseModule (upval)
				if type(Err) == "table" and Err.responseCode == 409 then
					return { status = "NotMigrated" }
				else
					return PromiseModule.reject(Err)
				end
			end):andThen(function(Result)
				-- upvalues: getLegacyPermission (copy), get (upval), GroupsBaseUrl (copy), p14 (copy), p12 (copy), p15 (copy), decodeGroupPermissionResponse (upval)
				if Result.status == "Migrated" then
					return get(("%sv2/groups/%d/universes/%d/permissions/resolved"):format(GroupsBaseUrl, p14, p12), "monetization-options.permission.group", p15, decodeGroupPermissionResponse)
				else
					return getLegacyPermission()
				end
			end)
		else
			return get(("%s/orgs/v2/universes/%d/permissions/resolved"):format(BaseUrlResult, p12), "monetization-options.permission.universe", p15, decodeUniversePermissionResponse)
		end
	end
}