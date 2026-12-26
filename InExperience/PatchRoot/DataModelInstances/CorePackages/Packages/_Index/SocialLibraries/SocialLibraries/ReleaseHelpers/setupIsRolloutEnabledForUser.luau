-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local DependenciesModule = require(script.Parent.Parent.dependencies)
local ThrottleUserIdModule = require(script.Parent.throttleUserId)

return function(Callback)
	-- upvalues: DependenciesModule (copy), ThrottleUserIdModule (copy)
	return function()
		-- upvalues: DependenciesModule (upval), ThrottleUserIdModule (upval), Callback (copy)
		local LocalPlayer = DependenciesModule.Players.LocalPlayer
		
		if LocalPlayer and LocalPlayer.UserId then
			return ThrottleUserIdModule({ throttle = Callback(), userId = LocalPlayer.UserId })
		else
			return false
		end
	end
end