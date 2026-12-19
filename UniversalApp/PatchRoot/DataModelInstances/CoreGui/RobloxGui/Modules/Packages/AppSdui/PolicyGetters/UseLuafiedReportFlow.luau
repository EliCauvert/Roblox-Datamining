local _ = script:FindFirstAncestor("AppSdui").Parent

return function(p1, p2)
	local UseLuafiedReportFlow = p1.experiments.policy("UseLuafiedReportFlow", p2)
	
	return if UseLuafiedReportFlow == nil then p1.getDisplayStore().getDevice(false) == "VR" else UseLuafiedReportFlow
end