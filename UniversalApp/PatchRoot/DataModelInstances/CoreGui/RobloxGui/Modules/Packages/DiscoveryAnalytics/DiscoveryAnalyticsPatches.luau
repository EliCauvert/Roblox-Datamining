local HostFlagsModule = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.PlatformFlags.hostFlags)

return {
	GameImpressionsMobileAdsId = function()
		-- upvalues: HostFlagsModule (copy)
		return HostFlagsModule().FFlagLuaAppGameImpressionsMobileAdsId
	end
}