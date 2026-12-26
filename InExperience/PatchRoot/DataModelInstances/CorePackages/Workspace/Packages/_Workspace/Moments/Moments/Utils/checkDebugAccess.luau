-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Players = game:GetService("Players")
local Moments = script:FindFirstAncestor("Moments")
local GetFStringMomentsDebugModeAllowListModule = require(Moments.Flags.GetFStringMomentsDebugModeAllowList)
local ParseUserAllowListModule = require(Moments.Utils.parseUserAllowList)

return function()
	-- upvalues: Players (copy), ParseUserAllowListModule (copy), GetFStringMomentsDebugModeAllowListModule (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer then
		return ParseUserAllowListModule(GetFStringMomentsDebugModeAllowListModule(), LocalPlayer.UserId)
	else
		return false
	end
end