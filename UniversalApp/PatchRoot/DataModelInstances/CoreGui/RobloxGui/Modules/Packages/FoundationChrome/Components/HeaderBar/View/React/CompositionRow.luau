local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseCompositionRowBindingModule = require(script.Parent.useCompositionRowBinding)

return function(p1)
	-- upvalues: UseCompositionRowBindingModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local UseCompositionRowBindingModuleResult = UseCompositionRowBindingModule(p1.composition, p1.top, p1.shouldCompensate)
	local Geometry = UseCompositionRowBindingModuleResult.geometry
	
	return TypedReactModule.createElement(FoundationModule.View, {
		AnchorPoint = Geometry.AnchorPoint,
		Position = UseCompositionRowBindingModuleResult.position,
		Size = p1.size or UDim2.fromScale(1, 1),
		padding = UseCompositionRowBindingModuleResult.padding,
		sizeConstraint = Geometry.sizeConstraint,
		testId = p1.testId
	}, p1.children)
end