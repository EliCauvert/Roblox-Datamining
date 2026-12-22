local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local IsEngineFeatureEnabledFunction = require(Parent.EngineSignals.engineMembers).isEngineFeatureEnabled
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GamePlayButtonExperimentsModule = require(GamePlayButton.Generated.GamePlayButtonExperiments)

return {
	name = "AgeVerificationVoice",
	applies = function(p1, _)
		-- upvalues: IsEngineFeatureEnabledFunction (copy)
		return p1.source ~= "action" and IsEngineFeatureEnabledFunction("VoiceChatSupported")
	end,
	run = function(p1, _, _): string
		-- upvalues: Parent (copy), GamePlayButtonExperimentsModule (copy), GetRuntimeHostFunction (copy)
		local GetResult = require(Parent.Games.Generated.DataStores.AgeVerificationOverlayDataStore).get().get(p1.universeId)
		local DataResult = if GetResult.status(false) == "Ready" then GetResult.data(false) else nil
		
		if DataResult ~= nil and DataResult.isUniverseEnabledForVoice and DataResult.elegibleToSeeVoiceUpsell and GamePlayButtonExperimentsModule.VoiceUpsell.layer ~= "" then
			GamePlayButtonExperimentsModule.VoiceUpsell.logExposure()
		end
		return if DataResult == nil or not DataResult.showVoiceOptInOverlay then "continue" elseif GetRuntimeHostFunction().experiments.policy("ShowVoiceUpsellV2", false) == true then "continue" else "continue"
	end
}