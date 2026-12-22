local Parent = script:FindFirstAncestor("AppComposition").Parent
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local SignalsReactModule = require(Parent.SignalsReact)

return function()
	-- upvalues: GetCompositionLayoutModule (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState(GetCompositionLayoutModule().getLayout)
end