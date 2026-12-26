-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Console = LuauPolyfillModule.console
local Error1 = LuauPolyfillModule.Error
local Meta = setmetatable({}, { __index = Error1 })
Meta.__index = Meta

function Meta.new(Message)
	-- upvalues: Error1 (copy), Meta (copy)
	local InvariantViolation = if Message == nil then "Invariant Violation" else Message
	local Message1 = if typeof(InvariantViolation) == "number" then ("%s: %s (see https://github.com/apollographql/invariant-packages)"):format("Invariant Violation", (tostring(InvariantViolation))) else InvariantViolation
	local NewError = Error1.new(Message1)
	NewError.framesToPop = 1
	NewError.name = "Invariant Violation"
	
	return (setmetatable(NewError, Meta))
end

local function invariant(p1, p2) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Boolean (copy), Meta (copy)
	if not Boolean.toJSBoolean(p1) then
		error(Meta.new(p2))
	end
end

local List = {
	"debug",
	"log",
	"warn",
	"error",
	"silent"
}
local Log = Array.indexOf(List, "log")

local function wrapConsoleMethod(p1)
	-- upvalues: Array (copy), List (copy), Log (ref), Boolean (copy), Console (copy)
	return function(...)
		-- upvalues: Array (upval), List (upval), p1 (copy), Log (upval), Boolean (upval), Console (upval)
		local IndexOfResult = Array.indexOf(List, p1)
		
		if Log <= IndexOfResult then
			return (Boolean.toJSBoolean(Console[p1]) and Console[p1] or Console.log)(...)
		end
	end
end

local Str = "debug"

local function v11(...)
	-- upvalues: Array (copy), List (copy), Str (copy), Log (ref), Boolean (copy), Console (copy)
	local IndexOfResult = Array.indexOf(List, Str)
	
	if Log <= IndexOfResult then
		return (Boolean.toJSBoolean(Console[Str]) and Console[Str] or Console.log)(...)
	end
end

local Str1 = "log"

local function Log1(...)
	-- upvalues: Array (copy), List (copy), Str1 (copy), Log (ref), Boolean (copy), Console (copy)
	local IndexOfResult = Array.indexOf(List, Str1)
	
	if Log <= IndexOfResult then
		return (Boolean.toJSBoolean(Console[Str1]) and Console[Str1] or Console.log)(...)
	end
end

local Str2 = "warn"

local function Warn(...)
	-- upvalues: Array (copy), List (copy), Str2 (copy), Log (ref), Boolean (copy), Console (copy)
	local IndexOfResult = Array.indexOf(List, Str2)
	
	if Log <= IndexOfResult then
		return (Boolean.toJSBoolean(Console[Str2]) and Console[Str2] or Console.log)(...)
	end
end

local Str3 = "error"

return {
	invariant = setmetatable({
		debug = v11,
		log = Log1,
		warn = Warn,
		error = function(...)
			-- upvalues: Array (copy), List (copy), Str3 (copy), Log (ref), Boolean (copy), Console (copy)
			local IndexOfResult = Array.indexOf(List, Str3)
			
			if Log <= IndexOfResult then
				return (Boolean.toJSBoolean(Console[Str3]) and Console[Str3] or Console.log)(...)
			end
		end
	}, {
		__call = function(_, p1, p2)
			-- upvalues: Boolean (copy), Meta (copy), invariant (copy)
			invariant(p1, p2)
		end
	}),
	InvariantError = Meta,
	setVerbosity = function(p1)
		-- upvalues: List (copy), Log (ref), Array (copy)
		local Item = List[Log]
		Log = math.max(1, Array.indexOf(List, p1))
		
		return Item
	end
}