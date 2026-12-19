local Parent = script:FindFirstAncestor("SduiPage").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsReactModule = require(Parent.SignalsReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), SduiNodeModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.viewModel.sduiRoot)
	
	return if UseSignalStateResult == nil then nil else TypedReactModule.createElement(SduiNodeModule, { node = UseSignalStateResult })
end)