local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Set = LuauPolyfillModule.Set
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local DefaultReporterModule = {}
local ChalkLuaModule = require(Parent1.ChalkLua)
local GetConsoleOutputFunction = require(Parent1.JestConsole).getConsoleOutput
local _ = require(Parent1.JestTestResult)
local _ = require(Parent1.JestTypes)
local JestMessageUtilModule = require(Parent1.JestMessageUtil)
local FormatStackTraceFunction = JestMessageUtilModule.formatStackTrace
local IndentAllLinesFunction = JestMessageUtilModule.indentAllLines
local SeparateMessageFromStackFunction = JestMessageUtilModule.separateMessageFromStack
local JestUtilModule = require(Parent1.JestUtil)
local ClearLineFunction = JestUtilModule.clearLine
local Default = require(Parent.BaseReporter).default
local Default1 = require(Parent.Status).default
local DefaultFunction = require(Parent.getResultHeader).default
local DefaultFunction1 = require(Parent.getSnapshotStatus).default
local _ = require(Parent.types)
local Writeable = require(Parent1.RobloxShared).Writeable
local v1 = ChalkLuaModule.bold("● ")
local self = setmetatable({}, { __index = Default })
self.__index = self
self.filename = "DefaultReporter"

function self.new(_globalConfig, GlobalConfig)
	-- upvalues: Default (copy), self (copy), JestUtilModule (copy), Boolean (copy), Writeable (copy), Default1 (copy), Set (copy)
	local self1 = setmetatable(Default.new(GlobalConfig), self)
	self1._isInteractive = JestUtilModule.isInteractive
	
	if GlobalConfig ~= nil and GlobalConfig.env.IS_INTERACTIVE ~= nil then
		self1._isInteractive = Boolean.toJSBoolean(GlobalConfig.env.IS_INTERACTIVE)
	end
	local function _()
		-- upvalues: Writeable (upval)
		local NewWriteable = Writeable.new()
		
		return function(_, p1)
			-- upvalues: NewWriteable (copy)
			NewWriteable:write(p1)
		end
	end
	
	if GlobalConfig and GlobalConfig.stdout then
		local Write: (any, any) -> () = GlobalConfig.stdout.write
	else
		local NewWriteable = Writeable.new()
		
		local function Write(_, p1)
			-- upvalues: NewWriteable (copy)
			NewWriteable:write(p1)
		end
	end
	if GlobalConfig and GlobalConfig.stderr then
		local Write1: (any, any) -> () = GlobalConfig.stderr.write
	else
		local NewWriteable1 = Writeable.new()
		
		local function Write1(_, p1)
			-- upvalues: NewWriteable1 (copy)
			NewWriteable1:write(p1)
		end
	end
	self1._globalConfig = _globalConfig
	self1._clear = ""
	
	function self1:_out(Clear)
		-- upvalues: Write (copy), self1 (copy)
		Write(self1._process.stdout, Clear)
	end
	
	function self1:_err(Clear)
		-- upvalues: Write1 (copy), self1 (copy)
		Write1(self1._process.stderr, Clear)
	end
	
	self1._status = Default1.new()
	self1._bufferedOutput = Set.new()
	self1:__wrapStdio(self1._process.stdout)
	self1:__wrapStdio(self1._process.stderr)
	self1._status:onChange(function()
		-- upvalues: self1 (copy)
		self1:__clearStatus()
		self1:__printStatus()
	end)
	
	return self1
end

function self:__wrapStdio(Stderr)
	-- upvalues: Array (copy), Boolean (copy), SetTimeoutFunction (copy)
	local WriteFunction = Stderr.write
	local List = {}
	local v2 = nil
	
	local function flushBufferedOutput()
		-- upvalues: Array (upval), List (ref), self (copy), Boolean (upval), WriteFunction (copy), Stderr (copy), flushBufferedOutput (copy)
		local JoinResult = Array.join(List, "")
		List = {}
		self:__clearStatus()
		
		if Boolean.toJSBoolean(JoinResult) then
			WriteFunction(Stderr, JoinResult)
		end
		self:__printStatus()
		self._bufferedOutput:delete(flushBufferedOutput)
	end
	
	self._bufferedOutput:add(flushBufferedOutput)
	
	local function debouncedFlush()
		-- upvalues: Stderr (copy), self (copy), flushBufferedOutput (copy), Boolean (upval), v2 (ref), SetTimeoutFunction (upval)
		if Stderr == self._process.stderr then
			flushBufferedOutput()
			
			return
		end
		if not Boolean.toJSBoolean(v2) then
			v2 = SetTimeoutFunction(function()
				-- upvalues: flushBufferedOutput (upval), v2 (upval)
				flushBufferedOutput()
				v2 = nil
			end, 100)
		end
	end
	
	function Stderr:write(p1): boolean
		-- upvalues: List (ref), debouncedFlush (copy)
		table.insert(List, p1)
		debouncedFlush()
		
		return true
	end
end

function self:forceFlushBufferedOutput()
	-- upvalues: Set (copy)
	Set.forEach(self._bufferedOutput, function(Callback: () -> ())
		Callback()
	end)
end

function self:__clearStatus()
	if self._isInteractive then
		if self._globalConfig.useStderr then
			self:_err(self._clear)
			
			return
		end
		self:_out(self._clear)
	end
end

function self:__printStatus()
	local GetResult = self._status:get()
	local Content = GetResult.content
	self._clear = GetResult.clear
	
	if self._isInteractive then
		if self._globalConfig.useStderr then
			self:_err(Content)
			
			return
		end
		self:_out(Content)
	end
end

function self:onRunStart(p1, p2)
	self._status:runStarted(p1, p2)
end

function self:onTestStart(p1)
	self._status:testStarted(p1.path, p1.context.config)
end

function self:onTestCaseResult(p1, p2)
	self._status:addTestCaseResult(p1, p2)
end

function self:onRunComplete()
	-- upvalues: ClearLineFunction (copy)
	self:forceFlushBufferedOutput()
	self._status:runFinished()
	self._process.stdout.write = self._out
	self._process.stderr.write = self._err
	ClearLineFunction(self._process.stderr)
end

function self:onTestResult(p1, p2, p3)
	self:testFinished(p1.context.config, p2, p3)
	
	if not p2.skipped then
		self:printTestFileHeader(p2.testFilePath, p1.context.config, p2)
		self:printTestFileFailureMessage(p2.testFilePath, p1.context.config, p2)
	end
	self:forceFlushBufferedOutput()
end

function self:testFinished(p1, p2, p3)
	self._status:testFinished(p1, p2, p3)
end

function self:printTestFileHeader(TestFilePath, p1, p2)
	-- upvalues: Array (copy), ChalkLuaModule (copy), SeparateMessageFromStackFunction (copy), Boolean (copy), FormatStackTraceFunction (copy), IndentAllLinesFunction (copy), DefaultFunction (copy), v1 (copy), GetConsoleOutputFunction (copy)
	Array.forEach(p2.testResults, function(p3)
		-- upvalues: self (copy), ChalkLuaModule (upval), Array (upval), SeparateMessageFromStackFunction (upval), Boolean (upval), FormatStackTraceFunction (upval), p1 (copy), TestFilePath (copy), IndentAllLinesFunction (upval)
		local RetryReasons = p3.retryReasons
		
		if RetryReasons and #RetryReasons > 0 then
			self:log(("%s %s"):format(ChalkLuaModule.reset(ChalkLuaModule.inverse(ChalkLuaModule.bold(ChalkLuaModule.yellow(" LOGGING RETRY ERRORS ")))), ChalkLuaModule.bold(p3.fullName)))
			Array.forEach(RetryReasons, function(p4, p5)
				-- upvalues: SeparateMessageFromStackFunction (upval), Boolean (upval), self (upval), ChalkLuaModule (upval), FormatStackTraceFunction (upval), p1 (upval), TestFilePath (upval), IndentAllLinesFunction (upval)
				local SeparateMessageFromStackResult = SeparateMessageFromStackFunction(p4)
				local Stack = SeparateMessageFromStackResult.stack
				local DimResult = if Boolean.toJSBoolean(self._globalConfig.noStackTrace) then "" else ChalkLuaModule.dim(FormatStackTraceFunction(Stack, p1, self._globalConfig, TestFilePath))
				local IndentAllLinesResult = IndentAllLinesFunction(SeparateMessageFromStackResult.message)
				self:log(("%s\n"):format(ChalkLuaModule.reset(ChalkLuaModule.inverse(ChalkLuaModule.bold(ChalkLuaModule.blueBright((" RETRY %s "):format((tostring(p5)))))))))
				self:log(("%s\n%s\n"):format(tostring(IndentAllLinesResult), (tostring(DimResult))))
			end)
		end
	end)
	self:log(DefaultFunction(p2, self._globalConfig, p1))
	
	if p2.console ~= nil then
		self:log("  " .. v1 .. "Console\n\n" .. GetConsoleOutputFunction(p2.console, p1, self._globalConfig))
	end
end

function self:printTestFileFailureMessage(_, _, p1)
	-- upvalues: Boolean (copy), DefaultFunction1 (copy), Array (copy)
	if Boolean.toJSBoolean(p1.failureMessage) then
		self:log(p1.failureMessage)
	end
	Array.forEach(DefaultFunction1(p1.snapshot, self._globalConfig.updateSnapshot == "all"), self.log, self)
end

DefaultReporterModule.default = self

return DefaultReporterModule