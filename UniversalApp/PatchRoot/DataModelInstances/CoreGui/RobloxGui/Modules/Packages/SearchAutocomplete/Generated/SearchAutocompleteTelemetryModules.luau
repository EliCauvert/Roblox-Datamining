return table.freeze({
	table.freeze({
		domain = "SearchAutocomplete",
		load = function()
			return require(script.Parent.SearchAutocompleteTelemetry)
		end,
		events = table.freeze({
			openSearchResultsWithQueryDeeplink = table.freeze({
				eventName = "openSearchResultsWithQueryDeeplink",
				trigger = "tap",
				fields = table.freeze({ kwd = "string", searchType = "string" })
			}),
			searchAutocomplete = table.freeze({
				eventName = "searchAutocomplete",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					algorithm = "string?",
					fromLocalCache = "boolean",
					kwd = "string",
					latency = "number",
					locale = "string",
					maxResults = "number",
					page = "string",
					prevKwd = "string",
					searchBox = "string",
					searchType = "string",
					suggestions = "string",
					timeoutDelayMs = "number"
				})
			}),
			searchSuggestionClicked = table.freeze({
				eventName = "searchSuggestionClicked",
				trigger = "tap",
				fields = table.freeze({
					kwd = "string",
					locale = "string",
					maxResults = "number",
					searchType = "string",
					suggestionClicked = "string",
					suggestionPosition = "number",
					suggestionType = "string",
					suggestions = "string"
				})
			})
		})
	})
})