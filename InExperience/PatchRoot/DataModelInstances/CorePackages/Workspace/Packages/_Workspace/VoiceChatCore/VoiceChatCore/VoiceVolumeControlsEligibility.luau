-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local VoiceChatService = game:GetService("VoiceChatService")
local VoiceVolumeControlsEnableCreatorVoiceVolumeOptOutEngineFeature = game:GetEngineFeature("VoiceVolumeControlsEnableCreatorVoiceVolumeOptOut")
local VoiceVolumeControlsCreatorVoiceVolumeOptOutDefaultBehaviorIsEnabledEngineFeature = game:GetEngineFeature("VoiceVolumeControlsCreatorVoiceVolumeOptOutDefaultBehaviorIsEnabled")

local function resolveEnableVoiceVolumeControls(EnableVoiceVolumeControls) --[[ Line: 10 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: VoiceVolumeControlsCreatorVoiceVolumeOptOutDefaultBehaviorIsEnabledEngineFeature (copy)
	return EnableVoiceVolumeControls == Enum.RolloutState.Enabled or EnableVoiceVolumeControls ~= Enum.RolloutState.Disabled and VoiceVolumeControlsCreatorVoiceVolumeOptOutDefaultBehaviorIsEnabledEngineFeature
end

return {
	isCreatorVoiceVolumeControlsEnabled = function()
		-- upvalues: VoiceVolumeControlsEnableCreatorVoiceVolumeOptOutEngineFeature (copy), VoiceChatService (copy), VoiceVolumeControlsCreatorVoiceVolumeOptOutDefaultBehaviorIsEnabledEngineFeature (copy), resolveEnableVoiceVolumeControls (copy)
		if VoiceVolumeControlsEnableCreatorVoiceVolumeOptOutEngineFeature then
			local EnableVoiceVolumeControls = VoiceChatService.EnableVoiceVolumeControls
			
			return resolveEnableVoiceVolumeControls(EnableVoiceVolumeControls)
		else
			return true
		end
	end,
	isVoiceChatVolumeSliderVisible = function(p1, p2)
		-- upvalues: VoiceVolumeControlsEnableCreatorVoiceVolumeOptOutEngineFeature (copy), VoiceChatService (copy), VoiceVolumeControlsCreatorVoiceVolumeOptOutDefaultBehaviorIsEnabledEngineFeature (copy), resolveEnableVoiceVolumeControls (copy)
		local Flag: boolean = p1
		
		if Flag then
			Flag = p2
			
			if Flag then
				if VoiceVolumeControlsEnableCreatorVoiceVolumeOptOutEngineFeature then
					local EnableVoiceVolumeControls = VoiceChatService.EnableVoiceVolumeControls
					
					return resolveEnableVoiceVolumeControls(EnableVoiceVolumeControls)
				end
				Flag = true
			end
		end
		return Flag
	end
}