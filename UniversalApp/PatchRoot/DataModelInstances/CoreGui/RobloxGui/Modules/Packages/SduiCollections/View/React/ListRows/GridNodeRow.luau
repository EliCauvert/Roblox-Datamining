local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), SduiNodeModule (copy)
	return TypedReactModule.createElement(SduiNodeModule, { node = p1.viewModel })
end)