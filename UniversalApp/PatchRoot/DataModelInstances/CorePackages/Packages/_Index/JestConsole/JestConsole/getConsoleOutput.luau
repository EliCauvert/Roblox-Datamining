local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local String = LuauPolyfillModule.String
local ChalkLuaModule = require(Parent1.ChalkLua)
local _ = require(Parent1.JestTypes)
local FormatStackTraceFunction = require(Parent1.JestMessageUtil).formatStackTrace
local _ = require(Parent.types)

return {
	default = function(p1, p2, p3): string
		-- upvalues: Array (copy), String (copy), ChalkLuaModule (copy), FormatStackTraceFunction (copy)
		local v1: string = if p3.verbose then "  " else "    "
		local Text = v1 .. "  "
		
		return String.trimEnd((Array.reduce(p1, function(Text1, p4): string
			-- upvalues: Array (upval), String (upval), Text (copy), ChalkLuaModule (upval), p3 (copy), FormatStackTraceFunction (upval), p2 (copy), v1 (copy)
			local Type = p4.type
			local Origin = p4.origin
			local RedResult = Array.join(Array.map(String.split(p4.message, "\n"), function(Text1): string
				-- upvalues: Text (upval)
				return Text .. Text1
			end), "\n")
			local Text2 = "console." .. Type
			local NoStackTrace = true
			local Flag = true
			
			if Type == "warn" then
				RedResult = ChalkLuaModule.yellow(RedResult)
				Text2 = ChalkLuaModule.yellow(Text2)
				NoStackTrace = p3.noStackTrace or false
				Flag = false
			elseif Type == "error" then
				RedResult = ChalkLuaModule.red(RedResult)
				Text2 = ChalkLuaModule.red(Text2)
				NoStackTrace = p3.noStackTrace or false
				Flag = false
			end
			return Text1 .. v1 .. ChalkLuaModule.dim(Text2) .. "\n" .. String.trimEnd(RedResult) .. "\n" .. ChalkLuaModule.dim(String.trimEnd((FormatStackTraceFunction(Origin, p2, {
				noStackTrace = NoStackTrace,
				noCodeFrame = Flag,
				stackDepth = p3.stackDepth
			})))) .. "\n\n"
		end, ""))) .. "\n"
	end
}