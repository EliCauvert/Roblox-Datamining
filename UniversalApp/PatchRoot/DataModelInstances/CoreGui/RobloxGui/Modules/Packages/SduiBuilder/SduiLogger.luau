local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SduiLoggerAnalyticsModule = require(SduiBuilder.SduiLoggerAnalytics)
local HostScopeModule = require(Parent.Host.HostScope)
local SduiBuilder1 = require(Parent.Host.createLogger)("SduiBuilder")
local SduiBuilderSeenErrorKeys = HostScopeModule.declare("SduiBuilder.seenErrorKeys", function()
	local Tbl = {}
	
	return {
		markSeen = function(Key): boolean
			-- upvalues: Tbl (copy)
			if Tbl[Key] then
				return true
			else
				Tbl[Key] = true
				
				return false
			end
		end,
		clear = function()
			-- upvalues: Tbl (copy)
			table.clear(Tbl)
		end
	}
end)

local function _(p1)
	return if type(p1) == "string" or type(p1) == "number" or type(p1) == "boolean" then p1 else nil
end

local _ = function(p1, p2): string
	return `{p1}_{p2.name}_{p2.componentType}_{p2.parserName}_{p2.propName}`
end

return {
	clearSeenErrors = function()
		-- upvalues: SduiBuilderSeenErrorKeys (copy)
		SduiBuilderSeenErrorKeys.get().clear()
	end,
	reportError = function(ErrorType, p1, Page)
		-- upvalues: SduiBuilderSeenErrorKeys (copy), SduiLoggerAnalyticsModule (copy), SduiBuilder1 (copy), TypedTutilsModule (copy)
		if SduiBuilderSeenErrorKeys.get().markSeen(`{ErrorType}_{p1.name}_{p1.componentType}_{p1.parserName}_{p1.propName}`) then return end
		SduiLoggerAnalyticsModule.sendErrorCounter({
			errorType = ErrorType,
			name = if p1 then p1.name else nil,
			componentType = if p1 then p1.componentType else nil,
			propName = if p1 then p1.propName else nil,
			parserName = if p1 then p1.parserName else nil,
			page = Page
		})
		local LogErrorDetailsFunction: (any, any) -> () = SduiLoggerAnalyticsModule.logErrorDetails
		local config = {
			errorType = ErrorType,
			page = Page,
			fullName = if p1 then p1.fullName else nil,
			rctPath = if p1 then p1.rctPath else nil,
			templateId = if p1 then p1.templateId else nil,
			componentType = if p1 then p1.componentType else nil,
			parserName = if p1 then p1.parserName else nil,
			propName = if p1 then p1.propName else nil,
			name = if p1 then p1.name else nil,
			message = if p1 then p1.message else nil
		}
		local Value1 = nil
		
		if p1 then
			local Value = p1.value
			Value1 = if type(Value) == "string" or type(Value) == "number" or type(Value) == "boolean" then Value else nil
		else
			Value1 = nil
		end
		config.value = Value1
		LogErrorDetailsFunction(config, Page)
		SduiBuilder1.warning(`Discovery server-driven ui error \n{ErrorType} \n{TypedTutilsModule.toString(p1)}`)
	end,
	reportCounter = function(p1, p2, p3)
		-- upvalues: SduiLoggerAnalyticsModule (copy), SduiBuilder1 (copy), TypedTutilsModule (copy)
		SduiLoggerAnalyticsModule.sendCounter(`DiscoverySdui_Counter_{p1}`, if p2 then {
			name = if p2 then p2.name else nil,
			componentType = if p2 then p2.componentType else nil,
			propName = if p2 then p2.propName else nil,
			parserName = if p2 then p2.parserName else nil
		} else nil)
		
		if not p3 then
			SduiBuilder1.warning(`Discovery server-driven ui counter \n{p1} \n{TypedTutilsModule.toString(p2)}`)
		end
	end,
	reportSduiV2FeedStats = function(List, AppPage, SduiResponseRequestId, _, HasOneByTwo)
		-- upvalues: SduiLoggerAnalyticsModule (copy)
		if next(List) == nil then return end
		local config = {
			feedSource = "SduiV2FullPage",
			appPage = AppPage,
			hasOneByTwo = HasOneByTwo,
			sduiResponseRequestId = SduiResponseRequestId
		}
		
		for i, value in List do
			if value.itemCount ~= nil then
				config[`{i}_item_count`] = value.itemCount
			end
			config[`{i}_is_sdui`] = 1
			config[`{i}_position`] = value.position
		end
		SduiLoggerAnalyticsModule.logFeedStats(config, AppPage)
	end
}