local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local DefaultFunction = require(script.Parent.getProjectDisplayName).default

return {
	default = function(p1, p2)
		-- upvalues: Array (copy), Boolean (copy), DefaultFunction (copy), ChalkLuaModule (copy)
		local Count = #Array.filter(p1, function(p3): boolean
			-- upvalues: Boolean (upval), DefaultFunction (upval)
			return not Boolean.toJSBoolean(DefaultFunction(p3))
		end)
		
		if Count == 0 then
			return nil
		end
		local List = {}
		
		if Boolean.toJSBoolean(p2.selectProjects) then
			table.insert(List, "--selectProjects")
		end
		if Boolean.toJSBoolean(p2.ignoreProjects) then
			table.insert(List, "--ignoreProjects")
		end
		return ChalkLuaModule.yellow(("You provided values for %s but %s.\n"):format(tostring(Array.join(List, " and ")), if Count == 1 then "a project does not have a name" else ("%s projects do not have a name"):format((tostring(Count)))) .. "Set displayName in the config of all projects in order to disable this warning.\n")
	end
}