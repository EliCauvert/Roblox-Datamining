-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.0ms ]]

local Parent = script:FindFirstAncestor("ErrorReporters").Parent
local Client = require(Parent.SentrySdk).Client
local RunService = game:GetService("RunService")
local CryoModule = require(Parent.Cryo)
local TModule = require(Parent.t)
local ErrorQueueModule = require(script.Parent.Parent.ErrorQueue)
local FIntOldestUAVersionToReportErrorsModule = require(script.Parent.Parent.FIntOldestUAVersionToReportErrors)
local FIntSentryErrorLevelQueueTimeLimitSecondsModule = require(script.Parent.Parent.FIntSentryErrorLevelQueueTimeLimitSeconds)
local FIntSentryDebugLevelQueueTimeLimitSecondsModule = require(script.Parent.Parent.FIntSentryDebugLevelQueueTimeLimitSeconds)
local ErrorReportModule = require(script.Parent.ErrorReport)
local SentryReporterUtilityModule = require(script.Parent.SentryReporterUtility)
local ConstantsModule = require(script.Parent.Constants)
local FFlagLuaAppSentryReportIxpLayersAsFeatureFlagsModule = require(script.Parent.Flags.FFlagLuaAppSentryReportIxpLayersAsFeatureFlags)
local BuildIxpFeatureFlagsContextModule = require(script.Parent.buildIxpFeatureFlagsContext)
local IAttributesFunction = ErrorReportModule.IAttributes
local IAnnotationsFunction = ErrorReportModule.IAnnotations
local IsDevelopmentModeModule = require(script.Parent.isDevelopmentMode)
local SentryReportBreadcrumbs = game:DefineFastFlag("SentryReportBreadcrumbs", false)

local function latestBreadcrumbs(Breadcrumbs) --[[ Line: 56 | Recovered 1 call inlined by the compiler ]]
	local CountBreadcrumbs = #Breadcrumbs
	
	if CountBreadcrumbs <= 100 then
		return Breadcrumbs
	end
	local List = {}
	
	for i = CountBreadcrumbs - 100 + 1, CountBreadcrumbs do
		table.insert(List, Breadcrumbs[i])
	end
	return List
end

local function truncateLog(Text: string)
	local Length = string.len(Text)
	
	if Length <= 20971520 then
		return Text, false
	else
		local Formatted = string.format("[LOG TRUNCATED - Original size: %.2f MB, kept latest %.2f MB]\n\n", Length / 1048576, 20)
		
		return Formatted .. string.sub(Text, Length - (20971520 - string.len(Formatted)) + 1), true
	end
end

local Module = {}
Module.__index = Module

local function createSentryClient(Dsn, Environment, Release, p1)
	-- upvalues: Client (copy)
	return Client:new({ dsn = Dsn, environment = Environment, release = Release }, p1)
end

local function buildErrorKey(p1, p2): string
	return string.format("%s | %s", p1 or "", p2 or "")
end

local StrictInterfaceResult = TModule.strictInterface({
	httpService = TModule.some(TModule.instanceOf("HttpService"), TModule.interface({
		JSONEncode = TModule.callback,
		JSONDecode = TModule.callback,
		RequestInternal = TModule.callback
	})),
	processErrorReportMethod = TModule.optional(TModule.callback),
	debugQueueOptions = TModule.optional(TModule.table),
	errorQueueOptions = TModule.optional(TModule.table),
	generateLogMethod = TModule.optional(TModule.callback),
	logIntervalInSeconds = TModule.optional(TModule.numberPositive),
	dsn = TModule.string,
	environment = TModule.optional(TModule.string),
	release = TModule.optional(TModule.string),
	errorQueuedCallback = TModule.optional(TModule.callback),
	errorFlushedCallback = TModule.optional(TModule.callback),
	sentryClientSuccessCallback = TModule.optional(TModule.callback),
	sentryClientFailureCallback = TModule.optional(TModule.callback),
	logAttachmentSuccessCallback = TModule.optional(TModule.callback),
	logAttachmentFailureCallback = TModule.optional(TModule.callback),
	disableDevelopmentLogging = TModule.optional(TModule.boolean),
	ixpService = TModule.optional(TModule.some(TModule.instanceOf("IXPService"), TModule.interface({
		GetRegisteredUserLayersToStatus = TModule.callback,
		GetUserLayerVariables = TModule.callback
	})))
})

function Module.new(ReportQueuedError)
	-- upvalues: StrictInterfaceResult (copy), IsDevelopmentModeModule (copy), FFlagLuaAppSentryReportIxpLayersAsFeatureFlagsModule (copy), Client (copy), Module (copy), CryoModule (copy), FIntSentryDebugLevelQueueTimeLimitSecondsModule (copy), ErrorQueueModule (copy), FIntSentryErrorLevelQueueTimeLimitSecondsModule (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(ReportQueuedError)
	
	if not StrictInterfaceResultResult then
		if not IsDevelopmentModeModule then
			return nil
		end
		error("invalid arguments for SentryReporter: " .. StrictInterfaceResultResult2)
	end
	local Data = {
		_isEnabled = true,
		_debugLevelQueue = nil,
		_errorLevelQueue = nil,
		_lastLogTime = 0,
		_httpService = ReportQueuedError.httpService,
		_ixpService = if FFlagLuaAppSentryReportIxpLayersAsFeatureFlagsModule then ReportQueuedError.ixpService else nil,
		_processErrorReportMethod = ReportQueuedError.processErrorReportMethod,
		_sharedAttributes = {},
		_sharedAnnotations = {},
		_generateLogMethod = ReportQueuedError.generateLogMethod,
		_logIntervalInSeconds = ReportQueuedError.logIntervalInSeconds or 5,
		_dsn = ReportQueuedError.dsn,
		_environment = ReportQueuedError.environment,
		_release = ReportQueuedError.release,
		_sentryClient = Client:new({
			dsn = ReportQueuedError.dsn,
			environment = ReportQueuedError.environment,
			release = ReportQueuedError.release
		}, ReportQueuedError.httpService),
		_errorQueuedCallback = ReportQueuedError.errorQueuedCallback or nil,
		_errorFlushedCallback = ReportQueuedError.errorFlushedCallback or nil,
		_sentryClientSuccessCallback = ReportQueuedError.sentryClientSuccessCallback or nil,
		_sentryClientFailureCallback = ReportQueuedError.sentryClientFailureCallback or nil,
		_logAttachmentSuccessCallback = ReportQueuedError.logAttachmentSuccessCallback or nil,
		_logAttachmentFailureCallback = ReportQueuedError.logAttachmentFailureCallback or nil,
		_shouldLogDevelopmentInfo = IsDevelopmentModeModule and ReportQueuedError.disableDevelopmentLogging ~= true
	}
	setmetatable(Data, Module)
	
	local function reportQueuedError(_, p1, p2)
		-- upvalues: Data (copy)
		if Data:sendErrorReport(p1.errorReport, p1.log) and Data._errorFlushedCallback ~= nil then
			Data._errorFlushedCallback(p2)
		end
	end
	
	local JoinResult = CryoModule.Dictionary.join({
		queueTimeLimit = FIntSentryDebugLevelQueueTimeLimitSecondsModule
	}, ReportQueuedError.debugQueueOptions or {})
	local NewErrorQueue = ErrorQueueModule.new(reportQueuedError, JoinResult)
	Data._debugLevelQueue = NewErrorQueue
	NewErrorQueue:startTimer()
	local NewErrorQueue1 = ErrorQueueModule.new(reportQueuedError, CryoModule.Dictionary.join({
		flushImmediately = true,
		queueTimeLimit = FIntSentryErrorLevelQueueTimeLimitSecondsModule
	}, ReportQueuedError.errorQueueOptions or {}))
	Data._errorLevelQueue = NewErrorQueue1
	NewErrorQueue1:startTimer()
	
	return Data
end

function Module:isTooOldToReportErrors(): boolean
	-- upvalues: RunService (copy), FIntOldestUAVersionToReportErrorsModule (copy)
	local Number: number? = tonumber(string.match(RunService:GetRobloxVersion(), ".(%d+)."))
	
	return Number and Number < FIntOldestUAVersionToReportErrorsModule or false
end

function Module:_sendLogAttachment(p1, Text: string)
	local Length = string.len(Text)
	local Length1 = string.len(Text)
	local Data = nil
	local Flag = nil
	
	if Length1 <= 20971520 then
		Data = Text
		Flag = false
	else
		local Formatted = string.format("[LOG TRUNCATED - Original size: %.2f MB, kept latest %.2f MB]\n\n", Length1 / 1048576, 20)
		Data = Formatted .. string.sub(Text, Length1 - (20971520 - string.len(Formatted)) + 1)
		Flag = true
	end
	if Flag and self._shouldLogDevelopmentInfo then
		print("[Sentry] " .. string.format("Log attachment truncated: original %.2f MB, sending latest %.2f MB", Length / 1048576, 20))
	end
	local List = {
		{
			filename = "app.log",
			content_type = "text/plain",
			data = Data
		}
	}
	
	if self._shouldLogDevelopmentInfo and not Flag then
		print("[Sentry] " .. string.format("Sending log attachment for event: %s (%.2f KB)", p1, Length / 1024))
	end
	self._sentryClient:send_event_with_attachments(p1, List, function(p2, p3, _)
		-- upvalues: self (copy), p1 (copy)
		if p2 then
			if self._shouldLogDevelopmentInfo then
				print("[Sentry] Successfully attached log to event:", p1)
			end
			if self._logAttachmentSuccessCallback ~= nil then
				self._logAttachmentSuccessCallback()
			end
		else
			if self._shouldLogDevelopmentInfo then
				warn("[Sentry] Failed to attach log:", if type(p3) == "table" then p3.error or "unknown error" else tostring(p3))
			end
			if self._logAttachmentFailureCallback ~= nil then
				self._logAttachmentFailureCallback(p3)
			end
		end
	end)
end

function Module:_handleSentryExceptionCallback(p1, p2, p3, p4)
	if p1 then
		if self._shouldLogDevelopmentInfo then
			print("[Sentry] Successfully reported error to Sentry:", p3)
		end
		if self._sentryClientSuccessCallback ~= nil then
			self._sentryClientSuccessCallback()
		end
		if p4 and p3 then
			self:_sendLogAttachment(p3, p4)
		end
	else
		if self._shouldLogDevelopmentInfo then
			warn("[Sentry] Failed to report error to Sentry:", if type(p2) == "table" then p2.error or "unknown error" else tostring(p2))
		end
		if self._sentryClientFailureCallback ~= nil then
			self._sentryClientFailureCallback(p2)
		end
	end
end

function Module:sendErrorReport(ErrorReport, Log): boolean
	-- upvalues: IsDevelopmentModeModule (copy), ConstantsModule (copy), SentryReporterUtilityModule (copy), FFlagLuaAppSentryReportIxpLayersAsFeatureFlagsModule (copy), BuildIxpFeatureFlagsContextModule (copy), SentryReportBreadcrumbs (copy), latestBreadcrumbs (copy)
	if not self._isEnabled then
		return false
	end
	if self:isTooOldToReportErrors() then
		return false
	end
	if IsDevelopmentModeModule then
		assert(ErrorReport:validate())
	end
	local Message = ErrorReport.message or "Unknown error message"
	local Level = ErrorReport.level or ConstantsModule.DEFAULT_ERROR_LEVEL
	local ParseErrorToContextResult = SentryReporterUtilityModule.parseErrorToContext(ErrorReport)
	local ParseThreadsToSentryResult = SentryReporterUtilityModule.parseThreadsToSentry(ErrorReport.threads)
	
	if FFlagLuaAppSentryReportIxpLayersAsFeatureFlagsModule then
		ParseErrorToContextResult.flags = BuildIxpFeatureFlagsContextModule(self._ixpService or game:GetService("IXPService"))
	end
	local Stacktrace = nil
	
	if ParseThreadsToSentryResult and ParseThreadsToSentryResult.values then
		for _, Value in ipairs(ParseThreadsToSentryResult.values) do
			if Value.main == true or Value.crashed == true then
				Stacktrace = Value.stacktrace
				break
			end
		end
	end
	local v1 = nil
	
	if SentryReportBreadcrumbs and ErrorReport.breadcrumbs and #ErrorReport.breadcrumbs > 0 then
		local Breadcrumbs = ErrorReport.breadcrumbs
		v1 = latestBreadcrumbs(Breadcrumbs)
	end
	if self._shouldLogDevelopmentInfo then
		print("[Sentry] Report Context:", ParseErrorToContextResult)
		print("[Sentry] Threads:", ParseThreadsToSentryResult)
		print("[Sentry] Main Stacktrace:", Stacktrace)
		print("[Sentry] Level:", Level)
		print("[Sentry] Breadcrumbs:", v1)
	end
	self._sentryClient:capture_exception({
		type = "LuaError",
		message = Message,
		stacktrace = Stacktrace
	}, Level, ParseErrorToContextResult, ParseThreadsToSentryResult, function(p1, p2, p3)
		-- upvalues: self (copy), Log (copy)
		self:_handleSentryExceptionCallback(p1, p2, p3, Log)
	end, v1, ErrorReport.timestamp, ErrorReport.tags)
	
	return true
end

function Module:_sendLogToReport(_, p1)
	if type(p1) == "string" and #p1 ~= 0 then
		pcall(function() end)
	end
end

function Module:_generateLog()
	if self._generateLogMethod ~= nil and self._logIntervalInSeconds < tick() - self._lastLogTime then
		self._lastLogTime = tick()
		local Success, Result = pcall(function()
			-- upvalues: self (copy)
			return self._generateLogMethod()
		end)
		
		if Success and type(Result) == "string" and #Result > 0 then
			return Result
		end
	end
	return nil
end

function Module:_generateErrorReport(p1, p2, StackDetails, p3, Level)
	-- upvalues: CryoModule (copy), ErrorReportModule (copy)
	local FromDetailsResult = nil
	if type(StackDetails) == "table" then
		local StackDetails1 = if Level == nil then StackDetails else CryoModule.Dictionary.join(StackDetails, { level = Level })
		FromDetailsResult = ErrorReportModule.fromDetails(StackDetails1)
	else
		FromDetailsResult = ErrorReportModule.fromMessageAndStack(p1, p2, Level)
		
		if type(StackDetails) == "string" then
			FromDetailsResult:addAnnotations({ stackDetails = StackDetails })
		end
	end
	FromDetailsResult.timestamp = os.time()
	
	if p3 ~= nil then
		FromDetailsResult:addCustomMetadata(p3)
	end
	FromDetailsResult:addAttributes(self._sharedAttributes)
	
	if self._sharedAnnotations and next(self._sharedAnnotations) ~= nil then
		FromDetailsResult:addAnnotations(self._sharedAnnotations)
	end
	if self._processErrorReportMethod ~= nil then
		FromDetailsResult = self._processErrorReportMethod(FromDetailsResult)
	end
	return FromDetailsResult, (self:_generateLog())
end

function Module:reportErrorImmediately(p1, p2, StackDetails, p3, Level)
	if self._isEnabled then
		local ErrorReport, ErrorReport2 = self:_generateErrorReport(p1, p2, StackDetails, p3, Level)
		self:sendErrorReport(ErrorReport, ErrorReport2)
	end
end

function Module._getQueueForLevel(p1, p2)
	-- upvalues: ConstantsModule (copy)
	return if p1._errorLevelQueue == nil or (p2 or ConstantsModule.DEFAULT_ERROR_LEVEL) ~= "error" then p1._debugLevelQueue else p1._errorLevelQueue
end

function Module:reportErrorDeferred(p1, p2, StackDetails, p3, Level)
	if not self._isEnabled then return end
	local Formatted = string.format("%s | %s", p1 or "", p2 or "")
	local QueueForLevel = self:_getQueueForLevel(Level)
	local Config = { errorReport = nil, log = nil }
	
	if not QueueForLevel:hasError(Formatted) then
		local ErrorReport, ErrorReport2 = self:_generateErrorReport(p1, p2, StackDetails, p3, Level)
		Config = { errorReport = ErrorReport, log = ErrorReport2 }
	end
	if self._errorQueuedCallback ~= nil then
		self._errorQueuedCallback()
	end
	QueueForLevel:addError(Formatted, Config)
end

function Module:reportAllErrors()
	if self._debugLevelQueue ~= nil then
		self._debugLevelQueue:reportAllErrors()
	end
	if self._errorLevelQueue ~= nil then
		self._errorLevelQueue:reportAllErrors()
	end
end

function Module:stop()
	self._isEnabled = false
	
	if self._debugLevelQueue ~= nil then
		self:reportAllErrors()
		self._debugLevelQueue:stopTimer()
	end
	if self._errorLevelQueue ~= nil then
		self._errorLevelQueue:stopTimer()
	end
end

function Module:updateSharedAttributes(p1)
	-- upvalues: CryoModule (copy), IAttributesFunction (copy), IsDevelopmentModeModule (copy)
	local JoinResult = CryoModule.Dictionary.join(self._sharedAttributes, p1)
	local IAttributesResult, IAttributesResult2 = IAttributesFunction(JoinResult)
	
	if not IAttributesResult then
		if not IsDevelopmentModeModule then return end
		assert(IAttributesResult, IAttributesResult2)
	end
	self._sharedAttributes = JoinResult
end

function Module:setTag(p1, p2)
	self._sentryClient:set_tag(p1, p2)
end

function Module:setUser(p1)
	self._sentryClient:set_user(p1)
end

function Module:updateSharedAnnotations(p1)
	-- upvalues: CryoModule (copy), IAnnotationsFunction (copy), IsDevelopmentModeModule (copy)
	local JoinResult = CryoModule.Dictionary.join(self._sharedAnnotations, p1)
	local IAnnotationsResult, IAnnotationsResult2 = IAnnotationsFunction(JoinResult)
	
	if not IAnnotationsResult then
		if not IsDevelopmentModeModule then return end
		assert(IAnnotationsResult, IAnnotationsResult2)
	end
	self._sharedAnnotations = JoinResult
end

return Module