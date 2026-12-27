local VoiceChatAudioDeviceInputModule = {
	tag = function(Object)
		Object:AddTag("RbxDefaultVoiceDevice")
	end,
	isVoiceChatAudioDeviceInput = function(Object)
		return Object:HasTag("RbxDefaultVoiceDevice")
	end
}

function VoiceChatAudioDeviceInputModule.hasVoiceChatAudioDeviceInput(List): boolean
	-- upvalues: VoiceChatAudioDeviceInputModule (copy)
	if not List then
		return false
	end
	for i in List do
		if VoiceChatAudioDeviceInputModule.isVoiceChatAudioDeviceInput(i) then
			return true
		end
	end
	return false
end

return VoiceChatAudioDeviceInputModule