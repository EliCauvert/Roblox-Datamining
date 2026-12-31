local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local TutilsModule = require(Parent.tutils)
local CryoModule = require(Parent.Cryo)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local GetTryOnItemReducerKeyFunction = AvatarExperienceCommonModule.Utils.getTryOnItemReducerKey
local Constants = AvatarExperienceCommonModule.Constants
local CheckoutRowItemCardModule = require(AvatarExperienceCatalog.Components.Checkout.CheckoutRowItemCard)
local CheckoutErrorBannerModule = require(AvatarExperienceCatalog.Components.Checkout.CheckoutErrorBanner)
local FFlagAXMISWithBlackbird = SharedFlagsModule.FFlagAXMISWithBlackbird

local function filterCartItems(CartItems, Callback)
	-- upvalues: GetTryOnItemReducerKeyFunction (copy), ReactModule (copy), CheckoutRowItemCardModule (copy), CryoModule (copy)
	local Elements = {}
	local LayoutOrder = 0
	
	for _, cartItem in CartItems do
		if Callback(cartItem) then
			LayoutOrder += 1
			Elements[`{GetTryOnItemReducerKeyFunction(cartItem.itemId, cartItem.itemType)}`] = ReactModule.createElement(CheckoutRowItemCardModule, CryoModule.Dictionary.join(cartItem, { LayoutOrder = LayoutOrder }))
		end
	end
	return Elements
end

return ReactModule.memo(function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), filterCartItems (copy), Constants (copy), TutilsModule (copy), FoundationModule (copy), FFlagAXMISWithBlackbird (copy), CheckoutErrorBannerModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		makeupTitle = "Feature.Catalog.Label.Makeup",
		makeupCartDescriptionText = "Feature.Catalog.Label.MakeupCartDescriptionText"
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: filterCartItems (upval), p1 (copy), Constants (upval)
		return (filterCartItems(p1.cartItems, function(p2): boolean
			-- upvalues: Constants (upval)
			return Constants.MAKEUP_LOOK_ASSET_TYPES[p2.itemSubType] ~= nil
		end))
	end, { p1.cartItems })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: filterCartItems (upval), p1 (copy), Constants (upval)
		return (filterCartItems(p1.cartItems, function(p2): boolean
			-- upvalues: Constants (upval)
			return not Constants.MAKEUP_LOOK_ASSET_TYPES[p2.itemSubType]
		end))
	end, { p1.cartItems })
	local IsFieldCountResultAbove = TutilsModule.fieldCount(UseMemoResult) > 0
	local IsFieldCountResultAbove1 = TutilsModule.fieldCount(UseMemoResult1) > 0
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = if FFlagAXMISWithBlackbird then "col auto-y" else "col",
		Size = if FFlagAXMISWithBlackbird then UDim2.fromScale(1, 0) else UDim2.fromScale(1, 1)
	}, {
		CheckoutErrorBannerView = if p1.erroredItemCount and p1.erroredItemCount > 0 then ReactModule.createElement(FoundationModule.View, {
			tag = "auto-xy padding-x-xxlarge padding-y-medium",
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 0)
		}, {
			CheckoutErrorBanner = ReactModule.createElement(CheckoutErrorBannerModule, { erroredItemCount = p1.erroredItemCount })
		}) else nil,
		AllItemsView = if IsFieldCountResultAbove1 then ReactModule.createElement(FoundationModule.View, {
			tag = "col auto-y gap-medium padding-x-xxlarge padding-y-medium",
			LayoutOrder = 2,
			Size = UDim2.fromScale(1, 0)
		}, UseMemoResult1) else nil,
		MakeupText = if IsFieldCountResultAbove then ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy padding-x-xxlarge padding-top-medium text-title-medium content-emphasis",
			LayoutOrder = 3,
			Text = UseLocalizationResult.makeupTitle .. " (" .. TutilsModule.fieldCount(UseMemoResult) .. "/8)"
		}) else nil,
		MakeupDescriptionText = if IsFieldCountResultAbove then ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy padding-x-xxlarge padding-top-xxsmall padding-bottom-medium text-body-small",
			LayoutOrder = 4,
			Text = UseLocalizationResult.makeupCartDescriptionText
		}) else nil,
		MakeupItemsView = if IsFieldCountResultAbove then ReactModule.createElement(FoundationModule.View, {
			tag = "col auto-y gap-medium padding-x-xxlarge padding-y-medium",
			LayoutOrder = 5,
			Size = UDim2.fromScale(1, 0)
		}, UseMemoResult) else nil
	})
end, TutilsModule.deepEqual)