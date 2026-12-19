local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Array = LuauPolyfillModule.Array
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTestResult)
local PluralizeFunction = require(Parent.JestUtil).pluralize

local function v6(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.red(...))
end

local function v7(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.green(...))
end

local function v8(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.green(...))
end

local function v9(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.yellow(...))
end

return {
	default = function(p1, p2)
		-- upvalues: Boolean (copy), v7 (copy), PluralizeFunction (copy), v8 (copy), v6 (copy), v9 (copy), Array (copy)
		local List = {}
		
		if Boolean.toJSBoolean(p1.added) then
			table.insert(List, v7(" › " .. PluralizeFunction("snapshot", p1.added) .. " written."))
		end
		if Boolean.toJSBoolean(p1.updated) then
			table.insert(List, v8(" › " .. PluralizeFunction("snapshot", p1.updated) .. " updated."))
		end
		if Boolean.toJSBoolean(p1.unmatched) then
			table.insert(List, v6(" › " .. PluralizeFunction("snapshot", p1.unmatched) .. " failed."))
		end
		if Boolean.toJSBoolean(p1.unchecked) then
			if p2 then
				table.insert(List, v8(" › " .. PluralizeFunction("snapshot", p1.unchecked) .. " removed."))
			else
				table.insert(List, v9(" › " .. PluralizeFunction("snapshot", p1.unchecked) .. " obsolete."))
			end
			Array.forEach(p1.uncheckedKeys, function(Text)
				-- upvalues: List (copy)
				table.insert(List, "\t" .. " • " .. Text)
			end)
		end
		if p1.fileDeleted then
			table.insert(List, v8(" › snapshot file removed."))
		end
		return List
	end
}