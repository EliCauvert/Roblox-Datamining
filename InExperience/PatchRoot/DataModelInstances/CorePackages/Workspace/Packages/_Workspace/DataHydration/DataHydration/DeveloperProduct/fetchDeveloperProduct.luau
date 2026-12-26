-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreatorApiHttpModule = require(DataHydration.creatorApiHttp)
local _ = require(script.Parent.DeveloperProductStoreTypes)

local function collectionUrl(BaseUrlResult, p1): string
	return ("%s/developer-products/v2/universes/%d/developer-products"):format(BaseUrlResult, p1)
end

local function listUrl(p1, p2): string
	-- upvalues: collectionUrl (copy)
	return ("%s/creator"):format(collectionUrl(p1, p2))
end

local function getUrl(p1, p2, p3): string
	return ("%s/%d/creator"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(p1, p2), p3)
end

local function productUrl(p1, p2, p3): string
	return ("%s/%d"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(p1, p2), p3)
end

local function requestParts(p1)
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
		table.insert(List, {
			name = "imageFile",
			value = p1.imageFile.content,
			fileName = p1.imageFile.fileName,
			contentType = p1.imageFile.contentType
		})
	end
	return List
end

local JsonDecoderResult = CreatorApiHttpModule.jsonDecoder(function(p1)
	return p1
end)

local function synthesizedDecoder(Callback)
	-- upvalues: CreatorApiHttpModule (copy)
	return CreatorApiHttpModule.jsonDecoder(function(_)
		-- upvalues: Callback (copy)
		return Callback()
	end)
end

local function listPage(p1, PageToken, p2)
	-- upvalues: CreatorApiHttpModule (copy), collectionUrl (copy)
	return CreatorApiHttpModule.get(p2, CreatorApiHttpModule.withQuery(("%s/creator"):format(collectionUrl(CreatorApiHttpModule.baseUrl(p2), p1)), { pageToken = PageToken }), "developer-product.list", function(p3)
		return p3
	end)
end

local Module = {
	list = function(p1, p2)
		-- upvalues: listPage (copy)
		local DeveloperProducts = {}
		
		local function fetchNext(NextPageToken, A)
			-- upvalues: listPage (upval), p1 (copy), p2 (copy), DeveloperProducts (copy), fetchNext (copy)
			return listPage(p1, NextPageToken, p2):andThen(function(Result)
				-- upvalues: DeveloperProducts (upval), A (copy), fetchNext (upval)
				for _, DeveloperProduct in Result.developerProducts do
					table.insert(DeveloperProducts, DeveloperProduct)
				end
				local NextPageToken = Result.nextPageToken
				
				if NextPageToken ~= nil and NextPageToken ~= "" and A < 50 then
					return fetchNext(NextPageToken, A + 1)
				else
					return {
						developerProducts = DeveloperProducts,
						nextPageToken = if A >= 50 then NextPageToken else nil
					}
				end
			end)
		end
		
		return fetchNext(nil, 1)
	end,
	get = function(p3, CreatorName, p4)
		-- upvalues: CreatorApiHttpModule (copy)
		return CreatorApiHttpModule.get(p4, ("%s/%d/creator"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(CreatorApiHttpModule.baseUrl(p4), p3), CreatorName), "developer-product.get", function(p5)
			return p5
		end)
	end,
	create = function(p3, p4, p5)
		-- upvalues: CreatorApiHttpModule (copy), requestParts (copy), JsonDecoderResult (copy)
		local BaseUrlResult = CreatorApiHttpModule.baseUrl(p5)
		local RequestPartsResult = requestParts({
			name = p4.name,
			description = p4.description,
			priceInRobux = p4.priceInRobux,
			isForSale = p4.isForSale ~= nil and p4.isForSale,
			isManagedPricingEnabled = p4.isManagedPricingEnabled,
			imageFile = p4.imageFile
		})
		
		return CreatorApiHttpModule.multipart(CreatorApiHttpModule.mutatingNetwork(p5), "POST", ("%s/developer-products/v2/universes/%d/developer-products"):format(BaseUrlResult, p3), RequestPartsResult, "developer-product.create", JsonDecoderResult)
	end,
	update = function(p3, ProductId, p4, p5)
		-- upvalues: CreatorApiHttpModule (copy), requestParts (copy), synthesizedDecoder (copy)
		local BaseUrlResult = CreatorApiHttpModule.baseUrl(p5)
		local RequestPartsResult = requestParts({
			imageFile = nil,
			name = p4.name,
			description = p4.description,
			priceInRobux = p4.priceInRobux,
			isForSale = p4.isForSale,
			isManagedPricingEnabled = p4.isManagedPricingEnabled
		})
		
		return CreatorApiHttpModule.multipart(CreatorApiHttpModule.mutatingNetwork(p5), "PATCH", ("%s/%d"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(BaseUrlResult, p3), ProductId), RequestPartsResult, "developer-product.update", synthesizedDecoder(function()
			-- upvalues: ProductId (copy), p4 (copy)
			return {
				productId = ProductId,
				name = p4.name,
				description = p4.description,
				isForSale = p4.isForSale,
				isManagedPricingEnabled = p4.isManagedPricingEnabled,
				priceInformation = if p4.priceInRobux == nil then nil else { defaultPriceInRobux = p4.priceInRobux }
			}
		end))
	end,
	setForSale = function(p3, ProductId, IsForSale, p4)
		-- upvalues: CreatorApiHttpModule (copy), synthesizedDecoder (copy)
		local BaseUrlResult = CreatorApiHttpModule.baseUrl(p4)
		
		return CreatorApiHttpModule.multipart(CreatorApiHttpModule.mutatingNetwork(p4), "PATCH", ("%s/%d"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(BaseUrlResult, p3), ProductId), { { name = "isForSale", value = tostring(IsForSale) } }, "developer-product.set-for-sale", synthesizedDecoder(function()
			-- upvalues: ProductId (copy), IsForSale (copy)
			return { productId = ProductId, isForSale = IsForSale }
		end))
	end
}

function Module.activate(p3, ProductId, p4)
	-- upvalues: Module (copy)
	return Module.setForSale(p3, ProductId, true, p4)
end

function Module.deactivate(p3, ProductId, p4)
	-- upvalues: Module (copy)
	return Module.setForSale(p3, ProductId, false, p4)
end

return Module