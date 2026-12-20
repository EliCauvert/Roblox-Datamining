local SearchHeaderWidgetExperimentsModule = require(script.Parent.Generated.SearchHeaderWidgetExperiments)
local SearchAnalyticsModule = require(script.Parent.SearchAnalytics)
local SearchQueryStateStoreModule = require(script.Parent.Generated.StateStores.SearchQueryStateStore)
local HostFlagsModule = require(script:FindFirstAncestor("SearchHeaderWidget").Parent.PlatformFlags.hostFlags)

local function normalize(Text: string): string
	return (string.gsub(string.gsub(string.gsub(string.gsub(string.lower(Text), "￼", ""), "%s+", " "), "^%s+", ""), "%s+$", ""))
end

return function(Callback1, Callback: (any) -> (), p1)
	-- upvalues: SearchQueryStateStoreModule (copy), HostFlagsModule (copy), normalize (copy), SearchAnalyticsModule (copy), SearchHeaderWidgetExperimentsModule (copy)
	local GetResult = SearchQueryStateStoreModule.get()
	local Flag = false
	Callback(function(p2)
		-- upvalues: Callback1 (copy), Flag (ref), GetResult (copy)
		if not Callback1(p2) then
			Flag = false
			GetResult.reset()
		end
	end)
	
	local function _(Prefix)
		-- upvalues: GetResult (copy), HostFlagsModule (upval)
		if Prefix ~= GetResult.getPrefix(false) and HostFlagsModule().FIntLuaAppAutocompleteSearchTextMaxLen >= #Prefix then
			GetResult.setPrefix(Prefix)
			
			return
		end
	end
	
	return {
		onTextChanged = function(p2, p3)
			-- upvalues: GetResult (copy), normalize (upval), HostFlagsModule (upval), SearchAnalyticsModule (upval), p1 (copy)
			local HasText = p3 ~= ""
			
			if HasText ~= GetResult.getHasText(false) then
				GetResult.setHasText(HasText)
			end
			local NormalizeResult = normalize(p3)
			
			if NormalizeResult ~= GetResult.getPrefix(false) and HostFlagsModule().FIntLuaAppAutocompleteSearchTextMaxLen >= #NormalizeResult then
				GetResult.setPrefix(NormalizeResult)
			end
			if GetResult.getFocusCount(false) > 0 and #p3 < #p2 then
				SearchAnalyticsModule.logSearchTextTrim(p2, p3, p1)
			end
		end,
		onFocused = function()
			-- upvalues: GetResult (copy), Flag (ref), HostFlagsModule (upval), SearchHeaderWidgetExperimentsModule (upval)
			GetResult.setFocusCount(GetResult.getFocusCount(false) + 1)
			
			if not Flag then
				Flag = true
				
				if HostFlagsModule().FFlagLuaAppSduiSearchAutocompleteIxpEnabled then
					SearchHeaderWidgetExperimentsModule.AutocompleteSdui.logExposure()
				end
			end
		end
	}
end