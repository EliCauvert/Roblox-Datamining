local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local IconSize = FoundationModule.Enums.IconSize
local FFlagRobloxPlusBenefitTextWrapModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusBenefitTextWrap)

return function(p1)
	-- upvalues: ReactModule (copy), Text (copy), FFlagRobloxPlusBenefitTextWrapModule (copy), View (copy), Icon (copy), IconSize (copy)
	local Element = ReactModule.createElement(Text, {
		Text = p1.text,
		tag = if FFlagRobloxPlusBenefitTextWrapModule then "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default" else "size-full-0 auto-y text-body-medium text-align-x-left content-default"
	})
	
	return ReactModule.createElement(View, {
		tag = "row align-x-left align-y-center gap-medium size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder
	}, {
		Icon = ReactModule.createElement(Icon, { name = p1.iconName, size = IconSize.Medium }),
		FeatureText = if FFlagRobloxPlusBenefitTextWrapModule then ReactModule.createElement(View, { tag = "fill auto-y", LayoutOrder = 2 }, { Text = Element }) else Element
	})
end