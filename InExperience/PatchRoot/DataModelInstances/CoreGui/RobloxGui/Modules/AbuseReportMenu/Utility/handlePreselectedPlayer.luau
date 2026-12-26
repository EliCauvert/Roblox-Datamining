-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local ConstantsModule = require(AbuseReportMenu.Components.Constants)
local TnSIXPWrapperModule = require(AbuseReportMenu.IXP.TnSIXPWrapper)
local Default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

local function v5(Player): boolean --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Default (copy)
	return Default:getRecentUsersInteractionData()[tostring(Player.UserId)] ~= nil
end

function handlePreselectedPlayer(Player: Player, p1, Callback: (any) -> (), Callback1: (any) -> ())
	-- upvalues: Default (copy), ConstantsModule (copy), TnSIXPWrapperModule (copy), v5 (copy)
	if p1 and v5(Player) then
		Callback({
			type = ConstantsModule.PlayerMenuActions.UpdateMethodOfAbuse,
			methodOfAbuse = ConstantsModule.AbuseMethods.VoiceChat
		})
		Callback1({
			type = ConstantsModule.AnalyticsActions.SetTypeOfAbuseSelection,
			selection = ConstantsModule.AbuseMethods.VoiceChat
		})
		Callback1({
			type = ConstantsModule.AnalyticsActions.SetPreselectedAbuseSelection,
			selection = ConstantsModule.AbuseMethods.VoiceChat
		})
	elseif TnSIXPWrapperModule.getReportAnythingAvatarEnabled() then
		Callback({
			type = ConstantsModule.PlayerMenuActions.UpdateMethodOfAbuse,
			methodOfAbuse = ConstantsModule.AbuseMethods.TextChat
		})
		Callback1({
			type = ConstantsModule.AnalyticsActions.SetTypeOfAbuseSelection,
			selection = ConstantsModule.AbuseMethods.TextChat
		})
		Callback1({
			type = ConstantsModule.AnalyticsActions.SetPreselectedAbuseSelection,
			selection = ConstantsModule.AbuseMethods.TextChat
		})
	else
		Callback1({
			selection = "None",
			type = ConstantsModule.AnalyticsActions.SetPreselectedAbuseSelection
		})
	end
	Callback({
		type = ConstantsModule.PlayerMenuActions.SetPreselectedPlayer,
		player = Player
	})
end

return handlePreselectedPlayer