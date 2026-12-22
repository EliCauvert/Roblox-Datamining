local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), GetRuntimeHostFunction (copy)
		local SortId = p1.sortId
		
		if SortId == nil or SortId == "" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing sortId",
				name = SduiActionTypeModule.OpenChartsSortDetail
			}, p2.appPage)
			
			return
		else
			GetRuntimeHostFunction().navigation.navigate("GamesList", {
				sortId = SortId,
				sortKind = if p2.appPage == "SearchLandingPage" then "search-landing" else "charts",
				pageContext = p2.appPage
			})
		end
	end
}