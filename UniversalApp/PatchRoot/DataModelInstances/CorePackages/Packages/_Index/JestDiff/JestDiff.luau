local v1 = script
local Parent = v1.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Object = LuauPolyfillModule.Object
local String = LuauPolyfillModule.String
local SymbolModule = require(Parent.Symbol)
local PrettyFormatModule = require(Parent.PrettyFormat)
local FormatFunction = PrettyFormatModule.format
local _ = require(v1.PrettyFormat)
local ChalkLuaModule = require(Parent.ChalkLua)
local GetTypeFunction = require(Parent.JestGetType).getType
local CleanupSemanticModule = require(v1.CleanupSemantic)
local DIFFDELETE = CleanupSemanticModule.DIFF_DELETE
local DIFFEQUAL = CleanupSemanticModule.DIFF_EQUAL
local DIFFINSERT = CleanupSemanticModule.DIFF_INSERT
local Diff = CleanupSemanticModule.Diff
local NormalizeDiffOptionsFunction = require(v1.NormalizeDiffOptions).normalizeDiffOptions
local DiffLinesRaw = require(v1.DiffLines).diffLinesRaw
local DiffLinesUnifiedFunction = require(v1.DiffLines).diffLinesUnified
local DiffLinesUnified2Function = require(v1.DiffLines).diffLinesUnified2
local DiffStringsRaw = require(v1.PrintDiffs).diffStringsRaw
local DiffStringsUnified = require(v1.PrintDiffs).diffStringsUnified
local _ = require(v1.types)
local NODIFFMESSAGE = require(v1.Constants).NO_DIFF_MESSAGE
local SIMILARMESSAGE = require(v1.Constants).SIMILAR_MESSAGE
local Callback = nil
local Callback2 = nil
local Callback3 = nil
local Callback1 = nil

local function getCommonMessage(NODIFFMESSAGE, p1)
	-- upvalues: NormalizeDiffOptionsFunction (copy)
	return NormalizeDiffOptionsFunction(p1).commonColor(NODIFFMESSAGE)
end

local Plugins = PrettyFormatModule.plugins
local Plugins1 = { Plugins.AsymmetricMatcher, Plugins.RobloxInstance }
local config = { plugins = Plugins1 }
local config1 = { callToJSON = false, maxDepth = 10, plugins = Plugins1 }

local function diff(Text: string, Text1: string, p1)
	-- upvalues: Object (copy), getCommonMessage (copy), NODIFFMESSAGE (copy), GetTypeFunction (copy), SymbolModule (copy), ChalkLuaModule (copy), DiffLinesUnifiedFunction (copy), Callback (ref), Callback2 (ref)
	if Object.is(Text, Text1) then
		return getCommonMessage(NODIFFMESSAGE, p1)
	end
	local Type = GetTypeFunction(Text)
	local ExpectedType = Type
	local IsString = false
	
	if Type == "table" and GetTypeFunction(Text.asymmetricMatch) == "function" then
		if Text["$$typeof"] ~= SymbolModule.for_("jest.asymmetricMatcher") then
			return nil
		end
		if typeof(Text.getExpectedType) ~= "function" then
			return nil
		end
		ExpectedType = Text:getExpectedType()
		IsString = ExpectedType == "string"
	end
	return if ExpectedType == GetTypeFunction(Text1) then if IsString then nil elseif Type == "string" then DiffLinesUnifiedFunction(string.split(Text, "\n"), string.split(Text1, "\n"), p1) elseif Type == "boolean" or Type == "number" then Callback(Text, Text1, p1) else Callback2(Text, Text1, p1) else string.format("  Comparing two different types of values. Expected %s but received %s.", ChalkLuaModule.green(ExpectedType), ChalkLuaModule.red(GetTypeFunction(Text1)))
end

Callback = function(p1, p2, p3)
	-- upvalues: FormatFunction (copy), config (copy), getCommonMessage (copy), NODIFFMESSAGE (copy), DiffLinesUnifiedFunction (copy)
	local FormatResult: string = FormatFunction(p1, config)
	local FormatResult1: string = FormatFunction(p2, config)
	
	return if FormatResult == FormatResult1 then getCommonMessage(NODIFFMESSAGE, p3) else DiffLinesUnifiedFunction(string.split(FormatResult, "\n"), string.split(FormatResult1, "\n"), p3)
end

Callback2 = function(p1, p2, p3)
	-- upvalues: Callback3 (ref), config (copy), Callback1 (ref), NODIFFMESSAGE (copy), NormalizeDiffOptionsFunction (copy), config1 (copy), SIMILARMESSAGE (copy)
	local v2 = nil
	local Flag = false
	local Success, _ = pcall(function()
		-- upvalues: Callback3 (upval), config (upval), p3 (copy), v2 (ref), Callback1 (upval), p1 (copy), p2 (copy)
		v2 = Callback1(p1, p2, Callback3(config, p3), p3)
	end)
	
	if not Success then
		Flag = true
	end
	local CommonColorResult = NormalizeDiffOptionsFunction(p3).commonColor(NODIFFMESSAGE)
	
	if v2 == nil or v2 == CommonColorResult then
		v2 = Callback1(p1, p2, Callback3(config1, p3), p3)
		
		if v2 ~= CommonColorResult and not Flag then
			v2 = NormalizeDiffOptionsFunction(p3).commonColor(SIMILARMESSAGE) .. "\n\n" .. v2
		end
	end
	return v2
end

Callback3 = function(p1, p2)
	-- upvalues: NormalizeDiffOptionsFunction (copy), Object (copy)
	return Object.assign({}, p1, {
		compareKeys = NormalizeDiffOptionsFunction(p2).compareKeys
	})
end

Callback1 = function(p1, p2, p3, p4)
	-- upvalues: Object (copy), FormatFunction (copy), getCommonMessage (copy), NODIFFMESSAGE (copy), DiffLinesUnified2Function (copy), String (copy)
	local AssignResult = Object.assign({}, p3, { indent = 0 })
	local FormatResult = FormatFunction(p1, AssignResult)
	local FormatResult1 = FormatFunction(p2, AssignResult)
	
	return if FormatResult == FormatResult1 then getCommonMessage(NODIFFMESSAGE, p4) else DiffLinesUnified2Function(String.split(FormatFunction(p1, p3), "\n"), String.split(FormatFunction(p2, p3), "\n"), String.split(FormatResult, "\n"), String.split(FormatResult1, "\n"), p4)
end

return {
	diffLinesRaw = DiffLinesRaw,
	diffLinesUnified = DiffLinesUnifiedFunction,
	diffLinesUnified2 = DiffLinesUnified2Function,
	diffStringsRaw = DiffStringsRaw,
	diffStringsUnified = DiffStringsUnified,
	DIFF_DELETE = DIFFDELETE,
	DIFF_EQUAL = DIFFEQUAL,
	DIFF_INSERT = DIFFINSERT,
	Diff = Diff,
	diff = diff
}