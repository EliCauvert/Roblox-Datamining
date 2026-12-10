local Players = game:GetService("Players")
local LocalUserIdStore = require(script:FindFirstAncestor("BuildExperience").Parent.LocalUserIdStore).LocalUserIdStore

return function()
	-- upvalues: LocalUserIdStore (copy), Players (copy)
	local Number: number? = tonumber(LocalUserIdStore.getCurrentUserId(false))
	
	if Number == nil then
		local LocalPlayer = Players.LocalPlayer
		
		return if LocalPlayer == nil then 0 else LocalPlayer.UserId
	else
		return Number
	end
end