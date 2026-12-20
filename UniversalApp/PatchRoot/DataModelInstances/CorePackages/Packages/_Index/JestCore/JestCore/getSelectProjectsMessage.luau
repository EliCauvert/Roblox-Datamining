local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local DefaultFunction = require(script.Parent.getProjectDisplayName).default
local Callback = nil
local Callback1 = nil
local GetProjectNameListElement = nil
local GetSelectProjectsMessageModule = {
	default = function(p1, p2)
		-- upvalues: Callback (ref), Callback1 (ref)
		return if #p1 == 0 then Callback(p2) else Callback1(p1)
	end
}

Callback = function(p1)
	-- upvalues: Boolean (copy), ChalkLuaModule (copy)
	return if Boolean.toJSBoolean(if Boolean.toJSBoolean(p1.ignoreProjects) then p1.selectProjects else p1.ignoreProjects) then ChalkLuaModule.yellow("You provided values for --selectProjects and --ignoreProjects, but no projects were found matching the selection.\nAre you ignoring all the selected projects?\n") elseif Boolean.toJSBoolean(p1.ignoreProjects) then ChalkLuaModule.yellow("You provided values for --ignoreProjects, but no projects were found matching the selection.\nAre you ignoring all projects?\n") elseif Boolean.toJSBoolean(p1.selectProjects) then ChalkLuaModule.yellow("You provided values for --selectProjects but no projects were found matching the selection.\n") else ChalkLuaModule.yellow("No projects were found.\n")
end

Callback1 = function(Entry): string
	-- upvalues: DefaultFunction (copy), ChalkLuaModule (copy), Array (copy), GetProjectNameListElement (ref)
	return if #Entry == 1 then ("Running one project: %s\n"):format(ChalkLuaModule.bold((DefaultFunction(Entry[1])))) else ("Running %s projects:\n%s\n"):format(tostring(#Entry), (tostring((Array.join(Array.sort(Array.map(Entry, GetProjectNameListElement)), "\n")))))
end

GetProjectNameListElement = function(p1): string
	-- upvalues: DefaultFunction (copy), Boolean (copy), ChalkLuaModule (copy)
	local DefaultResult = DefaultFunction(p1)
	
	return ("- %s"):format((tostring(if Boolean.toJSBoolean(DefaultResult) then ChalkLuaModule.bold(DefaultResult) else "<unnamed project>")))
end

return GetSelectProjectsMessageModule