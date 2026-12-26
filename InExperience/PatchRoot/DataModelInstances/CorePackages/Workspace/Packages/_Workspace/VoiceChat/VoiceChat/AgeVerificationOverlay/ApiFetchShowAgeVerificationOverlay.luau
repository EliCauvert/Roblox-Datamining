-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local GetShowAgeVerificationOverlayModule = require(VoiceChat.AgeVerificationOverlay.GetShowAgeVerificationOverlay)
local SetShowAgeVerificationOverlayModule = require(VoiceChat.AgeVerificationOverlay.SetShowAgeVerificationOverlay)
local Parent = VoiceChat.Parent
local PromiseModule = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local MutedErrorFunction = require(Parent.Loggers).mutedError
local Logging = require(Parent.AppCommonLib).Logging

return {
	KeyMapper = function(Text): string
		return "luaapp.showageverificationoverlay." .. Text
	end,
	Fetch = function(p1, Text: string, p2)
		-- upvalues: PerformFetch (copy), GetShowAgeVerificationOverlayModule (copy), MutedErrorFunction (copy), SetShowAgeVerificationOverlayModule (copy), PromiseModule (copy), Logging (copy)
		if type(Text) ~= "string" then
			error("ApiFetchShowAgeVerificationOverlay thunk expects universeId to be a string")
		end
		local p3 = p2 or ""
		
		if type(p3) ~= "string" then
			error("ApiFetchShowAgeVerificationOverlay thunk expects placeId to be a string")
		end
		return PerformFetch.Single("luaapp.showageverificationoverlay." .. Text, function(p4)
			-- upvalues: GetShowAgeVerificationOverlayModule (upval), p1 (copy), Text (copy), p3 (ref), MutedErrorFunction (upval), SetShowAgeVerificationOverlayModule (upval), PromiseModule (upval), Logging (upval)
			return GetShowAgeVerificationOverlayModule(p1, Text, p3):andThen(function(Result)
				-- upvalues: MutedErrorFunction (upval), Text (upval), p4 (copy), SetShowAgeVerificationOverlayModule (upval), PromiseModule (upval), Logging (upval)
				local ResponseBody = Result.responseBody
				local IsVoiceEnabled = ResponseBody.voiceSettings ~= nil and ResponseBody.voiceSettings.isVoiceEnabled
				
				if ResponseBody.showAgeVerificationOverlay then
					MutedErrorFunction(`showAgeVerificationOverlay is deprecated but was truthy for universe {Text}`)
				end
				if ResponseBody == nil or ResponseBody.showAgeVerificationOverlay == nil or ResponseBody.universePlaceVoiceEnabledSettings == nil then
					Logging.warn("Response from GetShowAgeVerificationOverlay is malformed!")
					
					return PromiseModule.reject({ HttpError = Enum.HttpError.OK })
				else
					p4:dispatch(SetShowAgeVerificationOverlayModule(Text, ResponseBody.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice, ResponseBody.universePlaceVoiceEnabledSettings.isUniverseEnabledForVoice, IsVoiceEnabled, ResponseBody.showVoiceOptInOverlay, ResponseBody.universePlaceVoiceEnabledSettings.isUniverseEnabledForAvatarVideo, ResponseBody.elegibleToSeeVoiceUpsell))
					
					return PromiseModule.resolve(Result)
				end
			end)
		end)
	end,
	GetFetchingStatus = function(p4, Text)
		-- upvalues: PerformFetch (copy)
		return PerformFetch.GetStatus(p4, "luaapp.showageverificationoverlay." .. Text)
	end
}