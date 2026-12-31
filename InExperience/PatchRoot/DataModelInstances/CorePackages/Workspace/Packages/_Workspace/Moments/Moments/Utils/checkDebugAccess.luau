local Players = game:GetService("Players")
local Moments = script:FindFirstAncestor("Moments")
local SharedFlagsModule = require(Moments.Parent.SharedFlags)
local ParseUserAllowListModule = require(Moments.Utils.parseUserAllowList)

return function()
	-- upvalues: Players (copy), ParseUserAllowListModule (copy), SharedFlagsModule (copy)
	local LocalPlayer = Players.LocalPlayer
	
	return if LocalPlayer then ParseUserAllowListModule(SharedFlagsModule.FStringMomentsDebugModeAllowList, LocalPlayer.UserId) else false
end