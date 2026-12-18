local CorePackages = game:GetService("CorePackages")
local Default = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local SessionWithErrorReporter = require(CorePackages.Workspace.Packages.AppObservability).SessionWithErrorReporter
local LuaCoreScriptsErrorV2CounterConfigModule = require(script.Parent.LuaCoreScriptsErrorV2CounterConfig)
local LuaCoreScriptsSessionWithErrorConfigModule = require(script.Parent.LuaCoreScriptsSessionWithErrorConfig)
local PiiFilterModule = require(script.Parent.PiiFilter)
local RateLimiterModule = require(script.Parent.RateLimiter)
local CreateCoreScriptErrorHandlerModule = require(script.Parent.createCoreScriptErrorHandler)
local CreateCoreScriptReportProcessorModule = require(script.Parent.createCoreScriptReportProcessor)
local CreateCoreScriptSentryReporterModule = require(script.Parent.createCoreScriptSentryReporter)
local CoreScriptErrorReportingFlagsModule = require(script.Parent.CoreScriptErrorReportingFlags)

return function(p1)
	-- upvalues: CoreScriptErrorReportingFlagsModule (copy), CreateCoreScriptReportProcessorModule (copy), PiiFilterModule (copy), RateLimiterModule (copy), SessionWithErrorReporter (copy), LuaCoreScriptsSessionWithErrorConfigModule (copy), CreateCoreScriptSentryReporterModule (copy), CreateCoreScriptErrorHandlerModule (copy), Default (copy), LuaCoreScriptsErrorV2CounterConfigModule (copy)
	local FFlagCoreScriptErrorCounterIgnoreReporterSampling = CoreScriptErrorReportingFlagsModule.FFlagCoreScriptErrorCounterIgnoreReporterSampling
	local FFlagCoreScriptErrorReporterStartTracking = CoreScriptErrorReportingFlagsModule.FFlagCoreScriptErrorReporterStartTracking
	local FStringCoreScriptSentryDsn = CoreScriptErrorReportingFlagsModule.FStringCoreScriptSentryDsn
	local IsRandomValueBelow: boolean = FStringCoreScriptSentryDsn ~= "" and math.random(1, 100) <= math.clamp(CoreScriptErrorReportingFlagsModule.FIntCoreScriptSentryRolloutPercentage, 0, 100)
	
	if not IsRandomValueBelow and not FFlagCoreScriptErrorCounterIgnoreReporterSampling then
		return nil, nil
	end
	local CoreScriptReportProcessorModule, CoreScriptReportProcessorModule2 = CreateCoreScriptReportProcessorModule()
	
	if p1.placeId ~= nil then
		CoreScriptReportProcessorModule2.PlaceId = p1.placeId
	end
	local NewPiiFilter = PiiFilterModule.new({
		eraseTimeout = CoreScriptErrorReportingFlagsModule.FIntCoreScriptBacktracePIIFilterEraseTimeoutSeconds
	})
	
	if p1.userId == nil then
		if FFlagCoreScriptErrorReporterStartTracking then
			NewPiiFilter:startTracking()
		end
	elseif p1.userId > 0 then
		NewPiiFilter:addUserId(p1.userId)
	end
	local NewRateLimiter = if CoreScriptErrorReportingFlagsModule.FFlagCoreScriptBacktraceRepeatedErrorRateLimiting then RateLimiterModule.new({
		period = CoreScriptErrorReportingFlagsModule.FIntCoreScriptBacktraceRepeatedErrorRateLimitPeriod,
		threshold = CoreScriptErrorReportingFlagsModule.FIntCoreScriptBacktraceRepeatedErrorRateLimitCount,
		processInterval = CoreScriptErrorReportingFlagsModule.FIntCoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths / 10
	}) else nil
	
	if FFlagCoreScriptErrorReporterStartTracking and NewRateLimiter ~= nil then
		NewRateLimiter:startDecrementClock()
	end
	local NewSessionWithErrorReporter = SessionWithErrorReporter.new(LuaCoreScriptsSessionWithErrorConfigModule, 300)
	local Reporters = {}
	
	if IsRandomValueBelow then
		local CoreScriptSentryReporterModule = CreateCoreScriptSentryReporterModule({
			dsn = FStringCoreScriptSentryDsn,
			processErrorReportMethod = CoreScriptReportProcessorModule
		})
		
		if CoreScriptSentryReporterModule ~= nil then
			if p1.dataModel ~= nil then
				CoreScriptSentryReporterModule:setTag("data_model", p1.dataModel)
			end
			table.insert(Reporters, CoreScriptSentryReporterModule)
		end
	end
	local function _()
		-- upvalues: p1 (copy)
		return if p1.dataModel == nil then nil else { data_model = p1.dataModel }
	end
	
	local CoreScriptErrorHandlerModule = CreateCoreScriptErrorHandlerModule({
		piiFilter = NewPiiFilter,
		rateLimiter = NewRateLimiter,
		reporters = Reporters,
		onErrorReported = function()
			-- upvalues: Default (upval), LuaCoreScriptsErrorV2CounterConfigModule (upval), p1 (copy), Reporters (copy), NewSessionWithErrorReporter (copy)
			Default:logRobloxTelemetryCounter(LuaCoreScriptsErrorV2CounterConfigModule, 1, if p1.dataModel == nil then nil else { data_model = p1.dataModel })
			
			if #Reporters > 0 then
				NewSessionWithErrorReporter:reportEvent(1, if p1.dataModel == nil then nil else { data_model = p1.dataModel }, "ERROR")
			end
		end,
		isReportableScript = p1.isReportableScript
	})
	local CoreScriptReportProcessorModule1 = if IsRandomValueBelow then CoreScriptReportProcessorModule2 else nil
	
	if #Reporters == 0 and not FFlagCoreScriptErrorCounterIgnoreReporterSampling then
		return nil, CoreScriptReportProcessorModule1
	else
		return function(p2, p3, p4, p5)
			-- upvalues: CoreScriptErrorHandlerModule (copy)
			local Success, Result = pcall(CoreScriptErrorHandlerModule, p2, p3, p4, p5)
			
			if not Success then
				warn(("CoreScript error reporter failed to handle an error:\n%s"):format((tostring(Result))))
			end
		end, CoreScriptReportProcessorModule1
	end
end