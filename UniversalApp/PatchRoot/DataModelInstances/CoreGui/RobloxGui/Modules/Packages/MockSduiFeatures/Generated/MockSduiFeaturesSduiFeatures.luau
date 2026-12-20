local Parent = script:FindFirstAncestor("MockSduiFeatures").Parent
local MockSduiFeaturesRequestsModule = require(script.Parent.MockSduiFeaturesRequests)
local CreateSduiFeatureModule = require(Parent.SduiFeature.createSduiFeature)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local UrlEncodeFunction = require(Parent.HttpClient.buildRequest).urlEncode

return table.freeze({
	MockGameDetails = CreateSduiFeatureModule({
		display = "current",
		surfaceKey = "MockGameDetails",
		keyOf = function(p1): string
			-- upvalues: UrlEncodeFunction (copy)
			return `MockGameDetails-{UrlEncodeFunction(p1.gameId)}`
		end,
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		request = MockSduiFeaturesRequestsModule.definitions.GetMockGameDetails
	}),
	MockSuggestions = CreateSduiFeatureModule({
		display = "retainUntilSettled",
		surfaceKey = "MockSuggestions",
		keyOf = function(p1, p2): string
			-- upvalues: GetLocalizationStoreFunction (copy), UrlEncodeFunction (copy)
			return `MockSuggestions-{UrlEncodeFunction((GetLocalizationStoreFunction().getLocaleId(p2)))}-{UrlEncodeFunction(p1.prefix)}`
		end,
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		request = MockSduiFeaturesRequestsModule.definitions.GetMockSuggestions,
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "SearchAutocompleteList", "SearchAutocompleteSuggestion" },
			request = MockSduiFeaturesRequestsModule.definitions.GetSduiTemplates
		}
	})
})