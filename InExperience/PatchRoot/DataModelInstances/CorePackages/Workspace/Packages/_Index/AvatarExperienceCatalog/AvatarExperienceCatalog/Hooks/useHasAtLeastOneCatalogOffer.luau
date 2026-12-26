-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseAXCatalogStoreContextModule = require(AvatarExperienceCatalog.Context.useAXCatalogStoreContext)
local _ = require(AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore)
local Signal = SignalsModule.createSignal(nil)

return function(): boolean
	-- upvalues: UseAXCatalogStoreContextModule (copy), Signal (copy), UseSignalStateFunction (copy)
	local CatalogOffersBannerStore = UseAXCatalogStoreContextModule().catalogOffersBannerStore
	local UseSignalStateResult = UseSignalStateFunction(if CatalogOffersBannerStore == nil then Signal else CatalogOffersBannerStore.getPayload)
	
	if UseSignalStateResult == nil then
		return false
	else
		local Offers = UseSignalStateResult.offers
		
		return Offers ~= nil and #Offers > 0
	end
end