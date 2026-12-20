local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local ChalkLuaModule = require(Parent1.ChalkLua)
local _ = require(Parent1.JestTestResult)
local _ = require(Parent1.JestTypes)
local JestUtilModule = require(Parent1.JestUtil)
local FormatTimeFunction = JestUtilModule.formatTime
local ICONS = JestUtilModule.ICONS
local Default = require(Parent.DefaultReporter).default
local _ = require(Parent1.RobloxShared)
local self = setmetatable({}, { __index = Default })
self.__index = self
self.filename = "VerboseReporter"

local function _(p1: number): number
	return math.floor(p1 * 1 + 0.5) / 1
end

function self.new(_globalConfig)
	-- upvalues: Default (copy), self (copy)
	local self1 = setmetatable(Default.new(_globalConfig), self)
	self1._globalConfig = _globalConfig
	
	return self1
end

function self.__wrapStdio(p1, p2)
	local WriteFunction = p2.write
	
	function p2:write(p3): boolean
		-- upvalues: p1 (copy), WriteFunction (copy), p2 (copy)
		p1:__clearStatus()
		WriteFunction(p2, p3)
		p1:__printStatus()
		
		return true
	end
end

function self.filterTestResults(p1)
	-- upvalues: Array (copy)
	return Array.filter(p1, function(p2): boolean
		return p2.status ~= "pending"
	end)
end

function self.groupTestsBySuites(p1)
	-- upvalues: Array (copy)
	local config = { title = "", suites = {}, tests = {} }
	Array.forEach(p1, function(p2)
		-- upvalues: config (copy), Array (upval)
		local config1 = config
		
		for _, ancestorTitle in ipairs(p2.ancestorTitles) do
			local FindResult = Array.find(config1.suites, function(p3): boolean
				-- upvalues: ancestorTitle (copy)
				return p3.title == ancestorTitle
			end)
			
			if FindResult == nil then
				FindResult = { suites = {}, tests = {}, title = ancestorTitle }
				table.insert(config1.suites, FindResult)
			end
			config1 = FindResult
		end
		table.insert(config1.tests, p2)
	end)
	
	return config
end

function self:onTestResult(p2, p3, p4)
	-- upvalues: Default (copy), Boolean (copy)
	Default.testFinished(self, p2.context.config, p3, p4)
	
	if not Boolean.toJSBoolean(p3.skipped) then
		self:printTestFileHeader(p3.testFilePath, p2.context.config, p3)
		
		if not Boolean.toJSBoolean(p3.testExecError) and not Boolean.toJSBoolean(p3.skipped) then
			self:_logTestResults(p3.testResults)
		end
		self:printTestFileFailureMessage(p3.testFilePath, p2.context.config, p3)
	end
	Default.forceFlushBufferedOutput(self)
end

function self:_logTestResults(TestResults)
	-- upvalues: self (copy)
	self:_logSuite(self.groupTestsBySuites(TestResults), 0)
	self:_logLine()
end

function self:_logSuite(GroupTestsBySuitesResult, p2: number)
	-- upvalues: Boolean (copy), Array (copy)
	if Boolean.toJSBoolean(GroupTestsBySuitesResult.title) then
		self:_logLine(GroupTestsBySuitesResult.title, p2)
	end
	self:_logTests(GroupTestsBySuitesResult.tests, p2 + 1)
	Array.forEach(GroupTestsBySuitesResult.suites, function(p3)
		-- upvalues: self (copy), p2 (copy)
		self:_logSuite(p3, p2 + 1)
	end)
end

function self:_getIcon(Status)
	-- upvalues: ChalkLuaModule (copy), ICONS (copy)
	return if Status == "failed" then ChalkLuaModule.red(ICONS.failed) elseif Status == "pending" then ChalkLuaModule.yellow(ICONS.pending) elseif Status == "todo" then ChalkLuaModule.magenta(ICONS.todo) else ChalkLuaModule.green(ICONS.success)
end

function self:_logTest(p2, p3)
	-- upvalues: FormatTimeFunction (copy), ChalkLuaModule (copy)
	self:_logLine(self:_getIcon(p2.status) .. " " .. ChalkLuaModule.dim(p2.title .. (if p2.duration == nil then "" else (" (%s)"):format((tostring(FormatTimeFunction(math.floor(p2.duration * 1 + 0.5) / 1)))))), p3)
end

function self:_logTests(Tests, p2)
	-- upvalues: Boolean (copy), Array (copy)
	if Boolean.toJSBoolean(self._globalConfig.expand) then
		Array.forEach(Tests, function(p3)
			-- upvalues: self (copy), p2 (copy)
			return self:_logTest(p3, p2)
		end)
		
		return
	end
	local ReduceResult = Array.reduce(Tests, function(p3, p4)
		-- upvalues: self (copy), p2 (copy)
		if p4.status == "pending" then
			table.insert(p3.pending, p4)
			
			return p3
		elseif p4.status == "todo" then
			table.insert(p3.todo, p4)
			
			return p3
		else
			self:_logTest(p4, p2)
			
			return p3
		end
	end, { pending = {}, todo = {} })
	
	if #ReduceResult.pending > 0 then
		Array.forEach(ReduceResult.pending, self:_logTodoOrPendingTest(p2))
	end
	if #ReduceResult.todo > 0 then
		Array.forEach(ReduceResult.todo, self:_logTodoOrPendingTest(p2))
	end
end

function self._logTodoOrPendingTest(p2, p3)
	-- upvalues: ChalkLuaModule (copy)
	return function(p4)
		-- upvalues: p2 (copy), ChalkLuaModule (upval), p3 (copy)
		p2:_logLine(("%s %s"):format(p2:_getIcon(p4.status), (ChalkLuaModule.dim(("%s %s"):format(if p4.status == "pending" then "skipped" else p4.status, p4.title)))), p3)
	end
end

function self:_logLine(Title, p2)
	-- upvalues: Boolean (copy)
	self:log(("  "):rep(Boolean.toJSBoolean(p2) and p2 or 0) .. (Title or ""))
end

return { default = self }