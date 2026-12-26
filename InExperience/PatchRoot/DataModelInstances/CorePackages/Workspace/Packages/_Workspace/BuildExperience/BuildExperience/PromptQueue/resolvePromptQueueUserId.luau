-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Players = game:GetService("Players")
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore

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