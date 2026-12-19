local Parent = script:FindFirstAncestor("SearchAutocomplete").Parent
local SearchAutocompleteRequestsModule = require(script.Parent.SearchAutocompleteRequests)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local UrlEncodeFunction = require(Parent.HttpClient.buildRequest).urlEncode

return table.freeze({
	SearchAutocomplete = require(Parent.SduiFeature.createSduiFeature)({
		contentIdentifier = "suggestions",
		display = "retainUntilSettled",
		surfaceKey = "SearchAutocomplete",
		keyOf = function(p1, p2): string
			-- upvalues: GetLocalizationStoreFunction (copy), UrlEncodeFunction (copy)
			return `SearchAutocomplete-{UrlEncodeFunction((GetLocalizationStoreFunction().getLocaleId(p2)))}-{UrlEncodeFunction(p1.prefix)}`
		end,
		localAnalyticsData = { prefix = { field = "prefix" } },
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		request = SearchAutocompleteRequestsModule.definitions.SearchAutocomplete,
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "SearchAutocompleteList", "SearchAutocompleteSuggestion" },
			request = SearchAutocompleteRequestsModule.definitions.GetSduiTemplates
		},
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
})