-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local HttpService = game:GetService("HttpService")
local SafeAppStorageService = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.AvatarExperienceCommon).Lib.SafeAppStorageService
local AXCatalogSaveOptionsUseMemStorage = game:DefineFastFlag("AXCatalogSaveOptionsUseMemStorage", false)

local function getStorage()
	-- upvalues: SafeAppStorageService (copy), AXCatalogSaveOptionsUseMemStorage (copy), HttpService (copy)
	local AXCatalogCheckoutPageSaveOptionValuesItem = SafeAppStorageService.getItem("AXCatalogCheckoutPageSaveOptionValues", AXCatalogSaveOptionsUseMemStorage)
	
	if not AXCatalogCheckoutPageSaveOptionValuesItem or AXCatalogCheckoutPageSaveOptionValuesItem == "" then
		AXCatalogCheckoutPageSaveOptionValuesItem = "{}"
	end
	local T = {}
	pcall(function()
		-- upvalues: T (ref), HttpService (upval), AXCatalogCheckoutPageSaveOptionValuesItem (ref)
		T = HttpService:JSONDecode(AXCatalogCheckoutPageSaveOptionValuesItem)
	end)
	
	return T
end

local function setStorage(p1)
	-- upvalues: HttpService (copy), SafeAppStorageService (copy), AXCatalogSaveOptionsUseMemStorage (copy)
	pcall(function()
		-- upvalues: HttpService (upval), p1 (copy), SafeAppStorageService (upval), AXCatalogSaveOptionsUseMemStorage (upval)
		SafeAppStorageService.setItem("AXCatalogCheckoutPageSaveOptionValues", HttpService:JSONEncode(p1), AXCatalogSaveOptionsUseMemStorage)
		SafeAppStorageService.flush()
	end)
end

return function()
	-- upvalues: getStorage (copy), HttpService (copy), SafeAppStorageService (copy), AXCatalogSaveOptionsUseMemStorage (copy)
	return {
		setWearAfterPurchase = function(WearAfterPurchase)
			-- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), AXCatalogSaveOptionsUseMemStorage (upval)
			local Storage = getStorage()
			Storage.wearAfterPurchase = WearAfterPurchase
			pcall(function()
				-- upvalues: HttpService (upval), Storage (copy), SafeAppStorageService (upval), AXCatalogSaveOptionsUseMemStorage (upval)
				SafeAppStorageService.setItem("AXCatalogCheckoutPageSaveOptionValues", HttpService:JSONEncode(Storage), AXCatalogSaveOptionsUseMemStorage)
				SafeAppStorageService.flush()
			end)
		end,
		getWearAfterPurchase = function()
			-- upvalues: getStorage (upval)
			local Storage = getStorage()
			
			return Storage.wearAfterPurchase == nil or Storage.wearAfterPurchase
		end,
		setAddToAvatars = function(AddToAvatars)
			-- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), AXCatalogSaveOptionsUseMemStorage (upval)
			local Storage = getStorage()
			Storage.addToAvatars = AddToAvatars
			pcall(function()
				-- upvalues: HttpService (upval), Storage (copy), SafeAppStorageService (upval), AXCatalogSaveOptionsUseMemStorage (upval)
				SafeAppStorageService.setItem("AXCatalogCheckoutPageSaveOptionValues", HttpService:JSONEncode(Storage), AXCatalogSaveOptionsUseMemStorage)
				SafeAppStorageService.flush()
			end)
		end,
		getAddToAvatars = function()
			-- upvalues: getStorage (upval)
			local Storage = getStorage()
			
			return Storage.addToAvatars == nil or Storage.addToAvatars
		end
	}
end