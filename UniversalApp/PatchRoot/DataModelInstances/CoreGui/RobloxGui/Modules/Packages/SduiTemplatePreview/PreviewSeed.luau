local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local SignalsModule = require(Parent.Signals)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local HandleSduiApiResponseModule = require(Parent.SduiBuilder.Response.handleSduiApiResponse)
local SduiProtobufResponseHelpersModule = require(Parent.SduiBuilder.Response.SduiProtobufResponseHelpers)
local BuildSduiContextModule = require(Parent.SduiPage.buildSduiContext)
local SduiUsageAnalyticsModule = require(Parent.SduiBuilder.Analytics.SduiUsageAnalytics)
local ErrorCollectorModule = require(script.Parent.ErrorCollector)
local PreviewKeysModule = require(script.Parent.PreviewKeys)

local function noop() end

local function stubActions(Callback)
	-- upvalues: GetSduiActionHandlerRegistryModule (copy), SduiActionTypeModule (copy)
	local SduiActionHandlerRegistryModule = GetSduiActionHandlerRegistryModule()
	local List = {}
	
	for _, ActionType in SduiActionHandlerRegistryModule.keys() do
		table.insert(List, {
			actionType = ActionType,
			config = SduiActionHandlerRegistryModule.peek(ActionType)
		})
	end
	local config = {
		skipDefaultActionReport = true,
		handler = function(p1)
			-- upvalues: Callback (copy)
			local ActionParams = if p1 == nil then nil else p1.actionParams
			local SelectedOption = if ActionParams == nil then nil else ActionParams.selectedOption
			
			if typeof(SelectedOption) == "string" and SelectedOption ~= "" then
				Callback(SelectedOption)
			end
		end
	}
	
	for _, value in SduiActionTypeModule do
		SduiActionHandlerRegistryModule.register(value, table.clone(config))
	end
	return function()
		-- upvalues: SduiActionHandlerRegistryModule (copy), List (copy)
		SduiActionHandlerRegistryModule.clear()
		
		for _, value in List do
			if value.config ~= nil then
				SduiActionHandlerRegistryModule.register(value.actionType, value.config)
			end
		end
	end
end

local function _(p1, p2, p3, p4)
	-- upvalues: ErrorCollectorModule (copy)
	local FromLoggerReportResult = ErrorCollectorModule.fromLoggerReport(p2, p3)
	p1.add(FromLoggerReportResult)
	print("[SduiTemplatePreview]", p2, FromLoggerReportResult.detail, p4)
end

local _ = function(p1)
	-- upvalues: noop (copy), ErrorCollectorModule (copy)
	return {
		reportCounter = noop,
		reportSduiV2FeedStats = noop,
		clearSeenErrors = noop,
		reportError = function(p2, p3, p4)
			-- upvalues: p1 (copy), ErrorCollectorModule (upval)
			local FromLoggerReportResult = ErrorCollectorModule.fromLoggerReport(p2, p3)
			p1.add(FromLoggerReportResult)
			print("[SduiTemplatePreview]", p2, FromLoggerReportResult.detail, p4)
		end
	}
end

local function createInstrumentation()
	return {
		startTimerFlow = function(_, _) end,
		stopTimerFlow = function(_, _, _, _) end,
		scheduleFlush = function(_, _) end,
		reportTimers = function(_, _) end
	}
end

return table.freeze({
	createDependencies = function(p1)
		-- upvalues: noop (copy), ErrorCollectorModule (copy), createInstrumentation (copy)
		return {
			logger = {
				reportCounter = noop,
				reportSduiV2FeedStats = noop,
				clearSeenErrors = noop,
				reportError = function(p2, p3, p4)
					-- upvalues: p1 (copy), ErrorCollectorModule (upval)
					local FromLoggerReportResult = ErrorCollectorModule.fromLoggerReport(p2, p3)
					p1.add(FromLoggerReportResult)
					print("[SduiTemplatePreview]", p2, FromLoggerReportResult.detail, p4)
				end
			},
			instrumentation = createInstrumentation()
		}
	end,
	install = function(p1, p2)
		-- upvalues: GetSduiLoggerFunction (copy), SduiUsageAnalyticsModule (copy), ErrorCollectorModule (copy), noop (copy), stubActions (copy)
		local SduiLogger = GetSduiLoggerFunction()
		local ReportError = SduiLogger.reportError
		local ReportCounter = SduiLogger.reportCounter
		local ReportSduiV2FeedStats = SduiLogger.reportSduiV2FeedStats
		local SendTypeUsageEvent = SduiUsageAnalyticsModule.sendTypeUsageEvent
		local SendParameterUsageEvent = SduiUsageAnalyticsModule.sendParameterUsageEvent
		
		function SduiLogger.reportError(p3, p4, p5)
			-- upvalues: p1 (copy), ErrorCollectorModule (upval)
			local FromLoggerReportResult = ErrorCollectorModule.fromLoggerReport(p3, p4)
			p1.add(FromLoggerReportResult)
			print("[SduiTemplatePreview]", p3, FromLoggerReportResult.detail, p5)
		end
		
		SduiLogger.reportCounter = noop
		SduiLogger.reportSduiV2FeedStats = noop
		SduiUsageAnalyticsModule.sendTypeUsageEvent = noop
		SduiUsageAnalyticsModule.sendParameterUsageEvent = noop
		local StubActionsResult = stubActions(p2)
		
		return function()
			-- upvalues: StubActionsResult (copy), SduiLogger (copy), ReportError (copy), ReportCounter (copy), ReportSduiV2FeedStats (copy), SduiUsageAnalyticsModule (upval), SendTypeUsageEvent (copy), SendParameterUsageEvent (copy)
			StubActionsResult()
			SduiLogger.reportError = ReportError
			SduiLogger.reportCounter = ReportCounter
			SduiLogger.reportSduiV2FeedStats = ReportSduiV2FeedStats
			SduiUsageAnalyticsModule.sendTypeUsageEvent = SendTypeUsageEvent
			SduiUsageAnalyticsModule.sendParameterUsageEvent = SendParameterUsageEvent
		end
	end,
	seed = function(p1)
		-- upvalues: PreviewKeysModule (copy), HandleSduiApiResponseModule (copy), SduiProtobufResponseHelpersModule (copy), SignalsModule (copy), ErrorCollectorModule (copy), BuildSduiContextModule (copy)
		local SeedConfigResult = PreviewKeysModule.seedConfig(p1.surface, p1.seedCount)
		local t = {}
		local Success, Result = pcall(function()
			-- upvalues: HandleSduiApiResponseModule (upval), p1 (copy), SeedConfigResult (copy), SduiProtobufResponseHelpersModule (upval), t (copy), SignalsModule (upval)
			return HandleSduiApiResponseModule(p1.payload, {
				enableTemplateCache = true,
				surfaceKey = p1.surface,
				configCacheKey = SeedConfigResult,
				parseHydrationDataFromResponse = SduiProtobufResponseHelpersModule.parseHydrationDataFromResponse,
				parseTemplateEntriesFromResponse = SduiProtobufResponseHelpersModule.parseTemplateEntriesFromResponse,
				parsePageEntriesFromResponse = SduiProtobufResponseHelpersModule.parsePageEntriesFromResponse,
				parseLocalizedLiteralsFromResponse = SduiProtobufResponseHelpersModule.parseLocalizedLiteralsFromResponse,
				getInputDataSignalsForRequest = function(Key)
					-- upvalues: t (upval), SignalsModule (upval)
					local Entry = t[Key]
					
					if Entry == nil then
						local Signal, Signal2 = SignalsModule.createSignal(nil)
						Entry = { get = Signal, set = Signal2 }
						t[Key] = Entry
					end
					return Entry
				end
			})
		end)
		
		if Success then
			local Entry = Result[PreviewKeysModule.rootConfig(SeedConfigResult, p1.identifier)]
			
			return if Entry == nil or Entry.config == nil then {
				inputs = nil,
				errors = {
					ErrorCollectorModule.storyError("NoRootConfig", `Client binding built no root component for '{p25.identifier}'`)
				}
			} else {
				inputs = {
					config = Entry.config,
					sduiContext = BuildSduiContextModule({
						appPage = p1.surface,
						routeName = p1.surface,
						configKey = SeedConfigResult,
						surfaceKey = p1.surface,
						localAnalyticsData = {}
					}, Entry.dataUpdatedTimestamp, Entry.dataVersion, nil, p1.dependencies),
					debugName = SeedConfigResult,
					localAnalyticsData = {}
				},
				errors = {}
			}
		else
			return {
				inputs = nil,
				errors = {
					ErrorCollectorModule.storyError("SeedFailed", (tostring(Result)))
				}
			}
		end
	end
})