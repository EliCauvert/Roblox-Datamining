local Parent = script:FindFirstAncestor("Adaptivity").Parent
local GetReducedMotionModule = require(Parent.Adaptivity.Display.getReducedMotion)
local SignalsReactModule = require(Parent.SignalsReact)

return function()
	-- upvalues: SignalsReactModule (copy), GetReducedMotionModule (copy)
	return SignalsReactModule.useSignalState(GetReducedMotionModule())
end