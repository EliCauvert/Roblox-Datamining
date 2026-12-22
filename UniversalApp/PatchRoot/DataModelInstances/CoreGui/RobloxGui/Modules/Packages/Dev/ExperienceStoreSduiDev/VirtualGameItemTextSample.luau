local Parent = script:FindFirstAncestor("ExperienceStoreSduiDev").Parent.Parent
local _ = Parent.ExperienceStoreSdui.Components.VirtualGameItemText
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		content = ConstantGetterModule({
			tag = "col fill auto-xy",
			priceRowTag = "row align-y-center gap-small auto-xy",
			title = {
				text = "Shop item",
				tag = "size-full-0 text-wrap text-align-x-left text-truncate-end content-emphasis",
				height = 40,
				fontStyle = {
					FontSize = 16,
					LineHeight = 1.25,
					Font = Enum.Font.BuilderSansBold
				}
			},
			price = {
				text = "100",
				tag = "auto-xy text-align-x-left text-body-medium content-emphasis",
				rowTag = "row align-y-center gap-xsmall auto-xy",
				iconSize = "Small",
				iconStyle = { Transparency = 0, Color3 = Color3.new(1, 1, 1) }
			}
		}),
		ownedCountTooltip = ConstantGetterModule(nil),
		onOwnedCountAnchorRef = function(_) end,
		onOwnedCountActivated = function() end
	}
end