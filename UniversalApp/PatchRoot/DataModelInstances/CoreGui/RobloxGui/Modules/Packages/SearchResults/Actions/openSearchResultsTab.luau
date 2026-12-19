local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType
local CreateLoggerModule = require(Parent.Host.createLogger)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SearchTabRoutesModule = require(SearchResults.searchTabRoutes)
local SearchResults1 = CreateLoggerModule("SearchResults")
local config = {
	Games = true,
	Groups = true,
	Players = true,
	Catalog = true,
	Library = true,
	Auto = true,
	TopResults = true
}
local config1 = {
	SeeAll = true,
	TabSwitch = true,
	AutoRouting = true,
	NavBack = true,
	ConfirmSearch = true,
	SearchDeepLink = true
}

local function _(p1, Message, PropName)
	-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = SduiActionTypeModule.OpenSearchResultsTab,
		message = Message,
		propName = PropName
	}, p1.appPage)
end

local _ = function(p1): boolean
	-- upvalues: SearchTabRoutesModule (copy)
	for _, value in SearchTabRoutesModule do
		if p1 == value then
			return true
		end
	end
	return false
end

return {
	handle = function(p2, _, p3, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), config (copy), config1 (copy), RuntimeHostModule (copy), SearchTabRoutesModule (copy), SearchResults1 (copy)
		local SearchType = p2.searchType
		
		if type(SearchType) ~= "string" or SearchType == "" then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "searchType",
				name = SduiActionTypeModule.OpenSearchResultsTab,
				message = `Invalid or missing searchType: {tostring(SearchType)}`
			}, p3.appPage)
			
			return
		end
		if config[SearchType] == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "searchType",
				name = SduiActionTypeModule.OpenSearchResultsTab,
				message = `Unknown searchType: {SearchType}`
			}, p3.appPage)
			
			return
		end
		local SourceEvent = p2.sourceEvent
		
		if SourceEvent ~= nil and (type(SourceEvent) ~= "string" or config1[SourceEvent] == nil) then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "sourceEvent",
				name = SduiActionTypeModule.OpenSearchResultsTab,
				message = `Unknown sourceEvent: {tostring(SourceEvent)}`
			}, p3.appPage)
			
			return
		end
		local RuntimeHost = RuntimeHostModule.getRuntimeHost()
		local SearchTabRoutesModuleEntry = SearchTabRoutesModule[SearchType]
		
		if SearchTabRoutesModuleEntry == nil then
			SearchResults1.warning("OpenSearchResultsTab: the search type has no tab", { searchType = SearchType })
			
			return
		end
		local CurrentRouteResult = RuntimeHost.navigation.currentRoute(false)
		local Flag = false
		
		for _, value in SearchTabRoutesModule do
			if CurrentRouteResult == value then
				Flag = true
				break
			end
		end
		if Flag then
			RuntimeHost.navigation.navigate(SearchTabRoutesModuleEntry)
			
			return
		else
			SearchResults1.warning("OpenSearchResultsTab: no results page is open", { searchType = SearchType })
		end
	end
}