return table.freeze({
	table.freeze({
		domain = "Search",
		load = function()
			return require(script.Parent.SearchTelemetry)
		end,
		events = table.freeze({
			search = table.freeze({
				eventName = "search",
				trigger = "timer",
				fields = table.freeze({
					act = "string",
					currentPage = "string?",
					isAutoSearchType = "boolean",
					kwd = "string?",
					locale = "string"
				})
			}),
			searchClear = table.freeze({
				eventName = "searchClear",
				trigger = "timer",
				fields = table.freeze({ kwd = "string", locale = "string", searchType = "string" })
			}),
			searchTextTrim = table.freeze({
				eventName = "searchTextTrim",
				trigger = "timer",
				fields = table.freeze({
					kwd = "string",
					locale = "string",
					resultingKwd = "string",
					searchType = "string"
				})
			})
		})
	})
})