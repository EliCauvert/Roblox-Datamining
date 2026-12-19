local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local _ = require(Parent.JestTypes)
local DefaultFunction = require(script.Parent.getProjectDisplayName).default
local Callback = nil
local GetConfigsOfProjectsToRunModule = {
	default = function(p1, p2)
		-- upvalues: Callback (ref), Array (copy), DefaultFunction (copy)
		local CallbackResult = Callback(p2)
		
		return Array.filter(p1, function(p3)
			-- upvalues: DefaultFunction (upval), CallbackResult (copy)
			return CallbackResult((DefaultFunction(p3)))
		end)
	end
}

Callback = function(p1)
	-- upvalues: Array (copy), Boolean (copy)
	local SelectProjects = if Array.isArray(p1.selectProjects) then p1.selectProjects else {}
	local IgnoreProjects = if Array.isArray(p1.ignoreProjects) then p1.ignoreProjects else {}
	
	local function always(): boolean
		return true
	end
	
	local Callback = if #SelectProjects > 0 then function(p2)
		-- upvalues: Boolean (upval), Array (upval), SelectProjects (copy)
		return if Boolean.toJSBoolean(p2) then Array.includes(SelectProjects, p2) else p2
	end else always
	local Callback1 = if #IgnoreProjects > 0 then function(p2): boolean
		-- upvalues: Boolean (upval), Array (upval), IgnoreProjects (copy)
		return not Boolean.toJSBoolean(if Boolean.toJSBoolean(p2) then Array.includes(IgnoreProjects, p2) else p2)
	end else always
	
	return function(p2)
		-- upvalues: Boolean (upval), Callback (copy), Callback1 (copy)
		return Boolean.toJSBoolean(Callback(p2)) and Boolean.toJSBoolean(Callback1(p2))
	end
end

return GetConfigsOfProjectsToRunModule