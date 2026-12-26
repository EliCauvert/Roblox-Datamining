-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.React)
local AnimatedVisibilityContextModule = require(script.Parent.AnimatedVisibilityContext)

return function()
	-- upvalues: ReactModule (copy), AnimatedVisibilityContextModule (copy)
	local UseContextResult = ReactModule.useContext(AnimatedVisibilityContextModule)
	
	if UseContextResult then
		return UseContextResult
	else
		warn("useAnimatedVisibility must be used within a AnimatedVisibilityProvider")
		
		return nil
	end
end