-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local PlayerViewService = game:GetService("PlayerViewService")
local Timeout = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Flags.GetFIntPlayerViewRemoteEventTimeout)()
local RequestDeviceCameraCFrame = RobloxReplicatedStorage:WaitForChild("RequestDeviceCameraCFrame", Timeout)
local ReplicateDeviceCameraCFrame = RobloxReplicatedStorage:WaitForChild("ReplicateDeviceCameraCFrame", Timeout)
local PlayerViewRemoteEventSupportEngineFeature = game:GetEngineFeature("PlayerViewRemoteEventSupport")

if RequestDeviceCameraCFrame and ReplicateDeviceCameraCFrame then
	ReplicateDeviceCameraCFrame.OnClientEvent:Connect(function(Player, p1, Timestamp)
		-- upvalues: PlayerViewRemoteEventSupportEngineFeature (copy), PlayerViewService (copy)
		if PlayerViewRemoteEventSupportEngineFeature then
			PlayerViewService:UpdateDeviceCFrame(Player, p1, Timestamp)
		end
	end)
	RequestDeviceCameraCFrame.OnClientEvent:Connect(function()
		-- upvalues: PlayerViewRemoteEventSupportEngineFeature (copy), PlayerViewService (copy)
		if PlayerViewRemoteEventSupportEngineFeature then
			PlayerViewService:OnCameraCFrameReplicationRequest()
		end
	end)
else
	warn("PlayerViewService failed to initialize.")
end