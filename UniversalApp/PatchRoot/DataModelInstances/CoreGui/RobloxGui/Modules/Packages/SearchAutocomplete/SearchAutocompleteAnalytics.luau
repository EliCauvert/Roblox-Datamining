local Parent = script:FindFirstAncestor("SearchAutocomplete").Parent
local SearchAutocompleteTelemetryModule = require(script.Parent.Generated.SearchAutocompleteTelemetry)
local ConvertSuggestionsToStringFunction = require(script.Parent.suggestionEventStrings).convertSuggestionsToString
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)

return table.freeze({
	logSearchAutocomplete = function(Kwd, PrevKwd, p1, Latency, FromLocalCache, SearchType)
		-- upvalues: SearchAutocompleteTelemetryModule (copy), ConvertSuggestionsToStringFunction (copy), GetRuntimeHostFunction (copy), HostFlagsModule (copy)
		SearchAutocompleteTelemetryModule.sendSearchAutocomplete("GameSearch", {
			searchBox = "mobile",
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			suggestions = ConvertSuggestionsToStringFunction(p1.entries),
			kwd = Kwd,
			prevKwd = PrevKwd,
			page = GetRuntimeHostFunction().navigation.currentRoute(false) or "",
			latency = Latency,
			fromLocalCache = FromLocalCache,
			algorithm = p1.algorithmName,
			timeoutDelayMs = HostFlagsModule().FIntLuaAppSearchAutocompleteDebounceMs,
			maxResults = #p1.entries,
			searchType = SearchType
		})
	end
})