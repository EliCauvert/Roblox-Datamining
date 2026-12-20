local Parent = script:FindFirstAncestor("SearchResults").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local SearchTelemetryModule = require(Parent.SearchHeaderWidget.Generated.SearchTelemetry)

return function(p1, p2, Kwd, p3, p4)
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
	
	if GetResult ~= p1 then
		OmniSearch.metadata.searchType.set(p1)
		OmniSearch.metadata.searchTabUuid.set(p2)
		OmniSearch.metadata.searchSourceEvent.set(if GetResult == "Auto" then "AutoRouting" else "TabSwitch")
		SearchTelemetryModule.sendSearch(p1, {
			act = "search",
			kwd = Kwd,
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			isAutoSearchType = GetResult == "Auto",
			currentPage = if GetResult == "Auto" then p4 else RuntimeHostModule.getRuntimeHost().navigation.currentRoute(false)
		})
		
		return
	end
end