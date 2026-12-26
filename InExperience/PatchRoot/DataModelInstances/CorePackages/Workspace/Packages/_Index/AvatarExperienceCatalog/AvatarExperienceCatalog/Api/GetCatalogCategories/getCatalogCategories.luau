-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local _ = require(Parent.AvatarExperienceCommon)
local Url = require(Parent.Http).Url
local _ = require(Parent.LuauPolyfill)
local MakeAXResponseHandlerModule = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local NormalizeCatalogCategoriesModule = require(script.Parent.normalizeCatalogCategories)
local ConstantsModule = require(script.Parent.constants)

return {
	getCatalogCategories = function(Callback, VersionId)
		-- upvalues: Url (copy), MakeAXResponseHandlerModule (copy), NormalizeCatalogCategoriesModule (copy), ConstantsModule (copy)
		local QueryString = Url:makeQueryString({ versionId = VersionId })
		local Get, Get2 = Callback(`{Url.APIS_URL}marketplace-widgets/v1/pills?{QueryString}`, "GET")
		
		return MakeAXResponseHandlerModule(Get, NormalizeCatalogCategoriesModule, {
			modelMismatchCounter = ConstantsModule.FETCH_CATALOG_CATEGORIES_MODEL_MISMATCH_COUNTER_NAME,
			latencyCounter = ConstantsModule.FETCH_CATALOG_CATEGORIES_LATENCY_COUNTER_NAME
		}), Get2
	end
}