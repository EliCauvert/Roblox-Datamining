-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Module = {
	tag = function(Object)
		Object:AddTag("RbxDefaultVoiceDevice")
	end,
	isVoiceChatAudioDeviceInput = function(Object)
		return Object:HasTag("RbxDefaultVoiceDevice")
	end
}

function Module.hasVoiceChatAudioDeviceInput(List): boolean
	-- upvalues: Module (copy)
	if not List then
		return false
	end
	for i in List do
		if Module.isVoiceChatAudioDeviceInput(i) then
			return true
		end
	end
	return false
end

return Module