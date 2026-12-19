local Parent = script:FindFirstAncestor("RoseSideSheet").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "col size-1400-0 auto-y align-x-center gap-xsmall",
		onActivated = p1.onActivated,
		LayoutOrder = p1.layoutOrder,
		testId = p1.testId
	}, {
		Circle = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row size-1400 radius-circle bg-shift-100 align-x-center align-y-center",
			LayoutOrder = 1
		}, {
			Icon = if p1.icon == nil then nil else TypedReactModule.createElement(FoundationModule.Icon, {
				tag = "content-emphasis",
				name = p1.icon,
				size = FoundationModule.Enums.IconSize.Medium
			})
		}),
		Title = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-body-small text-align-x-center text-truncate-end content-default",
			LayoutOrder = 2,
			Text = p1.label
		})
	})
end