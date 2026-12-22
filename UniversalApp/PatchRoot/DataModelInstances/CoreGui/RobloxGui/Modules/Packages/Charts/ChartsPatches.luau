local HostFlagsModule = require(script:FindFirstAncestor("Charts").Parent.PlatformFlags.hostFlags)

return {
	ChartsAudienceFilter = function()
		-- upvalues: HostFlagsModule (copy)
		return HostFlagsModule().FFlagSduiChartsAudienceFilter
	end
}