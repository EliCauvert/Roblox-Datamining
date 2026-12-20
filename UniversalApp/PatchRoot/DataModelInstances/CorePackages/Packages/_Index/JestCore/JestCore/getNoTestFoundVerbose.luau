local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local DefaultFunction = require(script.Parent.pluralize).default
local _ = require(script.Parent.types)

return {
	default = function(p1, p2, p3): string
		-- upvalues: Array (copy), Object (copy), Boolean (copy), DefaultFunction (copy), ChalkLuaModule (copy)
		local MapResult = Array.map(p1, function(p4): string
			-- upvalues: Array (upval), Object (upval), Boolean (upval), DefaultFunction (upval), ChalkLuaModule (upval)
			local T = if p4.matches.stats == nil then {} else p4.matches.stats or {}
			local Config = p4.context.config
			local v1 = Array.join(Array.filter(Array.map(Object.keys(T), function(p5)
				-- upvalues: Config (copy), Boolean (upval), Array (upval), DefaultFunction (upval), T (copy), ChalkLuaModule (upval)
				if p5 == "roots" and #Config.roots == 1 then
					return nil
				else
					local Entry = Config[p5]
					
					return if Boolean.toJSBoolean(Entry) then ("  %s: %s - %s"):format(p5, ChalkLuaModule.yellow(if Array.isArray(Entry) then Array.join(Entry, ", ") else tostring(Entry)), (tostring((DefaultFunction("match", Boolean.toJSBoolean(T[p5]) and T[p5] or 0, "es"))))) else nil
				end
			end), function(p5)
				-- upvalues: Boolean (upval)
				return Boolean.toJSBoolean(p5)
			end), "\n")
			
			return if Boolean.toJSBoolean(p4.matches.total) then ("In %s\n"):format(ChalkLuaModule.bold((tostring(Config.rootDir)))) .. ("  %s checked.\n"):format(DefaultFunction("file", Boolean.toJSBoolean(p4.matches.total) and p4.matches.total or 0, "s")) .. v1 else ("No files found in %s.\n"):format((tostring(Config.rootDir))) .. "Make sure Jest's configuration does not exclude this directory." .. "\nTo set up Jest, make sure a package.json file exists.\n" .. "Jest Documentation: " .. "https://jestjs.io/docs/configuration"
		end)
		local FilesName: string = if p2.runTestsByPath then ("Files: %s"):format(Array.join(Array.map(p2.nonFlagArgs, function(p4): string
			return ("\"%s\""):format((tostring(p4)))
		end), ", ")) else ("Pattern: %s - 0 matches"):format(ChalkLuaModule.yellow(p2.testPathPattern))
		
		return if Boolean.toJSBoolean(p3) then ("%s\n%s\n%s"):format(ChalkLuaModule.bold("No tests found, exiting with code 0"), tostring(Array.join(MapResult, "\n")), (tostring(FilesName))) else ("%s\n"):format(ChalkLuaModule.bold("No tests found, exiting with code 1")) .. "Run with `--passWithNoTests` to exit with code 0" .. "\n" .. Array.join(MapResult, "\n") .. "\n" .. FilesName
	end
}