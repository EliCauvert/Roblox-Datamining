local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local DefaultFunction = require(script.Parent.pluralize).default
local _ = require(script.Parent.types)

return {
	default = function(p1, p2, p3): string
		-- upvalues: Array (copy), Boolean (copy), ChalkLuaModule (copy), DefaultFunction (copy)
		local ReduceResult = Array.reduce(p1, function(p4, p5)
			-- upvalues: Boolean (upval)
			return p4 + (Boolean.toJSBoolean(p5.matches.total) and p5.matches.total or 0)
		end, 0)
		local FilesName: string = if Boolean.toJSBoolean(p2.runTestsByPath) then ("Files: %s"):format((tostring(Array.join(Array.map(p2.nonFlagArgs, function(p4): string
			return ("\"%s\""):format((tostring(p4)))
		end), ", ")))) else ("Pattern: %s - 0 matches"):format(ChalkLuaModule.yellow(p2.testPathPattern))
		
		return if Boolean.toJSBoolean(p3) then ("%s\n"):format(ChalkLuaModule.bold("No tests found, exiting with code 0")) .. ("In %s"):format(ChalkLuaModule.bold(p2.rootDir)) .. "\n" .. ("  %s checked across %s. Run with `--verbose` for more details."):format(tostring(DefaultFunction("file", ReduceResult, "s")), (tostring(DefaultFunction("project", #p1, "s")))) .. ("\n%s"):format((tostring(FilesName))) else ("%s\n"):format(ChalkLuaModule.bold("No tests found, exiting with code 1")) .. "Run with `--passWithNoTests` to exit with code 0" .. "\n" .. ("In %s"):format(ChalkLuaModule.bold(p2.rootDir)) .. "\n" .. ("  %s checked across %s. Run with `--verbose` for more details."):format(tostring(DefaultFunction("file", ReduceResult, "s")), (tostring(DefaultFunction("project", #p1, "s")))) .. ("\n%s"):format((tostring(FilesName)))
	end
}