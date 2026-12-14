local Parent = script.Parent.Parent.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Text = FoundationModule.Text
local View = FoundationModule.View

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), View (copy), Text (copy)
	return ReactModule.createElement(View, {
		tag = "size-full",
		testId = "--captures-gallery-item-scene3d-snapshot-indicator",
		padding = if p1.isCompact then nil else { bottom = UDim.new(0, 12), right = UDim.new(0, 12) }
	}, {
		Label = ReactModule.createElement(Text, {
			Text = UseLocalizationFunction({ label = "Feature.Moments.Reframe.Badge.Label" }).label,
			tag = {
				["size-full auto-xy text-title-large text-align-x-right text-align-y-bottom content-emphasis"] = true,
				["padding-x-small padding-y-xsmall"] = p1.isCompact == true
			}
		})
	})
end