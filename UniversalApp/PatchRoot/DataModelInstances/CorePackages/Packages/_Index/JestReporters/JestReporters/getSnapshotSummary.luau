local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local ChalkLuaModule = require(Parent1.ChalkLua)
local _ = require(Parent1.JestTestResult)
local _ = require(Parent1.JestTypes)
local PluralizeFunction = require(Parent1.JestUtil).pluralize
local FormatTestPathFunction = require(Parent.utils).formatTestPath

local function v8(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.red(...))
end

local function v9(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.yellow(...))
end

local function v10(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.green(...))
end

local DimFunction = ChalkLuaModule.dim

local function v11(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.green(...))
end

local BoldFunction = ChalkLuaModule.bold

local function v12(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.bold(ChalkLuaModule.green(...))
end

return {
	default = function(p1, p2, Text)
		-- upvalues: BoldFunction (copy), Boolean (copy), v10 (copy), PluralizeFunction (copy), v8 (copy), DimFunction (copy), v12 (copy), v11 (copy), v9 (copy), FormatTestPathFunction (copy), Array (copy)
		local List = {}
		table.insert(List, BoldFunction("Snapshot Summary"))
		
		if Boolean.toJSBoolean(p1.added) then
			table.insert(List, v10(" › " .. PluralizeFunction("snapshot", p1.added) .. " written ") .. "from " .. PluralizeFunction("test suite", p1.filesAdded) .. ".")
		end
		if Boolean.toJSBoolean(p1.unmatched) then
			table.insert(List, v8(" › " .. PluralizeFunction("snapshot", p1.unmatched) .. " failed") .. " from " .. PluralizeFunction("test suite", p1.filesUnmatched) .. ". " .. DimFunction("Inspect your code changes or " .. Text .. " to update them."))
		end
		if Boolean.toJSBoolean(p1.updated) then
			table.insert(List, v12(" › " .. PluralizeFunction("snapshot", p1.updated) .. " updated ") .. "from " .. PluralizeFunction("test suite", p1.filesUpdated) .. ".")
		end
		if Boolean.toJSBoolean(p1.filesRemoved) then
			if p1.didUpdate then
				table.insert(List, v11(" › " .. PluralizeFunction("snapshot file", p1.filesRemoved) .. " removed ") .. "from " .. PluralizeFunction("test suite", p1.filesRemoved) .. ".")
			else
				table.insert(List, v9(" › " .. PluralizeFunction("snapshot file", p1.filesRemoved) .. " obsolete ") .. "from " .. PluralizeFunction("test suite", p1.filesRemoved) .. ". " .. DimFunction("To remove " .. (if p1.filesRemoved == 1 then "it" else "them all") .. ", " .. Text .. "."))
			end
		end
		if p1.filesRemovedList and #p1.filesRemovedList > 0 then
			local Packed = table.pack(table.unpack(p1.filesRemovedList, 2))
			table.insert(List, "  " .. " ↳ " .. " " .. " • " .. FormatTestPathFunction(p2, p1.filesRemovedList[1]))
			Array.forEach(Packed, function(p3)
				-- upvalues: List (copy), FormatTestPathFunction (upval), p2 (copy)
				table.insert(List, "    " .. " • " .. FormatTestPathFunction(p2, p3))
			end)
		end
		if Boolean.toJSBoolean(p1.unchecked) then
			if p1.didUpdate then
				table.insert(List, v11(" › " .. PluralizeFunction("snapshot", p1.unchecked) .. " removed ") .. "from " .. PluralizeFunction("test suite", #p1.uncheckedKeysByFile) .. ".")
			else
				table.insert(List, v9(" › " .. PluralizeFunction("snapshot", p1.unchecked) .. " obsolete ") .. "from " .. PluralizeFunction("test suite", #p1.uncheckedKeysByFile) .. ". " .. DimFunction("To remove " .. (if p1.unchecked == 1 then "it" else "them all") .. ", " .. Text .. "."))
			end
		end
		Array.forEach(p1.uncheckedKeysByFile, function(p3)
			-- upvalues: List (copy), FormatTestPathFunction (upval), p2 (copy), Array (upval)
			table.insert(List, "  " .. " ↳ " .. FormatTestPathFunction(p2, p3.filePath))
			Array.forEach(p3.keys, function(Text)
				-- upvalues: List (upval)
				table.insert(List, "    " .. " • " .. Text)
			end)
		end)
		
		return List
	end
}