-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local IXPServiceWrapper = require(script:FindFirstAncestor("VoiceChatCore").Parent.IXPServiceWrapper).IXPServiceWrapper
game:DefineFastFlag("BatchVoiceParticipantsUpdates", false)
local ThrottleVoiceParticipantsUpdateLayerName = game:DefineFastString("ThrottleVoiceParticipantsUpdateLayerName", "Voice.Performance")
local ThrottleVoiceParticipantsUpdateLayerValue = game:DefineFastString("ThrottleVoiceParticipantsUpdateLayerValue", "BatchVoiceParticipantsUpdates")
local v1 = nil
local v2 = nil

if game:GetFastFlag("BatchVoiceParticipantsUpdates") then
	v1, v4 = pcall(function()
		-- upvalues: IXPServiceWrapper (copy), ThrottleVoiceParticipantsUpdateLayerName (copy)
		return IXPServiceWrapper:GetLayerData(ThrottleVoiceParticipantsUpdateLayerName)
	end)
end
return function()
	-- upvalues: v1 (ref), v2 (ref), ThrottleVoiceParticipantsUpdateLayerValue (copy)
	return game:GetFastFlag("BatchVoiceParticipantsUpdates") and (v1 and (v2 and v2[ThrottleVoiceParticipantsUpdateLayerValue]))
end