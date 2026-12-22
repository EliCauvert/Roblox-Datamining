local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiVariableItemWidthCarouselModule = require(Parent.SduiCollections.Components.SduiVariableItemWidthCarousel)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), SduiVariableItemWidthCarouselModule (copy)
	return TypedReactModule.createElement(SduiVariableItemWidthCarouselModule.react(), { viewModel = p1.viewModel })
end)