-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local ConfigureRoduxUsersModule = require(ProfileQRCode.Networking.configureRoduxUsers)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch

return function()
	-- upvalues: UseDispatchFunction (copy), ConfigureRoduxUsersModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	
	return function(p1)
		-- upvalues: UseDispatchResult (copy), ConfigureRoduxUsersModule (upval)
		return UseDispatchResult(ConfigureRoduxUsersModule.GetUserV2FromUserId.API(p1))
	end
end