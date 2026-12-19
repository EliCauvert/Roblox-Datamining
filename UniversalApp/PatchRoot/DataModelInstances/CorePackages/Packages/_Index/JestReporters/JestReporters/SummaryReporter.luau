local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local ChalkLuaModule = require(Parent1.ChalkLua)
local _ = require(Parent1.JestTestResult)
local _ = require(Parent1.JestTypes)
local Default = require(Parent.BaseReporter).default
local DefaultFunction1 = require(Parent.getResultHeader).default
local DefaultFunction = require(Parent.getSnapshotSummary).default
local _ = require(Parent.types)
local GetSummaryFunction = require(Parent.utils).getSummary
local NewResult = LuauPolyfillModule.Set.new({
	"prepublish", "publish", "postpublish", "preinstall", "install", "postinstall",
	"preuninstall", "uninstall", "postuninstall", "preversion", "version",
	"postversion", "pretest", "test", "posttest", "prestop", "stop", "poststop",
	"prestart", "start", "poststart", "prerestart", "restart", "postrestart"
})
local NpmConfigUserAgent = nil
local NpmLifecycleEvent = nil
local NpmLifecycleScript = nil
local self = setmetatable({}, { __index = Default })
self.__index = self
self.filename = "SummaryReporter"

function self.new(_globalConfig, GlobalConfig)
	-- upvalues: Default (copy), self (copy), NpmLifecycleScript (ref), NpmLifecycleEvent (ref), NpmConfigUserAgent (ref)
	local self1 = setmetatable(Default.new(GlobalConfig), self)
	
	if GlobalConfig then
		NpmLifecycleScript = GlobalConfig.env.npm_lifecycle_script
		NpmLifecycleEvent = GlobalConfig.env.npm_lifecycle_event
		NpmConfigUserAgent = GlobalConfig.env.npm_config_user_agent
	end
	self1._globalConfig = _globalConfig
	self1._estimatedTime = 0
	
	return self1
end

function self:_write(p1)
	self._process.stderr:write(p1)
end

function self:onRunStart(p1, p2)
	-- upvalues: Default (copy)
	Default.onRunStart(self, p1, p2)
	self._estimatedTime = p2.estimatedTime
end

function self:onRunComplete(p1, p2)
	-- upvalues: Boolean (copy), GetSummaryFunction (copy), ChalkLuaModule (copy)
	local NumTotalTestSuites = p2.numTotalTestSuites
	local TestResults = p2.testResults
	local WasInterrupted = p2.wasInterrupted
	
	if Boolean.toJSBoolean(NumTotalTestSuites) then
		local TestResult = TestResults[#TestResults]
		
		if Boolean.toJSBoolean(self._globalConfig.verbose) and Boolean.toJSBoolean(TestResult) and not Boolean.toJSBoolean(TestResult.numFailingTests) and not Boolean.toJSBoolean(TestResult.testExecError) then
			self:log("")
		end
		self:_printSummary(p2, self._globalConfig)
		self:_printSnapshotSummary(p2.snapshot, self._globalConfig)
		
		if Boolean.toJSBoolean(NumTotalTestSuites) then
			local Summary = GetSummaryFunction(p2, { estimatedTime = self._estimatedTime })
			
			if not Boolean.toJSBoolean(self._globalConfig.silent) then
				Summary ..= "\n" .. if Boolean.toJSBoolean(WasInterrupted) then ChalkLuaModule.bold(ChalkLuaModule.red("Test run was interrupted.")) else self:_getTestSummary(p1, self._globalConfig)
			end
			self:log(Summary)
		end
	end
end

function self:_printSnapshotSummary(Snapshot, GlobalConfig)
	-- upvalues: Boolean (copy), NpmLifecycleEvent (ref), NewResult (copy), NpmConfigUserAgent (ref), NpmLifecycleScript (ref), DefaultFunction (copy), Array (copy)
	if Boolean.toJSBoolean(Snapshot.added) or Boolean.toJSBoolean(Snapshot.filesRemoved) or Boolean.toJSBoolean(Snapshot.unchecked) or Boolean.toJSBoolean(Snapshot.unmatched) or Boolean.toJSBoolean(Snapshot.updated) then
		local NpmLifecycleEvent1 = Boolean.toJSBoolean(NpmLifecycleEvent) and NpmLifecycleEvent or ""
		local Run: string = if Boolean.toJSBoolean(NewResult:has(NpmLifecycleEvent1)) then "" else "run "
		local HasMatch: boolean = typeof(NpmConfigUserAgent) == "string" and string.match(NpmConfigUserAgent or "", "yarn") ~= nil
		local Yarn: string = if Boolean.toJSBoolean(HasMatch) then "yarn" else "npm"
		local JSBoolean = typeof(NpmLifecycleScript) == "string" and Boolean.toJSBoolean(string.match(NpmLifecycleScript or "", "jest"))
		Array.forEach(DefaultFunction(Snapshot, GlobalConfig, if Boolean.toJSBoolean(NpmLifecycleEvent1) and JSBoolean then ("run `%s -u`"):format(Yarn .. " " .. Run .. NpmLifecycleEvent1 .. (if HasMatch then "" else " --")) else "re-run jest with `-u`"), function(p3)
			-- upvalues: self (copy)
			self:log(p3)
		end)
		self:log("")
	end
end

function self:_printSummary(p3, GlobalConfig)
	-- upvalues: ChalkLuaModule (copy), Array (copy), Boolean (copy), DefaultFunction1 (copy)
	if (p3.numFailedTests or 0) + (p3.numRuntimeErrorTestSuites or 0) > 0 and p3.numTotalTestSuites > 20 then
		self:log(ChalkLuaModule.bold("Summary of all failing tests"))
		Array.forEach(p3.testResults, function(p4)
			-- upvalues: Boolean (upval), self (copy), DefaultFunction1 (upval), GlobalConfig (copy)
			local FailureMessage = p4.failureMessage
			
			if Boolean.toJSBoolean(FailureMessage) then
				self:_write(DefaultFunction1(p4, GlobalConfig) .. "\n" .. FailureMessage .. "\n")
			end
		end)
		self:log("")
	end
end

function self:_getTestSummary(p3, GlobalConfig): string
	-- upvalues: ChalkLuaModule (copy), Boolean (copy), Array (copy)
	local function _()
		-- upvalues: ChalkLuaModule (upval)
		return ChalkLuaModule.dim(" matching")
	end
	
	return ChalkLuaModule.dim("Ran all test suites") .. (if GlobalConfig.runTestsByPath then ChalkLuaModule.dim(" within paths") elseif Boolean.toJSBoolean(GlobalConfig.testPathPattern) then ChalkLuaModule.dim(" matching") else "") .. (if GlobalConfig.runTestsByPath then " " .. Array.join(Array.map(GlobalConfig.nonFlagArgs, function(p4): string
		return ("\"%s\""):format(p4)
	end), ", ") elseif GlobalConfig.testNamePattern == nil then "" else ChalkLuaModule.dim(" with tests matching ") .. ("\"%s\""):format(GlobalConfig.testNamePattern)) .. (if p3.size > 1 then ChalkLuaModule.dim(" in ") .. tostring(p3.size) .. ChalkLuaModule.dim(" projects") else "") .. ChalkLuaModule.dim(".")
end

return { default = self }