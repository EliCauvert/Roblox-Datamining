-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local DependenciesModule = require(script:FindFirstAncestor("CrossExperienceVoice").dependencies)
local ExperimentCacheManager = DependenciesModule.ExperimentCacheManager.ExperimentCacheManager
local GetFFlagEnableCrossExpVoiceFunction = DependenciesModule.SharedFlags.GetFFlagEnableCrossExpVoice
local CrossExpVoiceIXPLayer = game:DefineFastString("CrossExpVoiceIXPLayer", "Social.PartyVoice")
local DebugCrossExpVoiceIXPLayer = game:DefineFastString("DebugCrossExpVoiceIXPLayer", "")
local PartyVoiceVolumeEngineFeature = game:GetEngineFeature("PartyVoiceVolume")
local Module = {}
Module.__index = Module
local Config = {
	CrossExpVoiceDebugVariant_0 = { partyVoiceExp = false },
	CrossExpVoiceDebugVariant_1 = { partyVoiceExp = true }
}

function Module.new()
	-- upvalues: Module (copy)
	local Config = { initialized = false, variant = {} }
	setmetatable(Config, Module)
	
	return Config
end

function Module:initialize()
	-- upvalues: ExperimentCacheManager (copy), CrossExpVoiceIXPLayer (copy), DebugCrossExpVoiceIXPLayer (copy), Config (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(CrossExpVoiceIXPLayer)
	
	if LayerVariables ~= nil then
		self.initialized = true
		self.variant = table.clone(LayerVariables)
	end
	if DebugCrossExpVoiceIXPLayer ~= "None" then
		self.initialized = true
		self.variant = Config[DebugCrossExpVoiceIXPLayer] or self.variant
	end
end

function Module:logLayerExposure()
	-- upvalues: ExperimentCacheManager (copy), CrossExpVoiceIXPLayer (copy)
	ExperimentCacheManager.default:logLayerExposure(CrossExpVoiceIXPLayer)
end

function Module.getHasPartyVoiceVolume()
	-- upvalues: PartyVoiceVolumeEngineFeature (copy), Module (copy)
	return PartyVoiceVolumeEngineFeature and Module.default.variant.partyVoiceExp
end

Module.default = if GetFFlagEnableCrossExpVoiceFunction() then Module.new() else nil

return Module