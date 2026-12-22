local Parent = script:FindFirstAncestor("SearchResults").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local SearchTelemetryModule = require(Parent.SearchHeaderWidget.Generated.SearchTelemetry)

local function _()
	-- upvalues: RuntimeHostModule (copy)
	local AnalyticsRouteNamesResult = RuntimeHostModule.getRuntimeHost().navigation.analyticsRouteNames(false)
	
	return AnalyticsRouteNamesResult[#AnalyticsRouteNamesResult]
end

return function(p1, p2, Kwd, p3, CurrentPage)
	-- upvalues: SessionsModule (copy), SearchTelemetryModule (copy), RuntimeHostModule (copy)
	local OmniSearch = SessionsModule.OmniSearch
	
	if not OmniSearch.exists() then return end
	if OmniSearch.metadata.omniSearchUuid.get() ~= p3 then
		OmniSearch.set()
		OmniSearch.metadata.omniSearchUuid.set(p3)
		OmniSearch.metadata.searchKeyword.set(Kwd)
		OmniSearch.metadata.searchType.set(p1)
		OmniSearch.metadata.searchTabUuid.set(p2)
		OmniSearch.metadata.searchSourceEvent.set("NavBack")
		
		return
	end
	local GetResult = OmniSearch.metadata.searchType.get()
	
	if GetResult == p1 then return end
	OmniSearch.metadata.searchType.set(p1)
	OmniSearch.metadata.searchTabUuid.set(p2)
	OmniSearch.metadata.searchSourceEvent.set(if GetResult == "Auto" then "AutoRouting" else "TabSwitch")
	local SendSearchFunction: (any, any) -> () = SearchTelemetryModule.sendSearch
	local config = {
		act = "search",
		kwd = Kwd,
		locale = game:GetService("LocalizationService").RobloxLocaleId,
		isAutoSearchType = GetResult == "Auto"
	}
	local CurrentPage1 = nil
	
	if GetResult == "Auto" then
		CurrentPage1 = CurrentPage
	else
		local AnalyticsRouteNamesResult = RuntimeHostModule.getRuntimeHost().navigation.analyticsRouteNames(false)
		CurrentPage1 = AnalyticsRouteNamesResult[#AnalyticsRouteNamesResult]
	end
	config.currentPage = CurrentPage1
	SendSearchFunction(p1, config)
end