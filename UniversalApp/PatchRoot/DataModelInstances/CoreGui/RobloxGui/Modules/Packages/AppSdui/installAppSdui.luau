local Parent = script:FindFirstAncestor("AppSdui").Parent
local CreateCapabilitySourceModule = require(script.Parent.ClientSources.createCapabilitySource)
local CreatePolicySourceModule = require(script.Parent.ClientSources.createPolicySource)
local CreateResponsiveSourceModule = require(script.Parent.ClientSources.createResponsiveSource)
local SduiPolicyKeysModule = require(script.Parent.Generated.SduiPolicyKeys)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetContentSourcesFunction = require(Parent.SduiBuilder.getContentSources).getContentSources
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local SetSduiAppFunctionsFunction = require(Parent.SduiBuilder.SduiEnvironment).setSduiAppFunctions

return function(p1)
	-- upvalues: Parent (copy), GetContentSourcesFunction (copy), GetRuntimeHostFunction (copy), CreateResponsiveSourceModule (copy), GetInputStoreModule (copy), CreatePolicySourceModule (copy), SduiPolicyKeysModule (copy), CreateCapabilitySourceModule (copy), GetSduiLoggerFunction (copy), SetSduiAppFunctionsFunction (copy)
	require(script.Parent.Generated.SduiDefaultActionHandler)()
	require(Parent.DiscoveryAnalytics.registerGridDiagnostics)()
	local TriggerFeedback = if p1 then p1.triggerFeedback else nil
	local ContentSources = GetContentSourcesFunction()
	require(script.Parent.Generated.HydrationSources)()
	require(script.Parent.Generated.SduiTemplateBundle)()
	require(script.Parent.Generated.ClientHints)()
	local RuntimeHost = GetRuntimeHostFunction()
	ContentSources.register("responsive", CreateResponsiveSourceModule(RuntimeHost, GetInputStoreModule()))
	ContentSources.register("policy", CreatePolicySourceModule(RuntimeHost, SduiPolicyKeysModule))
	ContentSources.register("capability", CreateCapabilitySourceModule())
	local Config = nil
	local config = {
		getDependencies = function(_)
			-- upvalues: Config (ref), GetSduiLoggerFunction (upval), TriggerFeedback (copy)
			if Config == nil then
				Config = {
					logger = GetSduiLoggerFunction(),
					triggerFeedback = TriggerFeedback
				}
			end
			return Config
		end,
		getImageData = function(_)
			return nil
		end,
		getVideoElectionPolicy = function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiVideoPlayback.createVideoElectionPolicy)(require(Parent.SponsoredTile.createOneByTwoTileScoring))
		end
	}
	SetSduiAppFunctionsFunction(config)
	
	return config
end