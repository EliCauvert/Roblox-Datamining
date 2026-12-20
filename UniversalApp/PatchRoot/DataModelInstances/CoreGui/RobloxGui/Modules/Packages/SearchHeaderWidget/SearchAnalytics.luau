local SearchTelemetryModule = require(script.Parent.Generated.SearchTelemetry)
local GetRuntimeHostFunction = require(script:FindFirstAncestor("SearchHeaderWidget").Parent.Host.RuntimeHost).getRuntimeHost
local SendSearchFunction = SearchTelemetryModule.sendSearch
local SendSearchClearFunction = SearchTelemetryModule.sendSearchClear
local SendSearchTextTrimFunction = SearchTelemetryModule.sendSearchTextTrim

return table.freeze({
	logSearch = function(Act)
		-- upvalues: GetRuntimeHostFunction (copy), SendSearchFunction (copy)
		SendSearchFunction("searchLandingPage", {
			isAutoSearchType = true,
			act = Act,
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			currentPage = GetRuntimeHostFunction().navigation.currentRoute(false)
		})
	end,
	logSearchClear = function(Kwd, SearchType)
		-- upvalues: SendSearchClearFunction (copy)
		SendSearchClearFunction("GameSearch", {
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			kwd = Kwd,
			searchType = SearchType
		})
	end,
	logSearchTextTrim = function(Kwd, ResultingKwd, SearchType)
		-- upvalues: SendSearchTextTrimFunction (copy)
		SendSearchTextTrimFunction("GameSearch", {
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			kwd = Kwd,
			resultingKwd = ResultingKwd,
			searchType = SearchType
		})
	end
})