local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Set = LuauPolyfillModule.Set
local String1 = LuauPolyfillModule.String
local StripAnsiFunction = require(Parent.RobloxShared).stripAnsi
local _ = require(Parent.JestTypes)
local FormatExecErrorFunction = require(Parent.JestMessageUtil).formatExecError

return {
	formatHandleErrors = function(p1, p2)
		-- upvalues: Set (copy), Array (copy), FormatExecErrorFunction (copy), StripAnsiFunction (copy), String1 (copy)
		local NewSet = Set.new()
		
		return Array.filter(Array.map(p1, function(p3)
			-- upvalues: FormatExecErrorFunction (upval), p2 (copy)
			return FormatExecErrorFunction(p3, p2, { noStackTrace = false }, nil, true)
		end), function(p3): boolean
			-- upvalues: StripAnsiFunction (upval), String1 (upval), NewSet (copy)
			local StripAnsiResult: string = StripAnsiFunction(p3)
			local Match: string? = string.match(StripAnsiResult, "%s+at(.*)")
			
			if Match == nil then
				return true
			end
			local TrimResult = String1.trim((string.sub(StripAnsiResult, (string.find(StripAnsiResult, Match)))))
			
			if NewSet:has(TrimResult) then
				return false
			else
				NewSet:add(TrimResult)
				
				return true
			end
		end)
	end
}