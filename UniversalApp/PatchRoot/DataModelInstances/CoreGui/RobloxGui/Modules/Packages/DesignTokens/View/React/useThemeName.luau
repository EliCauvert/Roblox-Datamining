local Parent = script:FindFirstAncestor("DesignTokens").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsReactModule = require(Parent.SignalsReact)

return function()
	-- upvalues: SignalsReactModule (copy), GetRuntimeHostFunction (copy)
	return require(script.Parent.foundationThemeName)(SignalsReactModule.useSignalState(GetRuntimeHostFunction().getTheme).name)
end