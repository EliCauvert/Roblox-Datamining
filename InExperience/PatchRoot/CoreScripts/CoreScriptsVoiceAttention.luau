-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Players = game:GetService("Players")
local _ = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local FaceAnimatorService = game:GetService("FaceAnimatorService")
require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default.participantsUpdate.Event:Connect(function(List)
	-- upvalues: Players (copy)
	for UserId, Value in pairs(List) do
		local Player = Players:GetPlayerByUserId(UserId)
		
		if Player then
			Player:SetAttribute("RBXAttentionVoiceIsActive", Value.isSignalActive)
		end
	end
end)

local function setLocalPlayerVideoAnimationEnabled() --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Players (copy), FaceAnimatorService (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer then
		LocalPlayer:SetAttribute("RBXAttentionVideoAnimationEnabled", FaceAnimatorService.VideoAnimationEnabled)
	end
end



setLocalPlayerVideoAnimationEnabled()
FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"):Connect(setLocalPlayerVideoAnimationEnabled)