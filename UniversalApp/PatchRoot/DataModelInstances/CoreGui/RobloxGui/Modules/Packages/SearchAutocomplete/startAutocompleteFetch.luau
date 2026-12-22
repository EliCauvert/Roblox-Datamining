local Parent = script:FindFirstAncestor("SearchAutocomplete").Parent
local SearchAutocompleteAnalyticsModule = require(script.Parent.SearchAutocompleteAnalytics)
local SearchAutocomplete = require(script.Parent.Generated.SearchAutocompleteSduiFeatures).SearchAutocomplete
local ToLegacyAutocompleteSuggestionModule = require(script.Parent.toLegacyAutocompleteSuggestion)
local SearchQueryStateStoreModule = require(Parent.SearchHeaderWidget.Generated.StateStores.SearchQueryStateStore)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)

return function(p1, p2, p3)
	-- upvalues: SearchQueryStateStoreModule (copy), GetRuntimeHostFunction (copy), ToLegacyAutocompleteSuggestionModule (copy), SearchAutocomplete (copy), SearchAutocompleteAnalyticsModule (copy), HostFlagsModule (copy)
	local GetResult = SearchQueryStateStoreModule.get()
	local DelayResult: (() -> ())? = nil
	local Flag = false
	local NowResult = GetRuntimeHostFunction().clock.now()
	
	local function _()
		-- upvalues: DelayResult (ref)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
	end
	
	p1.onDispose(function()
		-- upvalues: Flag (ref), p3 (copy), DelayResult (ref)
		Flag = true
		
		if p3.handledPrefix ~= p3.lastEventPrefix then
			p3.handledPrefix = ""
		end
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
	end)
	
	local function reportSuggestion(Prefix, p4)
		-- upvalues: p3 (copy), ToLegacyAutocompleteSuggestionModule (upval), SearchAutocomplete (upval), GetRuntimeHostFunction (upval), NowResult (ref), SearchAutocompleteAnalyticsModule (upval), p2 (copy)
		if p3.lastEventPrefix == Prefix then return end
		local LegacyAutocompleteSuggestionModule = ToLegacyAutocompleteSuggestionModule(SearchAutocomplete.inputData({ prefix = Prefix }))
		
		if LegacyAutocompleteSuggestionModule ~= nil then
			SearchAutocompleteAnalyticsModule.logSearchAutocomplete(Prefix, p3.lastEventPrefix, LegacyAutocompleteSuggestionModule, (GetRuntimeHostFunction().clock.now() - NowResult) * 1000, p4, p2)
			p3.lastEventPrefix = Prefix
			
			return
		end
	end
	
	local function fetch(Prefix)
		-- upvalues: SearchAutocomplete (upval), Flag (ref), GetResult (copy), reportSuggestion (copy)
		SearchAutocomplete.fetch({ prefix = Prefix }):andThen(function(Result)
			-- upvalues: Flag (upval), GetResult (upval), Prefix (copy), reportSuggestion (upval)
			if not Flag and GetResult.getPrefix(false) == Prefix then
				reportSuggestion(Prefix, Result)
			end
		end):catch(function() end)
	end
	
	local _ = function(Prefix)
		-- upvalues: DelayResult (ref), GetRuntimeHostFunction (upval), HostFlagsModule (upval), GetResult (copy), fetch (copy)
		DelayResult = GetRuntimeHostFunction().clock.delay(HostFlagsModule().FIntLuaAppSearchAutocompleteDebounceMs / 1000, function()
			-- upvalues: DelayResult (upval), GetResult (upval), Prefix (copy), fetch (upval)
			DelayResult = nil
			
			if GetResult.getPrefix(false) == Prefix then
				fetch(Prefix)
			end
		end)
	end
	
	p1.effect(function(p4)
		-- upvalues: GetResult (copy), p3 (copy), SearchAutocomplete (upval), NowResult (ref), GetRuntimeHostFunction (upval), reportSuggestion (copy), DelayResult (ref), HostFlagsModule (upval), fetch (copy)
		local Prefix = GetResult.getPrefix(p4)
		local FocusCount: number = GetResult.getFocusCount(p4)
		
		if FocusCount ~= p3.handledFocusCount then
			p3.handledFocusCount = FocusCount
			
			if FocusCount > 0 then
				SearchAutocomplete.prewarm():catch(function() end)
			end
		end
		if Prefix == p3.handledPrefix then return end
		p3.handledPrefix = Prefix
		NowResult = GetRuntimeHostFunction().clock.now()
		
		if Prefix ~= "" and FocusCount > 0 and SearchAutocomplete.isFresh({ prefix = Prefix }) then
			reportSuggestion(Prefix, true)
		end
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		if Prefix ~= "" then
			DelayResult = GetRuntimeHostFunction().clock.delay(HostFlagsModule().FIntLuaAppSearchAutocompleteDebounceMs / 1000, function()
				-- upvalues: DelayResult (upval), GetResult (upval), Prefix (copy), fetch (upval)
				DelayResult = nil
				
				if GetResult.getPrefix(false) == Prefix then
					fetch(Prefix)
				end
			end)
		end
	end)
end