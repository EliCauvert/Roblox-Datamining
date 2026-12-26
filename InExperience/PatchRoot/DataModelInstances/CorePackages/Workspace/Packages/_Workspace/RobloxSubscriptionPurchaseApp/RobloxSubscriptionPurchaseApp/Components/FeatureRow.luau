-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local IconSize = FoundationModule.Enums.IconSize
local FFlagRobloxPlusBenefitTextWrapModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusBenefitTextWrap)
local FFlagRobloxPlusSheetLayoutOptionsModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)

return function(p1)
	-- upvalues: FFlagRobloxPlusSheetLayoutOptionsModule (copy), FFlagRobloxPlusBenefitTextWrapModule (copy), ReactModule (copy), Text (copy), View (copy), Icon (copy), IconSize (copy)
	local IsCompact: boolean = FFlagRobloxPlusSheetLayoutOptionsModule and p1.compact == true
	local FFlagRobloxPlusBenefitTextWrapModule1 = FFlagRobloxPlusBenefitTextWrapModule or IsCompact
	local Element = ReactModule.createElement(Text, {
		Text = p1.text,
		tag = if FFlagRobloxPlusBenefitTextWrapModule1 then "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default" else "size-full-0 auto-y text-body-medium text-align-x-left content-default"
	})
	
	return ReactModule.createElement(View, {
		tag = if IsCompact then "row align-x-left align-y-center gap-small size-full-0 auto-y" else "row align-x-left align-y-center gap-medium size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder
	}, {
		Icon = ReactModule.createElement(Icon, { name = p1.iconName, size = IconSize.Medium }),
		FeatureText = if FFlagRobloxPlusBenefitTextWrapModule1 then ReactModule.createElement(View, { tag = "fill auto-y", LayoutOrder = 2 }, { Text = Element }) else Element
	})
end