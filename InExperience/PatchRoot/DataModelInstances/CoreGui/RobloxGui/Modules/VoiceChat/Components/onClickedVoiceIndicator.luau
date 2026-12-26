-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Players = game:GetService("Players")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Constants = require(game:GetService("CorePackages").Workspace.Packages.VoiceChat).Constants
local Default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local NewResult = require(RobloxGui.Modules.SelfView.Analytics).new()

return function(p1, Connecting, p2)
	-- upvalues: Players (copy), Constants (copy), Default (copy), NewResult (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer then
		if p1 ~= tostring(LocalPlayer.UserId) then
			Default:ToggleMutePlayer(tonumber(p1), p2)
		elseif Connecting == Constants.VOICE_STATE.ERROR then
			Default:RejoinPreviousChannel()
		else
			if Connecting == Constants.VOICE_STATE.CONNECTING then
				Default:ShowVoiceChatLoadingMessage()
			else
				NewResult:setLastCtx("bubbleChatToggle")
				Default:ToggleMic(p2)
			end
		end
	end
end