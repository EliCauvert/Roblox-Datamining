local Parent = script:FindFirstAncestor("RoseSideSheet").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "row auto-y size-full-1000 align-y-center padding-left-xsmall",
		onActivated = p1.onActivated,
		LayoutOrder = p1.layoutOrder,
		testId = p1.testId
	}, {
		IconBox = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row size-1000 align-x-center align-y-center",
			LayoutOrder = 1
		}, {
			Icon = if p1.icon == nil then nil else TypedReactModule.createElement(FoundationModule.Icon, {
				tag = "content-default",
				name = p1.icon,
				size = FoundationModule.Enums.IconSize.Medium
			})
		}),
		Label = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "fill auto-y text-label-medium text-wrap padding-x-xsmall content-default",
			LayoutOrder = 2,
			Text = p1.label
		})
	})
end