local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Number = LuauPolyfillModule.Number
local Object = LuauPolyfillModule.Object
local ChalkLuaModule = require(Parent1.ChalkLua)
local _ = require(Parent.types)

local function noColor(p1)
	return p1
end

local config = {
	aAnnotation = "Expected",
	aIndicator = "-",
	bAnnotation = "Received",
	bIndicator = "+",
	commonIndicator = " ",
	contextLines = 5,
	emptyFirstOrLastLinePlaceholder = "",
	expand = true,
	includeChangeCounts = false,
	omitAnnotationLines = false,
	aColor = ChalkLuaModule.green,
	bColor = ChalkLuaModule.red,
	changeColor = ChalkLuaModule.inverse,
	changeLineTrailingSpaceColor = noColor,
	commonColor = ChalkLuaModule.dim,
	commonLineTrailingSpaceColor = noColor,
	compareKeys = Object.None,
	patchColor = ChalkLuaModule.yellow
}

local function _(p1)
	-- upvalues: config (copy)
	return if p1 and typeof(p1) == "function" then p1 else config.compareKeys
end

local _ = function(p1: number): number
	-- upvalues: Number (copy)
	return if typeof(p1) == "number" and Number.isSafeInteger(p1) and p1 >= 0 then p1 else 5
end

return {
	noColor = noColor,
	normalizeDiffOptions = function(p1)
		-- upvalues: Object (copy), config (copy), Number (copy)
		local T = if p1 then p1 else {}
		local CompareKeys = T.compareKeys
		local CompareKeys1 = if CompareKeys and typeof(CompareKeys) == "function" then CompareKeys else config.compareKeys
		local ContextLines: number = T.contextLines
		
		return (Object.assign({}, config, T, {
			compareKeys = CompareKeys1,
			contextLines = if typeof(ContextLines) == "number" and Number.isSafeInteger(ContextLines) and ContextLines >= 0 then ContextLines else 5
		}))
	end
}