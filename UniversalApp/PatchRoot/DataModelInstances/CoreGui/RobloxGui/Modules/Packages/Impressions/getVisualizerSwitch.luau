local Parent = script:FindFirstAncestor("Impressions").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local VisualizerSwitchStateStoreModule = require(script.Parent.Generated.StateStores.VisualizerSwitchStateStore)
local ImpressionsVisualizerSwitchSeed = HostScopedModule("Impressions.VisualizerSwitchSeed", function(_)
	-- upvalues: HostFlagsModule (copy), VisualizerSwitchStateStoreModule (copy)
	if HostFlagsModule().FFlagDebugEnableImpressionsVisualizer then
		VisualizerSwitchStateStoreModule.get().setIsEnabled(true)
	end
	return { dispose = function() end }
end)

return table.freeze({
	get = function()
		-- upvalues: ImpressionsVisualizerSwitchSeed (copy), VisualizerSwitchStateStoreModule (copy)
		ImpressionsVisualizerSwitchSeed.get()
		
		return VisualizerSwitchStateStoreModule.get()
	end
})