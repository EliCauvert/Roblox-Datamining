local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "row align-y-center gap-xsmall size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex
	}, {
		LeadingLine = TypedReactModule.createElement(FoundationModule.View, { tag = "grow", LayoutOrder = 1 }, {
			Divider = TypedReactModule.createElement(FoundationModule.Divider)
		}),
		ButtonOutline = TypedReactModule.createElement(FoundationModule.View, {
			tag = "auto-xy stroke-default radius-circle",
			LayoutOrder = 2
		}, { Cta = p1.ctaComponent }),
		TrailingLine = TypedReactModule.createElement(FoundationModule.View, { tag = "grow", LayoutOrder = 3 }, {
			Divider = TypedReactModule.createElement(FoundationModule.Divider)
		})
	})
end