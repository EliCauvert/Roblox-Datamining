local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local Parent = SearchAutocomplete.Parent
local GetActionTelemetryFieldValueModule = require(Parent.SduiBuilder.getActionTelemetryFieldValue)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType
local CreateLoggerModule = require(Parent.Host.createLogger)
local LatestSearchConfirmHostModule = require(SearchAutocomplete.latestSearchConfirmHost)
local IsAutocompleteSelectionFreshModule = require(SearchAutocomplete.isAutocompleteSelectionFresh)
local OpenSearchResultsWithQueryParametersModule = require(SearchAutocomplete.openSearchResultsWithQueryParameters)
local SearchAutocomplete1 = CreateLoggerModule("SearchAutocomplete")

local function _(p1, Message, PropName)
	-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = SduiActionTypeModule.OpenSearchResultsWithQuery,
		message = Message,
		propName = PropName
	}, p1.appPage)
end

return {
	handle = function(_, p1, p2, _, p3)
		-- upvalues: OpenSearchResultsWithQueryParametersModule (copy), SduiErrorType (copy), SduiActionTypeModule (copy), GetActionTelemetryFieldValueModule (copy), IsAutocompleteSelectionFreshModule (copy), LatestSearchConfirmHostModule (copy), SearchAutocomplete1 (copy)
		local ActionParams = p3.actionParams
		local ResolveSearchQueryResult = OpenSearchResultsWithQueryParametersModule.resolveSearchQuery(ActionParams)
		
		if ResolveSearchQueryResult == nil then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Invalid or missing searchQuery",
				propName = "searchQuery",
				name = SduiActionTypeModule.OpenSearchResultsWithQuery
			}, p2.appPage)
			
			return
		end
		local ResolveSearchTypeResult = OpenSearchResultsWithQueryParametersModule.resolveSearchType(ActionParams)
		
		if ResolveSearchTypeResult == nil then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Invalid, unknown, or unsupported searchType",
				propName = "searchType",
				name = SduiActionTypeModule.OpenSearchResultsWithQuery
			}, p2.appPage)
			
			return
		end
		local v1 = ""
		local v2 = 0
		
		if OpenSearchResultsWithQueryParametersModule.resolveIsAutocompleteSuggestion(ActionParams) then
			local Prefix = GetActionTelemetryFieldValueModule(p3, p1, "prefix")
			local Position = GetActionTelemetryFieldValueModule(p3, p1, "position")
			
			if type(Prefix) ~= "string" or type(Position) ~= "number" or not IsAutocompleteSelectionFreshModule(Prefix, Position, ResolveSearchQueryResult) then return end
			v1 = Prefix
			v2 = Position
		end
		local LatestSearchConfirmHostModuleResult: (any, any, any, any) -> () = LatestSearchConfirmHostModule()
		
		if LatestSearchConfirmHostModuleResult == nil then
			SearchAutocomplete1.warning("OpenSearchResultsWithQuery: no SearchConfirm hook is installed, so the search does not open", { searchType = ResolveSearchTypeResult })
			
			return
		else
			LatestSearchConfirmHostModuleResult(ResolveSearchQueryResult, ResolveSearchTypeResult, v1, v2)
		end
	end
}