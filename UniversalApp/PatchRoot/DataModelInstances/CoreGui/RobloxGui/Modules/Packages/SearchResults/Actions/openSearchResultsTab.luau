local Parent = script:FindFirstAncestor("SearchResults").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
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

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), config (copy), config1 (copy), RuntimeHostModule (copy)
		local SearchType = p1.searchType
		
		if type(SearchType) ~= "string" or SearchType == "" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "searchType",
				name = SduiActionTypeModule.OpenSearchResultsTab,
				message = `Invalid or missing searchType: {tostring(SearchType)}`
			}, p2.appPage)
			
			return
		end
		if config[SearchType] == nil then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "searchType",
				name = SduiActionTypeModule.OpenSearchResultsTab,
				message = `Unknown searchType: {SearchType}`
			}, p2.appPage)
			
			return
		end
		local SourceEvent = p1.sourceEvent
		
		if SourceEvent == nil or type(SourceEvent) == "string" and config1[SourceEvent] ~= nil then
			RuntimeHostModule.getRuntimeHost().showDialog({
				route = "PortPlaceholder",
				routeParameters = { surface = "SearchPage" }
			})
			
			return
		else
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "sourceEvent",
				name = SduiActionTypeModule.OpenSearchResultsTab,
				message = `Unknown sourceEvent: {tostring(SourceEvent)}`
			}, p2.appPage)
		end
	end
}