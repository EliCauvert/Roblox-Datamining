local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local GuiService = game:GetService("GuiService")

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), GuiService (copy)
	local OnRevealMoreFunction = p1.onRevealMore
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "row align-y-center gap-xsmall",
		Size = UDim2.new(1, 0, 0, p1.row.estimatedHeight)
	}, {
		LeadingLine = TypedReactModule.createElement(FoundationModule.View, { tag = "grow", LayoutOrder = 1 }, {
			Divider = TypedReactModule.createElement(FoundationModule.Divider)
		}),
		ButtonOutline = TypedReactModule.createElement(FoundationModule.View, {
			tag = "auto-xy stroke-default radius-circle",
			LayoutOrder = 2
		}, {
			ShowMore = TypedReactModule.createElement(FoundationModule.Button, {
				testId = "grid-show-more",
				text = p1.text,
				onActivated = function()
					-- upvalues: OnRevealMoreFunction (copy), GuiService (upval)
					OnRevealMoreFunction(GuiService.SelectedCoreObject ~= nil)
				end
			})
		}),
		TrailingLine = TypedReactModule.createElement(FoundationModule.View, { tag = "grow", LayoutOrder = 3 }, {
			Divider = TypedReactModule.createElement(FoundationModule.Divider)
		})
	})
end)