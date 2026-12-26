-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UserService = game:GetService("UserService")

function getDisplayNameFromUserId(p1)
	-- upvalues: UserService (copy)
	local Success, Result = pcall(function()
		-- upvalues: UserService (upval), p1 (copy)
		return UserService:GetUserInfosByUserIdsAsync({ (tonumber(p1)) })[1]
	end)
	
	return if Success then Result.DisplayName else ""
end

return getDisplayNameFromUserId