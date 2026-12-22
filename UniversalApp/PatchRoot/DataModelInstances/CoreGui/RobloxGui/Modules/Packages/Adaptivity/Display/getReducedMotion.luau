local CreateReducedMotionModule = require(script.Parent.createReducedMotion)
local AdaptivityReducedMotion = require(script:FindFirstAncestor("Adaptivity").Parent.Host.hostScoped)("Adaptivity.reducedMotion", function(_)
	-- upvalues: CreateReducedMotionModule (copy)
	local ReducedMotionModule, ReducedMotionModule2 = CreateReducedMotionModule(UserSettings():GetService("UserGameSettings"))
	
	return {
		getter = ReducedMotionModule,
		dispose = ReducedMotionModule2
	}
end)

return function()
	-- upvalues: AdaptivityReducedMotion (copy)
	return AdaptivityReducedMotion.get().getter
end