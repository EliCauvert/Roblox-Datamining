-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.LuauPolyfill)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local FFlagAXFetchCatalogPageReturnsPromise = require(Parent.AvatarExperienceFlags).FFlagAXFetchCatalogPageReturnsPromise
local GetCatalogPageUrlModule = require(script.Parent.Utils.getCatalogPageUrl)
local GetCatalogConfigKeyModule = require(script.Parent.Utils.getCatalogConfigKey)
local NormalizeScreenSizeForWireFunction = require(Parent.AvatarExperienceCommon).Utils.normalizeScreenSizeForWire

return function(Tbl, LoadTimer, p1)
	-- upvalues: Parent (copy), NormalizeScreenSizeForWireFunction (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), GetCatalogPageUrlModule (copy), AvatarScreen (copy), GetCatalogConfigKeyModule (copy), SduiApiStorePostConfigContentType (copy), FFlagAXFetchCatalogPageReturnsPromise (copy), PromiseModule (copy)
	local MarketplaceCatalogPage = require(Parent.ServiceContractsProto).apppageplatform.marketplacecatalog.marketplace_catalog_page
	local Copy = table.clone(Tbl)
	Copy.screenSize = NormalizeScreenSizeForWireFunction(Tbl.screenSize)
	local IfNeeded = GetSduiApiStoreFunction().fetchIfNeeded({
		responseType = SduiResponseType.Protobuf,
		url = GetCatalogPageUrlModule(),
		surfaceKey = AvatarScreen.Catalog,
		configKey = GetCatalogConfigKeyModule(Copy.context, Copy.screenSize),
		loadTimer = LoadTimer,
		apiProto = MarketplaceCatalogPage.MarketplaceCatalogPageResponse,
		postConfig = {
			body = Copy,
			contentType = SduiApiStorePostConfigContentType.Json
		}
	}, p1 ~= nil and p1.forceRefresh == true)
	
	return if FFlagAXFetchCatalogPageReturnsPromise then IfNeeded or PromiseModule.resolve() else nil
end