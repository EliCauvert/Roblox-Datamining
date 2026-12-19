local _ = script:FindFirstAncestor("SduiCollections").Parent

return table.freeze({
	inputs = function(p1, p2)
		local PropsResult = p1.props(p2)
		
		return {
			filterGroups = PropsResult.filterGroups,
			onFilterApplied = PropsResult.onFilterApplied,
			impressionEventName = PropsResult.impressionEventName,
			skipItemImpressionsLog = PropsResult.skipItemImpressionsLog,
			onFilterClick = PropsResult.onFilterClick,
			title = PropsResult.title,
			backgroundStyle = PropsResult.backgroundStyle,
			tag = PropsResult.tag,
			sduiContext = p1.sduiContext(p2),
			analyticsContext = PropsResult.analyticsContext
		}
	end
})