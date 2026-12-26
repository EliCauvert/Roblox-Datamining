-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local CorePackages = game:GetService("CorePackages")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ScriptContext = game:GetService("ScriptContext")
local CoreScriptErrorCounterIgnoreReporterSampling = game:DefineFastFlag("CoreScriptErrorCounterIgnoreReporterSampling", false)
local CoreScriptErrorReporterStartTracking = game:DefineFastFlag("CoreScriptErrorReporterStartTracking", false)
local RobloxGui = game:GetService("CoreGui").RobloxGui
local RateLimiterModule = require(RobloxGui.Modules.ErrorReporting.RateLimiter)
local PiiFilterModule = require(RobloxGui.Modules.ErrorReporting.PiiFilter)
local LuaCoreScriptsErrorV2CounterConfigModule = require(RobloxGui.Modules.ErrorReporting.LuaCoreScriptsErrorV2CounterConfig)
local CreateCoreScriptErrorHandlerModule = require(RobloxGui.Modules.ErrorReporting.createCoreScriptErrorHandler)
local CreateCoreScriptReportProcessorModule = require(RobloxGui.Modules.ErrorReporting.createCoreScriptReportProcessor)
local CreateCoreScriptSentryReporterModule = require(RobloxGui.Modules.ErrorReporting.createCoreScriptSentryReporter)
local Default = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local SessionWithErrorReporter = require(CorePackages.Workspace.Packages.AppObservability).SessionWithErrorReporter
local LuaCoreScriptsSessionWithErrorConfigModule = require(RobloxGui.Modules.ErrorReporting.LuaCoreScriptsSessionWithErrorConfig)
game:DefineFastInt("CoreScriptBacktracePIIFilterEraseTimeoutSeconds", 300)
game:DefineFastFlag("CoreScriptBacktraceRepeatedErrorRateLimiting", true)
game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitCount", 5)
game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitPeriod", 60)
game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths", 10)
local CoreScriptSentryDsn = game:DefineFastString("CoreScriptSentryDsn", "")
local CoreScriptSentryRolloutPercentage = game:DefineFastInt("CoreScriptSentryRolloutPercentage", 0)

local function CanReportCoreScriptSentry(): boolean --[[ Line: 44 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CoreScriptSentryRolloutPercentage (copy)
	return math.random(1, 100) <= math.clamp(CoreScriptSentryRolloutPercentage, 0, 100)
end

local Enabled: boolean = CoreScriptSentryDsn ~= "" and (if CanReportCoreScriptSentry() then true else false)

if Enabled or CoreScriptErrorCounterIgnoreReporterSampling then
	local CoreScriptReportProcessorModule, CoreScriptReportProcessorModule2 = CreateCoreScriptReportProcessorModule()
	local NewPiiFilter = PiiFilterModule.new({
		eraseTimeout = game:GetFastInt("CoreScriptBacktracePIIFilterEraseTimeoutSeconds")
	})
	
	if CoreScriptErrorReporterStartTracking then
		NewPiiFilter:startTracking()
	end
	local NewRateLimiter = if game:GetFastFlag("CoreScriptBacktraceRepeatedErrorRateLimiting") then RateLimiterModule.new({
		period = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitPeriod"),
		threshold = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitCount"),
		processInterval = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths") / 10
	}) else nil
	
	if CoreScriptErrorReporterStartTracking and NewRateLimiter ~= nil then
		NewRateLimiter:startDecrementClock()
	end
	local NewSessionWithErrorReporter = SessionWithErrorReporter.new(LuaCoreScriptsSessionWithErrorConfigModule, 300, nil)
	local Reporters = {}
	
	if Enabled then
		local CoreScriptSentryReporterModule = CreateCoreScriptSentryReporterModule({
			dsn = CoreScriptSentryDsn,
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
	
	if #Reporters > 0 or CoreScriptErrorCounterIgnoreReporterSampling then
		ScriptContext.ErrorDetailed:Connect(function(...)
			-- upvalues: CoreScriptErrorHandlerModule (copy)
			local Success, Result = pcall(CoreScriptErrorHandlerModule, ...)
			
			if not Success then
				warn(("CoreScript error reporter failed to handle an error:\n%s"):format(Result))
			end
		end)
	end
	if Enabled then
		CoreScriptReportProcessorModule2.ServerVersion = RobloxReplicatedStorage:WaitForChild("GetServerVersion", math.huge):InvokeServer()
	end
end