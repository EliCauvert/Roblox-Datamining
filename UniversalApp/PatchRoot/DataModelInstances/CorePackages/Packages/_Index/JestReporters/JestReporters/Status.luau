local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local String = LuauPolyfillModule.String
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local SetIntervalFunction = LuauPolyfillModule.setInterval
local ClearIntervalFunction = LuauPolyfillModule.clearInterval
local ChalkLuaModule = require(Parent1.ChalkLua)
local LenFunction = utf8.len
local _ = require(Parent1.JestTestResult)
local _ = require(Parent1.JestTypes)
local _ = require(Parent.types)
local UtilsModule = require(Parent.utils)
local GetSummaryFunction = UtilsModule.getSummary
local PrintDisplayNameFunction = UtilsModule.printDisplayName
local TrimAndFormatPathFunction = UtilsModule.trimAndFormatPath
local WrapAnsiStringFunction = UtilsModule.wrapAnsiString
local Text = ChalkLuaModule.reset(ChalkLuaModule.inverse(ChalkLuaModule.yellow(ChalkLuaModule.bold(" RUNS ")))) .. " "
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local self = setmetatable({}, Module)
	self._array = {}
	
	return self
end

function Module:add(TestPath, Config)
	-- upvalues: Array (copy)
	local IndexOfResult = Array.indexOf(self._array, nil)
	local config = { config = Config, testPath = TestPath }
	
	if IndexOfResult == -1 then
		table.insert(self._array, config)
		
		return
	else
		self._array[IndexOfResult] = config
	end
end

function Module:delete(TestPath)
	-- upvalues: Array (copy), Boolean (copy)
	local FindResult = Array.find(self._array, function(p1): boolean
		-- upvalues: TestPath (copy)
		return p1 ~= nil and p1.testPath == TestPath
	end)
	self._array[Array.indexOf(self._array, Boolean.toJSBoolean(FindResult) and FindResult or nil)] = nil
end

function Module:get()
	return self._array
end

local Module1 = {}
Module1.__index = Module1

function Module1.new()
	-- upvalues: Module1 (copy), Module (copy)
	local self = setmetatable({}, Module1)
	self._cache = nil
	self._currentTests = Module.new()
	self._currentTestCases = {}
	self._done = false
	self._emitScheduled = false
	self._estimatedTime = 0
	self._showStatus = false
	
	return self
end

function Module1:onChange(_callback)
	self._callback = _callback
end

function Module1:runStarted(_aggregatedResults, p1)
	-- upvalues: Boolean (copy), SetIntervalFunction (copy)
	self._estimatedTime = if Boolean.toJSBoolean(p1) and Boolean.toJSBoolean(p1.estimatedTime) then p1.estimatedTime else 0
	self._showStatus = if Boolean.toJSBoolean(p1) then p1.showStatus else p1
	self._interval = SetIntervalFunction(function()
		-- upvalues: self (copy)
		return self:_tick()
	end, 1000)
	self._aggregatedResults = _aggregatedResults
	self:_debouncedEmit()
end

function Module1:runFinished()
	-- upvalues: Boolean (copy), ClearIntervalFunction (copy)
	self._done = true
	
	if Boolean.toJSBoolean(self._interval) then
		ClearIntervalFunction(self._interval)
	end
	self:_emit()
end

function Module1:addTestCaseResult(Test, TestCaseResult)
	-- upvalues: Boolean (copy)
	table.insert(self._currentTestCases, { test = Test, testCaseResult = TestCaseResult })
	
	if Boolean.toJSBoolean(self._showStatus) then
		self:_debouncedEmit()
		
		return
	else
		self:_emit()
	end
end

function Module1:testStarted(p1, p2)
	self._currentTests:add(p1, p2)
	
	if self._showStatus then
		self:_debouncedEmit()
		
		return
	else
		self:_emit()
	end
end

function Module1:testFinished(p1, p2, _aggregatedResults)
	-- upvalues: Array (copy)
	local TestFilePath = p2.testFilePath
	self._aggregatedResults = _aggregatedResults
	self._currentTests:delete(TestFilePath)
	self._currentTestCases = Array.filter(self._currentTestCases, function(p3): boolean
		-- upvalues: p1 (copy), TestFilePath (copy)
		local Test = p3.test
		
		return p1 ~= Test.context.config or Test.path ~= TestFilePath
	end)
	self:_debouncedEmit()
end

function Module1:get()
	-- upvalues: Boolean (copy), Array (copy), PrintDisplayNameFunction (copy), Text (copy), LenFunction (copy), WrapAnsiStringFunction (copy), TrimAndFormatPathFunction (copy), GetSummaryFunction (copy), String (copy)
	if Boolean.toJSBoolean(self._cache) then
		return self._cache
	end
	if Boolean.toJSBoolean(self._done) then
		return { clear = "", content = "" }
	end
	local Text1 = "\n"
	Array.forEach(self._currentTests:get(), function(p1)
		-- upvalues: Boolean (upval), PrintDisplayNameFunction (upval), Text (upval), LenFunction (upval), Text1 (ref), WrapAnsiStringFunction (upval), TrimAndFormatPathFunction (upval)
		if Boolean.toJSBoolean(p1) then
			local Config = p1.config
			local TestPath = p1.testPath
			local Text2 = Text .. (if Boolean.toJSBoolean(Config.displayName) then ("%s "):format((tostring(PrintDisplayNameFunction(Config)))) else "")
			local LenResult = LenFunction(Text2)
			assert(LenResult ~= nil)
			Text1 ..= WrapAnsiStringFunction(Text2 .. TrimAndFormatPathFunction(LenResult, Config, TestPath, 0), 0) .. "\n"
		end
	end)
	
	if self._showStatus and Boolean.toJSBoolean(self._aggregatedResults) then
		Text1 ..= "\n" .. tostring(GetSummaryFunction(self._aggregatedResults, {
			roundTime = true,
			width = 0,
			currentTestCases = self._currentTestCases,
			estimatedTime = self._estimatedTime
		}))
	end
	local Count = 0
	local Count1 = 0
	local Length = utf8.len(Text1)
	assert(Length ~= nil)
	while Count1 < Length do
		if String.charCodeAt(Text1, Count1) == "\n" then
			Count += 1
		end
		Count1 += 1
	end
	self._cache = { clear = ("\n"):rep(Count), content = Text1 }
	
	return self._cache
end

function Module1:_emit()
	-- upvalues: Boolean (copy)
	self._cache = nil
	
	if Boolean.toJSBoolean(self._callback) then
		self:_callback()
	end
end

function Module1:_debouncedEmit()
	-- upvalues: Boolean (copy), SetTimeoutFunction (copy)
	if not Boolean.toJSBoolean(self._emitScheduled) then
		self._emitScheduled = true
		SetTimeoutFunction(function()
			-- upvalues: self (copy)
			self:_emit()
			self._emitScheduled = false
		end, 100)
	end
end

function Module1:_tick()
	self:_debouncedEmit()
end

return { default = Module1 }