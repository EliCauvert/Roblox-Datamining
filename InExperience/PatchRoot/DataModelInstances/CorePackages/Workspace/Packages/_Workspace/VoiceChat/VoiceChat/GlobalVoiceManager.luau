-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("VoiceChat").Parent
local VoiceChatCoreModule = require(Parent.VoiceChatCore)
local CrossExperienceVoiceModule = require(Parent.CrossExperienceVoice)
local CrossExperienceModule = require(Parent.CrossExperience)
local SharedFlagsModule = require(Parent.SharedFlags)
local Default = VoiceChatCoreModule.CoreVoiceManager.default
local Default1 = CrossExperienceVoiceModule.CrossExperienceVoiceManager.default
local AudioFocusManagement = CrossExperienceModule.Constants.AUDIO_FOCUS_MANAGEMENT
local FFlagEnableCrossExpVoice = SharedFlagsModule.GetFFlagEnableCrossExpVoice()
local FFlagEnableCrossExperienceVoiceCaptureMute = SharedFlagsModule.GetFFlagEnableCrossExperienceVoiceCaptureMute()
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local T = {}
	setmetatable(T, Module)
	
	return T
end

function Module:isPublicVoiceFocused(): boolean
	-- upvalues: FFlagEnableCrossExpVoice (copy), Default1 (copy), AudioFocusManagement (copy)
	return not FFlagEnableCrossExpVoice or Default1:getCurrentAudioContext() == AudioFocusManagement.UGC.CONTEXT_ID
end

function Module:isPrivateVoiceFocused(): boolean
	-- upvalues: FFlagEnableCrossExpVoice (copy), Default1 (copy), AudioFocusManagement (copy)
	return FFlagEnableCrossExpVoice and Default1:getCurrentAudioContext() == AudioFocusManagement.CEV.CONTEXT_ID
end

function Module:MuteAll(p1)
	-- upvalues: FFlagEnableCrossExperienceVoiceCaptureMute (copy), Default1 (copy), Default (copy)
	if self:isPrivateVoiceFocused() and FFlagEnableCrossExperienceVoiceCaptureMute then
		Default1:muteAll(p1)
	end
	if self:isPublicVoiceFocused() and Default:UserVoiceEnabled() and Default:IsInitialized() then
		Default:MuteAll(true, p1)
	end
end

function Module:UnmuteAll(p1)
	-- upvalues: FFlagEnableCrossExperienceVoiceCaptureMute (copy), Default1 (copy), Default (copy)
	if self:isPrivateVoiceFocused() and FFlagEnableCrossExperienceVoiceCaptureMute then
		Default1:unmuteAll(p1)
	end
	if self:isPublicVoiceFocused() and Default:UserVoiceEnabled() and Default:IsInitialized() then
		Default:MuteAll(false, p1)
	end
end

Module.default = Module.new()

return Module