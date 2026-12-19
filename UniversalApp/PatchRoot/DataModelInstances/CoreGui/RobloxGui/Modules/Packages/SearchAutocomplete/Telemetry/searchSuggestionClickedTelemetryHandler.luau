local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local Parent = SearchAutocomplete.Parent
local GetClickedSuggestionModule = require(SearchAutocomplete.getClickedSuggestion)
local IsAutocompleteSelectionFreshModule = require(SearchAutocomplete.isAutocompleteSelectionFresh)
local SearchConfirmStateStoreModule = require(SearchAutocomplete.Generated.StateStores.SearchConfirmStateStore)
local SearchAutocompleteSduiFeaturesModule = require(SearchAutocomplete.Generated.SearchAutocompleteSduiFeatures)
local SearchAutocompleteTelemetryModule = require(SearchAutocomplete.Generated.SearchAutocompleteTelemetry)
local SuggestionEventStringsModule = require(SearchAutocomplete.suggestionEventStrings)
local ToLegacyAutocompleteSuggestionModule = require(SearchAutocomplete.toLegacyAutocompleteSuggestion)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local GetActionTelemetryFieldValueModule = require(Parent.SduiBuilder.getActionTelemetryFieldValue)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return function(p1, p2, p3)
	-- upvalues: GetActionTelemetryFieldValueModule (copy), SduiErrorType (copy), SearchConfirmStateStoreModule (copy), IsAutocompleteSelectionFreshModule (copy), GetClickedSuggestionModule (copy), SearchAutocompleteSduiFeaturesModule (copy), ToLegacyAutocompleteSuggestionModule (copy), SuggestionEventStringsModule (copy), SearchAutocompleteTelemetryModule (copy), GetLocalizationStoreFunction (copy)
	local Prefix = GetActionTelemetryFieldValueModule(p1, p2, "prefix")
	local SearchQuery = GetActionTelemetryFieldValueModule(p1, p2, "searchQuery")
	local Position = GetActionTelemetryFieldValueModule(p1, p2, "position")
	
	if type(p3.configKey) ~= "string" or type(Prefix) ~= "string" or type(SearchQuery) ~= "string" or type(Position) ~= "number" then
		p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			name = "SearchSuggestionClickedTelemetryHandler",
			message = "Expected string configKey, prefix and searchQuery and numeric position"
		}, p3.appPage)
		
		return
	end
	if Prefix == "" or string.sub(p3.configKey, 1, 19) ~= "SearchAutocomplete-" or SearchConfirmStateStoreModule.get().getFill(false) == nil then return end
	if not IsAutocompleteSelectionFreshModule(Prefix, Position, SearchQuery) then return end
	local ClickedSuggestionModule = GetClickedSuggestionModule(SearchAutocompleteSduiFeaturesModule.SearchAutocomplete.inputData({ prefix = Prefix }), ToLegacyAutocompleteSuggestionModule, Prefix, SearchQuery, Position)
	
	if ClickedSuggestionModule ~= nil then
		local NameAndType, NameAndType2 = SuggestionEventStringsModule.getNameAndType(ClickedSuggestionModule.entry)
		SearchAutocompleteTelemetryModule.sendSearchSuggestionClicked("GameSearch", {
			searchType = "Games",
			locale = GetLocalizationStoreFunction().getLocaleId(false),
			kwd = Prefix,
			suggestions = SuggestionEventStringsModule.convertSuggestionsToString(ClickedSuggestionModule.entries),
			suggestionPosition = Position,
			suggestionClicked = NameAndType,
			suggestionType = NameAndType2,
			maxResults = #ClickedSuggestionModule.entries
		})
		
		return
	end
end