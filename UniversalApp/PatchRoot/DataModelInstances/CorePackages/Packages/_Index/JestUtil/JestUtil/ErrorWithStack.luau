local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Error = LuauPolyfillModule.Error
local self = setmetatable({}, { __index = Error })
self.__index = self

function self.new(p1, p2, p3: number)
	-- upvalues: Error (copy), Boolean (copy), self (copy)
	local StackTraceLimit = Error.stackTraceLimit
	
	if p3 ~= nil and p3 ~= 0 then
		Error.stackTraceLimit = math.max(p3, Boolean.toJSBoolean(StackTraceLimit) and StackTraceLimit or 10)
	end
	local self1 = setmetatable(Error.new(p1), self)
	
	if Error.captureStackTrace then
		Error.captureStackTrace(self1, p2)
	end
	Error.stackTraceLimit = StackTraceLimit
	
	return self1
end

return { default = self }