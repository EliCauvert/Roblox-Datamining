-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(InExperienceShop.Types)
local InitiateShopItemPurchaseModule = require(InExperienceShop.initiateShopItemPurchase)
local FFlagCategoryLoggingInShopPurchaseModule = require(InExperienceShop.Flags.FFlagCategoryLoggingInShopPurchase)
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local FFlagLuaAppEnableGamePassFreeTrialsModule = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local Config = {
	owned = "Feature.Catalog.Label.Owned",
	buy = "Feature.Catalog.Action.Buy",
	try = "Feature.Catalog.Action.Try"
}

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), FFlagCategoryLoggingInShopPurchaseModule (copy), InitiateShopItemPurchaseModule (copy), Button (copy), ButtonVariant (copy), InputSize (copy), FFlagLuaAppEnableGamePassFreeTrialsModule (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local IsOwned = Frame.isOwned or false
	local PurchaseCategoryLocation = Frame.purchaseCategoryLocation
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagCategoryLoggingInShopPurchaseModule (upval), PurchaseCategoryLocation (copy), InitiateShopItemPurchaseModule (upval), Frame (copy)
		if FFlagCategoryLoggingInShopPurchaseModule and PurchaseCategoryLocation ~= nil then
			InitiateShopItemPurchaseModule(Frame.itemId, Frame.itemType, Frame.shopPageType, PurchaseCategoryLocation)
		else
			InitiateShopItemPurchaseModule(Frame.itemId, Frame.itemType, Frame.shopPageType)
		end
	end, {
		Frame.itemId,
		Frame.itemType,
		Frame.shopPageType,
		PurchaseCategoryLocation
	})
	
	if IsOwned then
		return ReactModule.createElement(Button, {
			isDisabled = true,
			text = UseLocalizationResult.owned,
			variant = ButtonVariant.Standard,
			size = InputSize.Small,
			width = UDim.new(1, 0),
			LayoutOrder = Frame.LayoutOrder,
			onActivated = function() end
		})
	elseif FFlagLuaAppEnableGamePassFreeTrialsModule and Frame.showTry then
		return ReactModule.createElement(Button, {
			text = UseLocalizationResult.try,
			variant = ButtonVariant.Standard,
			size = InputSize.Small,
			width = UDim.new(1, 0),
			onActivated = Frame.onTryActivated or function() end,
			isLoading = Frame.isActionLoading,
			isDisabled = Frame.isActionDisabled == true and Frame.isActionLoading ~= true,
			LayoutOrder = Frame.LayoutOrder
		})
	else
		return ReactModule.createElement(Button, {
			text = UseLocalizationResult.buy,
			variant = ButtonVariant.Standard,
			size = InputSize.Small,
			width = UDim.new(1, 0),
			onActivated = UseResult,
			isDisabled = Frame.isActionDisabled == true,
			LayoutOrder = Frame.LayoutOrder
		})
	end
end)