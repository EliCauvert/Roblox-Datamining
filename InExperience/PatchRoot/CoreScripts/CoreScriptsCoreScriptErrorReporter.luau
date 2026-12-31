local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ScriptContext = game:GetService("ScriptContext")
local CoreScriptErrorReportingFlagsModule = require(CoreGui.RobloxGui.Modules.ErrorReporting.CoreScriptErrorReportingFlags)
local FFlagCoreScriptErrorCounterIgnoreReporterSampling = CoreScriptErrorReportingFlagsModule.FFlagCoreScriptErrorCounterIgnoreReporterSampling
local FFlagCoreScriptErrorReporterStartTracking = CoreScriptErrorReportingFlagsModule.FFlagCoreScriptErrorReporterStartTracking
local RobloxGui = CoreGui.RobloxGui
local RateLimiterModule = require(RobloxGui.Modules.ErrorReporting.RateLimiter)
local PiiFilterModule = require(RobloxGui.Modules.ErrorReporting.PiiFilter)
local LuaCoreScriptsErrorV2CounterConfigModule = require(RobloxGui.Modules.ErrorReporting.LuaCoreScriptsErrorV2CounterConfig)
local CreateCoreScriptErrorHandlerModule = require(RobloxGui.Modules.ErrorReporting.createCoreScriptErrorHandler)
local CreateCoreScriptReportProcessorModule = require(RobloxGui.Modules.ErrorReporting.createCoreScriptReportProcessor)
local CreateCoreScriptSentryReporterModule = require(RobloxGui.Modules.ErrorReporting.createCoreScriptSentryReporter)
local Default = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local SessionWithErrorReporter = require(CorePackages.Workspace.Packages.AppObservability).SessionWithErrorReporter
local LuaCoreScriptsSessionWithErrorConfigModule = require(RobloxGui.Modules.ErrorReporting.LuaCoreScriptsSessionWithErrorConfig)

if game:DefineFastFlag("CoreScriptErrorReporterSharedSetup", false) then
	local Callback, v1 = require(RobloxGui.Modules.ErrorReporting.createCoreScriptErrorReporter)({})
	
	if Callback ~= nil then
		ScriptContext.ErrorDetailed:Connect(Callback)
	end
	if v1 ~= nil then
		v1.ServerVersion = RobloxReplicatedStorage:WaitForChild("GetServerVersion", 1e999):InvokeServer()
	end
	return
else
	local FStringCoreScriptSentryDsn = CoreScriptErrorReportingFlagsModule.FStringCoreScriptSentryDsn
	local FIntCoreScriptSentryRolloutPercentage: number = CoreScriptErrorReportingFlagsModule.FIntCoreScriptSentryRolloutPercentage
	
	local function _(): boolean
		-- upvalues: FIntCoreScriptSentryRolloutPercentage (copy)
		return math.random(1, 100) <= math.clamp(FIntCoreScriptSentryRolloutPercentage, 0, 100)
	end
	
	local IsRandomValueBelow: boolean = FStringCoreScriptSentryDsn ~= "" and math.random(1, 100) <= math.clamp(FIntCoreScriptSentryRolloutPercentage, 0, 100)
	
	if IsRandomValueBelow or FFlagCoreScriptErrorCounterIgnoreReporterSampling then
		local CoreScriptReportProcessorModule, CoreScriptReportProcessorModule2 = CreateCoreScriptReportProcessorModule()
		local NewPiiFilter = PiiFilterModule.new({
			eraseTimeout = CoreScriptErrorReportingFlagsModule.FIntCoreScriptBacktracePIIFilterEraseTimeoutSeconds
		})
		
		if FFlagCoreScriptErrorReporterStartTracking then
			NewPiiFilter:startTracking()
		end
		local NewRateLimiter = if CoreScriptErrorReportingFlagsModule.FFlagCoreScriptBacktraceRepeatedErrorRateLimiting then RateLimiterModule.new({
			period = CoreScriptErrorReportingFlagsModule.FIntCoreScriptBacktraceRepeatedErrorRateLimitPeriod,
			threshold = CoreScriptErrorReportingFlagsModule.FIntCoreScriptBacktraceRepeatedErrorRateLimitCount,
			processInterval = CoreScriptErrorReportingFlagsModule.FIntCoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths / 10
		}) else nil
		
		if FFlagCoreScriptErrorReporterStartTracking and NewRateLimiter ~= nil then
			NewRateLimiter:startDecrementClock()
		end
		local NewSessionWithErrorReporter = SessionWithErrorReporter.new(LuaCoreScriptsSessionWithErrorConfigModule, 300, nil)
		local Reporters = {}
		
		if IsRandomValueBelow then
			local CoreScriptSentryReporterModule = CreateCoreScriptSentryReporterModule({
				dsn = FStringCoreScriptSentryDsn,
				processErrorReportMethod = CoreScriptReportProcessorModule
			})
			
			if CoreScriptSentryReporterModule ~= nil then
				table.insert(Reporters, CoreScriptSentryReporterModule)
			end
		end
		local CoreScriptErrorHandlerModule = CreateCoreScriptErrorHandlerModule({
			piiFilter = NewPiiFilter,
			rateLimiter = NewRateLimiter,
			reporters = Reporters,
			onErrorReported = function()
				-- upvalues: Default (copy), LuaCoreScriptsErrorV2CounterConfigModule (copy), Reporters (copy), NewSessionWithErrorReporter (copy)
				Default:logRobloxTelemetryCounter(LuaCoreScriptsErrorV2CounterConfigModule, 1)
				
				if #Reporters > 0 then
					NewSessionWithErrorReporter:reportEvent(1, nil, "ERROR")
				end
			end
		})
		
		if #Reporters > 0 or FFlagCoreScriptErrorCounterIgnoreReporterSampling then
			ScriptContext.ErrorDetailed:Connect(function(...)
				-- upvalues: CoreScriptErrorHandlerModule (copy)
				local Success, Result = pcall(CoreScriptErrorHandlerModule, ...)
				
				if not Success then
					warn(("CoreScript error reporter failed to handle an error:\n%s"):format(Result))
				end
			end)
		end
		if IsRandomValueBelow then
			CoreScriptReportProcessorModule2.ServerVersion = RobloxReplicatedStorage:WaitForChild("GetServerVersion", 1e999):InvokeServer()
		end
	end
end