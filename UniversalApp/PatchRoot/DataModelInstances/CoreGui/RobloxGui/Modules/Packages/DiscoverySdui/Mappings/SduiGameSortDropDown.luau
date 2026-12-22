local _ = script:FindFirstAncestor("DiscoverySdui").Parent

return table.freeze({
	inputs = function(p1, p2)
		local SduiContextResult = p1.sduiContext(p2)
		
		return {
			size = p1.props(p2).size,
			configKey = SduiContextResult.configKey,
			appPage = SduiContextResult.appPage
		}
	end
})