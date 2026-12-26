-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local RobloxTranslatorModule = require(game:GetService("CorePackages").Workspace.Packages.RobloxTranslator)
local FriendingUtilityModule = require(RobloxGui.Modules.FriendingUtility)
local SendNotificationInfo = RobloxGui:WaitForChild("SendNotificationInfo")
local FFlagRemoveHardCodedFriendLimitPromptModule = require(RobloxGui.Modules.Flags.FFlagRemoveHardCodedFriendLimitPrompt)

return function(Player, p1)
	-- upvalues: FFlagRemoveHardCodedFriendLimitPromptModule (copy), RbxAnalyticsService (copy), Players (copy), LocalPlayer (copy), FriendingUtilityModule (copy), SendNotificationInfo (copy), RobloxTranslatorModule (copy)
	return function()
		-- upvalues: FFlagRemoveHardCodedFriendLimitPromptModule (upval), RbxAnalyticsService (upval), Player (copy), Players (upval), LocalPlayer (upval), FriendingUtilityModule (upval), p1 (copy), SendNotificationInfo (upval), RobloxTranslatorModule (upval)
		coroutine.wrap(function()
			-- upvalues: FFlagRemoveHardCodedFriendLimitPromptModule (upval), RbxAnalyticsService (upval), Player (upval), Players (upval), LocalPlayer (upval), FriendingUtilityModule (upval), p1 (upval), SendNotificationInfo (upval), RobloxTranslatorModule (upval)
			if FFlagRemoveHardCodedFriendLimitPromptModule then
				RbxAnalyticsService:ReportCounter("PlayerDropDown-RequestFriendship")
				RbxAnalyticsService:TrackEvent("Game", "RequestFriendship", "PlayerDropDown")
				
				if Player.Parent == Players then
					LocalPlayer:RequestFriendship(Player)
				end
			else
				local FriendCountAsync: number = FriendingUtilityModule:GetFriendCountAsync(Player.UserId)
				local FriendCountAsync1: number = FriendingUtilityModule:GetFriendCountAsync(LocalPlayer.UserId)
				
				if not FriendCountAsync1 or not FriendCountAsync then return end
				if FriendCountAsync1 < 200 and FriendCountAsync < 200 then
					RbxAnalyticsService:ReportCounter("PlayerDropDown-RequestFriendship")
					RbxAnalyticsService:TrackEvent("Game", "RequestFriendship", "PlayerDropDown")
					
					if Player.Parent == Players then
						LocalPlayer:RequestFriendship(Player)
					end
				elseif FriendCountAsync1 >= 200 then
					SendNotificationInfo:Fire({
						Text = "You are at the max friends limit.",
						Duration = 5,
						Title = if p1 then "Cannot accept friend request" else "Cannot send friend request"
					})
				else
					if FriendCountAsync >= 200 then
						SendNotificationInfo:Fire({
							Duration = 5,
							Title = if p1 then "Cannot accept friend request" else "Cannot send friend request",
							Text = RobloxTranslatorModule:FormatByKey("InGame.PlayerDropDown.OtherPlayerFriendLimit", { RBX_NAME = Player.Name })
						})
					end
				end
			end
		end)()
	end
end