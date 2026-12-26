-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Default = require(SquadsCore.Parent.CrossExperienceVoice).CrossExperienceVoiceManager.default
local SquadVoiceEuModalConsentGivenKey = require(SquadsCore.Common.Constants).SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY
local SquadVoiceEuModalSeenKey = require(SquadsCore.Common.Constants).SQUAD_VOICE_EU_MODAL_SEEN_KEY
local SquadPromptTypeModule = require(SquadsCore.Enums.SquadPromptType)
local SetTableAppStorageKeyFunction = require(SquadsCore.Utils.appStorageAccess).setTableAppStorageKey

return function(Callback, p1, Input, Input1)
	-- upvalues: SquadPromptTypeModule (copy), SetTableAppStorageKeyFunction (copy), SquadVoiceEuModalSeenKey (copy), HttpService (copy), SquadVoiceEuModalConsentGivenKey (copy), Default (copy)
	return function(p2)
		-- upvalues: Callback (copy), SquadPromptTypeModule (upval), Input (copy), p1 (copy), Input1 (copy), SetTableAppStorageKeyFunction (upval), SquadVoiceEuModalSeenKey (upval), HttpService (upval), SquadVoiceEuModalConsentGivenKey (upval), Default (upval)
		Callback(p2, {
			promptType = SquadPromptTypeModule.EuVoiceConsentPrompt,
			onConfirm = function()
				-- upvalues: Input (upval), p1 (upval), Input1 (upval), SetTableAppStorageKeyFunction (upval), SquadVoiceEuModalSeenKey (upval), HttpService (upval), SquadVoiceEuModalConsentGivenKey (upval), Default (upval)
				Input[p1] = true
				Input1[p1] = true
				SetTableAppStorageKeyFunction(SquadVoiceEuModalSeenKey, HttpService:JSONEncode(Input))
				SetTableAppStorageKeyFunction(SquadVoiceEuModalConsentGivenKey, HttpService:JSONEncode(Input1))
				Default.default.VoiceEuModalConsented:Fire()
			end,
			onCancel = function()
				-- upvalues: Input (upval), p1 (upval), SetTableAppStorageKeyFunction (upval), SquadVoiceEuModalSeenKey (upval), HttpService (upval), Default (upval)
				Input[p1] = true
				SetTableAppStorageKeyFunction(SquadVoiceEuModalSeenKey, HttpService:JSONEncode(Input))
				Default.default.VoiceEuModalRefused:Fire()
			end
		})
	end
end