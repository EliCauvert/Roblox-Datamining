-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ShowOnboardingModalModule = require(script.Parent.Parent.Actions.ShowOnboardingModal)

return function(p1)
	-- upvalues: ShowOnboardingModalModule (copy)
	return function(p2)
		-- upvalues: ShowOnboardingModalModule (upval), p1 (copy)
		p2:dispatch(ShowOnboardingModalModule(p1))
	end
end