local CustomConsoleModule = {}
local Parent = script.Parent
local Parent1 = Parent.Parent
local Default = require(Parent.Console).default
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local InspectFunction = LuauPolyfillModule.util.inspect
local HelpersModule = require(Parent.helpers)
local FormatFunction = HelpersModule.format
local FormatWithOptionsFunction = HelpersModule.formatWithOptions
local _ = require(Parent1.RobloxShared)
local ChalkLuaModule = require(Parent1.ChalkLua)
local JestUtilModule = require(Parent1.JestUtil)
local ClearLineFunction = JestUtilModule.clearLine
local FormatTimeFunction = JestUtilModule.formatTime
local _ = require(Parent.types)
local self = setmetatable({}, { __index = Default })
self.__index = self

function self.new(_stdout, _stderr, p1)
	-- upvalues: Default (copy), self (copy)
	local self1 = setmetatable(Default.new(_stdout, _stderr), self)
	local _formatBuffer = if p1 == nil then function(_, p2)
		return p2
	end else p1
	self1._counters = {}
	self1._timers = {}
	self1._groupDepth = 0
	self1.Console = Default
	self1._stdout = _stdout
	self1._stderr = _stderr
	self1._formatBuffer = _formatBuffer
	
	return self1
end

function self:_log(p1, SS)
	-- upvalues: ClearLineFunction (copy), Default (copy)
	ClearLineFunction(self._stdout)
	Default.log(self, self._formatBuffer(p1, ("  "):rep(self._groupDepth) .. SS))
end

function self:_logError(p1, Text)
	-- upvalues: ClearLineFunction (copy), Default (copy)
	ClearLineFunction(self._stderr)
	Default.error(self, self._formatBuffer(p1, ("  "):rep(self._groupDepth) .. Text))
end

function self.assert(p1, p2, p3)
	xpcall(function()
		-- upvalues: p2 (copy)
		assert(p2)
	end, function(Err)
		-- upvalues: p3 (copy), p1 (copy)
		p1:_logError("assert", tostring(Err) .. (if p3 == nil then "" else " " .. tostring(p3)))
	end)
end

function self:count(p1)
	-- upvalues: FormatFunction (copy)
	local Default = if p1 == nil then "default" else p1
	
	if self._counters[Default] == nil then
		self._counters[Default] = 0
	end
	local Counters = self._counters
	Counters[Default] += 1
	self:_log("count", FormatFunction("%s: %s", Default, self._counters[Default]))
end

function self:countReset(p1)
	self._counters[if p1 == nil then "default" else p1] = 0
end

function self:debug(p2, ...)
	-- upvalues: FormatFunction (copy)
	self:_log("debug", FormatFunction(p2, ...))
end

function self:dir(p2, p3)
	-- upvalues: InspectFunction (copy), FormatWithOptionsFunction (copy)
	local P23 = p3 or {}
	self:_log("dir", FormatWithOptionsFunction(P23, (InspectFunction(p2, P23))))
end

function self:dirxml(p2, ...)
	-- upvalues: FormatFunction (copy)
	self:_log("dirxml", FormatFunction(p2, ...))
end

function self:error(FormatBufferResult, ...)
	-- upvalues: FormatFunction (copy)
	self:_logError("error", FormatFunction(FormatBufferResult, ...))
end

function self:group(p2, ...)
	-- upvalues: Boolean (copy), ChalkLuaModule (copy), FormatFunction (copy)
	local list = { ... }
	self._groupDepth += 1
	
	if Boolean.toJSBoolean(p2) or #list > 0 then
		self:_log("group", ChalkLuaModule.bold(FormatFunction(p2, ...)))
	end
end

function self:groupCollapsed(p2, ...)
	-- upvalues: Boolean (copy), ChalkLuaModule (copy), FormatFunction (copy)
	local list = { ... }
	self._groupDepth += 1
	
	if Boolean.toJSBoolean(p2) or #list > 0 then
		self:_log("groupCollapsed", ChalkLuaModule.bold(FormatFunction(p2, ...)))
	end
end

function self:groupEnd()
	if self._groupDepth > 0 then
		self._groupDepth -= 1
	end
end

function self:info(p2, ...)
	-- upvalues: FormatFunction (copy)
	self:_log("info", FormatFunction(p2, ...))
end

function self:log(FormatBufferResult, ...)
	-- upvalues: FormatFunction (copy)
	self:_log("log", FormatFunction(FormatBufferResult, ...))
end

function self:time(p2)
	local Default = if p2 == nil then "default" else p2
	
	if self._timers[Default] == nil then
		self._timers[Default] = DateTime.now()
		
		return
	end
end

function self:timeEnd(p2)
	-- upvalues: FormatFunction (copy), FormatTimeFunction (copy)
	local Default = if p2 == nil then "default" else p2
	local Timer = self._timers[Default]
	
	if Timer ~= nil then
		self:_log("time", FormatFunction("%s: %s", Default, FormatTimeFunction(DateTime.now().UnixTimestampMillis - Timer.UnixTimestampMillis)))
		self._timers[Default] = nil
	end
end

function self:timeLog(p2, ...)
	-- upvalues: FormatFunction (copy), FormatTimeFunction (copy)
	local Default = if p2 == nil then "default" else p2
	local Timer = self._timers[Default]
	
	if Timer ~= nil then
		self:_log("time", FormatFunction("%s: %s", Default, FormatTimeFunction(DateTime.now().UnixTimestampMillis - Timer.UnixTimestampMillis), ...))
	end
end

function self:warn(p2, ...)
	-- upvalues: FormatFunction (copy)
	self:_logError("warn", FormatFunction(p2, ...))
end

function self:getBuffer()
	return nil
end

CustomConsoleModule.default = self

return CustomConsoleModule