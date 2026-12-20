local Parent = script:FindFirstAncestor("PageRuntime").Parent
local DefaultFocusRefBoxOfModule = require(Parent.PageRuntime.defaultFocusRefBoxOf)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1)
	-- upvalues: SignalsReactModule (copy), DefaultFocusRefBoxOfModule (copy)
	return SignalsReactModule.useSignalState(DefaultFocusRefBoxOfModule(p1)).ref
end