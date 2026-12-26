-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local HttpService = game:GetService("HttpService")
local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = require(Parent.Http).Url
local _ = require(Parent.LuauPolyfill)
local _ = require(AvatarExperienceCatalog.Models.CatalogV2SearchItemDetails)
local MakeAXResponseHandlerModule = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local NormalizeCatalogV2SearchItemDetailsModule = require(script.Parent.normalizeCatalogV2SearchItemDetails)
local ConstantsModule = require(script.Parent.constants)
local FFlagAXCatalogSpecialFeaturesFilter = require(Parent.AvatarExperienceFlags).FFlagAXCatalogSpecialFeaturesFilter
local Set = { assetTypeIds = true, bundleTypeIds = true }

if FFlagAXCatalogSpecialFeaturesFilter then
	Set.requiredPropertyFilters = true
end
local function buildQueryStringWithArrayParams(List): string
	-- upvalues: Set (copy), HttpService (copy)
	local List1 = {}
	
	for i, Value in List do
		if not Set[i] or type(Value) ~= "table" then
			if not Set[i] then
				table.insert(List1, `{i}={HttpService:UrlEncode((tostring(Value)))}`)
			end
			continue
		end
		for _, Value1 in Value do
			table.insert(List1, `{i}={HttpService:UrlEncode((tostring(Value1)))}`)
		end
	end
	return table.concat(List1, "&")
end

return {
	getCatalogV2SearchItemDetails = function(Callback, p1)
		-- upvalues: buildQueryStringWithArrayParams (copy), Url (copy), MakeAXResponseHandlerModule (copy), NormalizeCatalogV2SearchItemDetailsModule (copy), ConstantsModule (copy)
		local Get, Get2 = Callback(`{Url.CATALOG_URL}v2/search/items/details?{buildQueryStringWithArrayParams(p1)}`, "GET")
		
		return MakeAXResponseHandlerModule(Get, NormalizeCatalogV2SearchItemDetailsModule, {
			modelMismatchCounter = ConstantsModule.FETCH_CATALOG_V2_SEARCH_ITEM_DETAILS_MODEL_MISMATCH_COUNTER_NAME,
			latencyCounter = ConstantsModule.FETCH_CATALOG_V2_SEARCH_ITEM_DETAILS_LATENCY_COUNTER_NAME
		}), Get2
	end,
	buildQueryStringWithArrayParams = buildQueryStringWithArrayParams
}