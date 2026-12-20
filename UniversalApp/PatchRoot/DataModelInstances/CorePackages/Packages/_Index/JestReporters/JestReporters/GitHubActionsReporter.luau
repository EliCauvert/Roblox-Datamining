local Parent = script.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array
local RegExpModule = require(Parent.RegExp)
local _ = require(Parent.JestTestResult)
local StripAnsiFunction = require(Parent.RobloxShared).stripAnsi
local Default = require(script.Parent.BaseReporter).default
local _09 = RegExpModule("^.*?:([0-9]+).*$")
local self = setmetatable({}, { __index = Default })
self.__index = self
self.filename = "GithubActionsReporter"

function self.new(_globalConfig, GlobalConfig)
	-- upvalues: Default (copy), self (copy)
	local self1 = setmetatable(Default.new(GlobalConfig), self)
	self1._globalConfig = _globalConfig
	
	return self1
end

local function replaceEntities(Text: string): string
	for _, value in ipairs({
		{ "%%", "%%25" },
		{ "\r", "%%0D" },
		{ "\n", "%%0A" },
		{ "\t", "    " }
	}) do
		Text = Text:gsub(value[1], value[2])
	end
	return Text
end

local function _(p1)
	-- upvalues: Array (copy), StripAnsiFunction (copy), replaceEntities (copy), _09 (copy)
	return if p1 == nil then {} else Array.flatMap(p1, function(p2)
		-- upvalues: Array (upval), StripAnsiFunction (upval), replaceEntities (upval), _09 (upval)
		local TestFilePath = p2.testFilePath
		
		return Array.flatMap(Array.filter(p2.testResults, function(p3): boolean
			return p3.status == "failed"
		end), function(p3)
			-- upvalues: Array (upval), StripAnsiFunction (upval), replaceEntities (upval), _09 (upval), TestFilePath (copy)
			return Array.map(Array.map(Array.map(Array.map(p3.failureMessages, function(p4)
				-- upvalues: StripAnsiFunction (upval)
				return StripAnsiFunction(p4)
			end), function(p4)
				-- upvalues: replaceEntities (upval)
				return (replaceEntities(p4))
			end), function(p4)
				-- upvalues: _09 (upval)
				return _09:exec(p4)
			end), function(Entry): string
				-- upvalues: TestFilePath (upval)
				return if Entry == nil then "" else ("::error file=%s,line=%s::%s"):format(TestFilePath, tostring(Entry[2]), Entry[1])
			end)
		end)
	end)
end

function self:onRunComplete(_, p1)
	-- upvalues: Array (copy), StripAnsiFunction (copy), replaceEntities (copy), _09 (copy)
	local TestResults = if typeof(p1) == "table" then p1.testResults else nil
	local T = if TestResults == nil then {} else Array.flatMap(TestResults, function(p2)
		-- upvalues: Array (upval), StripAnsiFunction (upval), replaceEntities (upval), _09 (upval)
		local TestFilePath = p2.testFilePath
		
		return Array.flatMap(Array.filter(p2.testResults, function(p3): boolean
			return p3.status == "failed"
		end), function(p3)
			-- upvalues: Array (upval), StripAnsiFunction (upval), replaceEntities (upval), _09 (upval), TestFilePath (copy)
			return Array.map(Array.map(Array.map(Array.map(p3.failureMessages, function(p4)
				-- upvalues: StripAnsiFunction (upval)
				return StripAnsiFunction(p4)
			end), function(p4)
				-- upvalues: replaceEntities (upval)
				return (replaceEntities(p4))
			end), function(p4)
				-- upvalues: _09 (upval)
				return _09:exec(p4)
			end), function(Entry): string
				-- upvalues: TestFilePath (upval)
				return if Entry == nil then "" else ("::error file=%s,line=%s::%s"):format(TestFilePath, tostring(Entry[2]), Entry[1])
			end)
		end)
	end)
	for _, value in T do
		self:log(value)
	end
end

return { default = self }