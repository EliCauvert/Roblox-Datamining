local BufferedConsoleModule = {}
local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local String = LuauPolyfillModule.String
local Error1 = LuauPolyfillModule.Error
local InspectFunction = LuauPolyfillModule.util.inspect
local Default = require(Parent.Console).default
local HelpersModule = require(Parent.helpers)
local FormatFunction = HelpersModule.format
local FormatWithOptionsFunction = HelpersModule.formatWithOptions
local ChalkLuaModule = require(Parent1.ChalkLua)
local JestUtilModule = require(Parent1.JestUtil)
local ErrorWithStack = JestUtilModule.ErrorWithStack
local FormatTimeFunction = JestUtilModule.formatTime
local _ = require(Parent.types)
local _ = require(Parent1.RobloxShared)
local Callback = nil
local self = setmetatable({}, { __index = Default })
self.__index = self

function self.new()
	-- upvalues: Default (copy), self (copy)
	local self1 = setmetatable(Default.new({
		write = function(p1, Message): boolean
			-- upvalues: self (upval)
			self.write(p1._buffer, "log", Message, nil)
			
			return true
		end
	}), self)
	self1._buffer = {}
	self1._counters = {}
	self1._timers = {}
	self1._groupDepth = 0
	self1.Console = Default
	
	return self1
end

function self.write(List, p1, Message, p2)
	-- upvalues: ErrorWithStack (copy), self (copy), Callback (ref), Array (copy), String (copy), Boolean (copy)
	local v1 = if p2 == nil then 2 else p2
	local Stack = ErrorWithStack.new(nil, self.write).stack
	Callback(Stack, "always have a stack trace")
	table.insert(List, {
		message = Message,
		origin = Array.join(Array.filter(Array.slice(String.split(Stack, "\n"), v1), Boolean.toJSBoolean), "\n"),
		type = p1
	})
	
	return List
end

function self:_log(p1, SS)
	-- upvalues: self (copy)
	self.write(self._buffer, p1, ("  "):rep(self._groupDepth) .. SS, 3)
end

function self.assert(p1, p2, p3)
	xpcall(function()
		-- upvalues: p2 (copy)
		assert(p2)
	end, function(Err)
		-- upvalues: p3 (copy), p1 (copy)
		p1:_log("assert", tostring(Err) .. (if p3 == nil then "" else " " .. tostring(p3)))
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
	local P20 = p3 or {}
	self:_log("dir", FormatWithOptionsFunction(P20, (InspectFunction(p2, P20))))
end

function self:dirxml(p2, ...)
	-- upvalues: FormatFunction (copy)
	self:_log("dirxml", FormatFunction(p2, ...))
end

function self:error(p2, ...)
	-- upvalues: FormatFunction (copy)
	self:_log("error", FormatFunction(p2, ...))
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

function self:log(p2, ...)
	-- upvalues: FormatFunction (copy)
	self:_log("log", FormatFunction(p2, ...))
end

function self:time(p2)
	-- upvalues: Boolean (copy)
	local Default = if p2 == nil then "default" else p2
	
	if not Boolean.toJSBoolean(self._timers[Default]) then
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
	self:_log("warn", FormatFunction(p2, ...))
end

function self.getBuffer(p2)
	return if #p2._buffer > 0 then p2._buffer else nil
end

Callback = function(Stack, p2)
	-- upvalues: Boolean (copy), Error1 (copy)
	if not Boolean.toJSBoolean(Stack) then
		error(Error1.new(p2))
	end
end

BufferedConsoleModule.default = self

return BufferedConsoleModule