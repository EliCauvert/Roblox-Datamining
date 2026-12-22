local v1 = script
local Parent = v1.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ErrorFunction = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local ExtendsFunction = LuauPolyfillModule.extends
local IsNaNFunction = LuauPolyfillModule.Number.isNaN
local CollectionsModule = require(v1.Collections)
local PrintTableEntriesFunction = CollectionsModule.printTableEntries
local PrintMapEntriesFunction = CollectionsModule.printMapEntries
local PrintListItemsFunction = CollectionsModule.printListItems
local AsymmetricMatcherModule = require(v1.plugins.AsymmetricMatcher)
local ConvertAnsiModule = require(v1.plugins.ConvertAnsi)
local RobloxInstanceModule = require(v1.plugins.RobloxInstance)
local ReactElementModule = require(v1.plugins.ReactElement)
local ReactTestComponentModule = require(v1.plugins.ReactTestComponent)
local RedactStackTracesModule = require(v1.plugins.RedactStackTraces)
local JestGetTypeModule = require(Parent.JestGetType)
local GetTypeFunction = JestGetTypeModule.getType
local IsRobloxBuiltinFunction = JestGetTypeModule.isRobloxBuiltin
local _ = require(v1.Types)
local PrettyFormatPluginError = ExtendsFunction(ErrorFunction, "PrettyFormatPluginError", function(p1, Message)
	p1.name = "PrettyFormatPluginError"
	p1.message = Message
end)
local Callback = nil
local Callback1 = nil

local function _(p1): string
	-- upvalues: IsNaNFunction (copy)
	return if IsNaNFunction(p1) then "nan" else tostring(p1)
end

local _ = function(p1, p2): string
	if not p2 then
		return "[Function]"
	end
	local DebugInfo = debug.info(p1, "n")
	
	if DebugInfo == nil or DebugInfo == "" then
		DebugInfo = "anonymous"
	end
	return "[Function " .. DebugInfo .. "]"
end

local _ = function(p1): string
	return (tostring(p1))
end

local _ = function(p1): string
	return "[" .. tostring(p1) .. "]"
end

local function printBasicValue(Text, PrintFunctionName, EscapeRegex, EscapeString)
	-- upvalues: GetTypeFunction (copy), IsNaNFunction (copy), IsRobloxBuiltinFunction (copy)
	local Type = GetTypeFunction(Text)
	
	if Type == "boolean" or Type == "nil" then
		return (tostring(Text))
	end
	if Type == "number" then
		return if IsNaNFunction(Text) then "nan" else tostring(Text)
	end
	if Type ~= "string" then
		if Type == "function" then
			if not PrintFunctionName then
				return "[Function]"
			end
			local DebugInfo = debug.info(Text, "n")
			
			if DebugInfo == nil or DebugInfo == "" then
				DebugInfo = "anonymous"
			end
			return "[Function " .. DebugInfo .. "]"
		elseif Type == "symbol" then
			return (tostring(Text))
		elseif Type == "DateTime" then
			return string.sub(Text:ToIsoDate(), 1, -2) .. "." .. string.format("%03d", Text:ToUniversalTime().Millisecond) .. "Z"
		elseif Type == "error" then
			return "[" .. tostring(Text) .. "]"
		elseif Type ~= "regexp" then
			return if Type == "Instance" then Text.ClassName elseif IsRobloxBuiltinFunction(Text) then string.format("%s(%s)", Type, (tostring(Text))) elseif Type == "userdata" then tostring(Text) else nil
		else
			Text = tostring(Text)
			
			if EscapeRegex then
				Text = Text:gsub("[\\%^%$%*%+%?%.%(%)|%[%]{}]", "\\%1")
				
				return Text
			else
				return Text
			end
		end
	elseif EscapeString then
		Text = Text:gsub("\\", "\\\\"):gsub("\"", "\\\"")
		
		return "\"" .. Text .. "\""
	else
		return "\"" .. Text .. "\""
	end
end

local _ = function(List): boolean
	if type(List) ~= "table" then
		return false
	elseif #List > 0 then
		return true
	else
		for _, _ in pairs(List) do
			return false
		end
		return true
	end
end

local function printComplexValue(Value, p1, p2, p3: number, List, p4)
	-- upvalues: Callback (ref), GetTypeFunction (copy), PrintListItemsFunction (copy), PrintMapEntriesFunction (copy), PrintTableEntriesFunction (copy)
	if table.find(List, Value) ~= nil then
		return "[Circular]"
	end
	local List1 = { unpack(List) }
	table.insert(List1, Value)
	local v2 = p3 + 1
	local IsMaxDepthBelow = p1.maxDepth < v2
	local Min = p1.min
	
	if p1.callToJSON and not IsMaxDepthBelow and Value.toJSON and typeof(Value.toJSON) == "function" and not p4 then
		return Callback(Value.toJSON(), p1, p2, v2, List1, true)
	end
	if IsMaxDepthBelow then
		return if GetTypeFunction(Value) == "set" then "[Set]" else "[Table]"
	end
	local Table1: string = if not Min then if p1.printBasicPrototype then "Table " else "" else ""
	local Flag = nil
	
	if type(Value) == "table" then
		if #Value > 0 then
			Flag = true
		else
			Flag = true
			
			for _, _ in pairs(Value) do
				Flag = false
				break
			end
		end
	else
		Flag = false
	end
	return if Flag then Table1 .. "{" .. PrintListItemsFunction(Value, p1, p2, v2, List1, Callback) .. "}" elseif GetTypeFunction(Value) == "set" then if IsMaxDepthBelow then "[Set]" else "Set {" .. PrintListItemsFunction(Value._array, p1, p2, v2, List1, Callback) .. "}" elseif GetTypeFunction(Value) == "map" then if IsMaxDepthBelow then "[Map]" else "Map {" .. PrintMapEntriesFunction(Value._map, p1, p2, v2, List1, Callback) .. "}" else Table1 .. "{" .. PrintTableEntriesFunction(Value, p1, p2, v2, List1, Callback) .. "}"
end

local _ = function(p5): boolean
	return p5.serialize ~= nil
end

function printPlugin(p5, p6, p7, p8, p9, p10)
	-- upvalues: Callback (ref), PrettyFormatPluginError (copy), ErrorFunction (copy)
	local SerializeResult = nil
	local Success, Result = pcall(function()
		-- upvalues: p5 (copy), SerializeResult (ref), p6 (copy), p7 (copy), p8 (copy), p9 (copy), p10 (copy), Callback (upval)
		if p5.serialize ~= nil then
			SerializeResult = p5.serialize(p6, p7, p8, p9, p10, Callback)
			
			return
		else
			SerializeResult = p5.print(p6, function(p11)
				-- upvalues: Callback (upval), p7 (upval), p8 (upval), p9 (upval), p10 (upval)
				return Callback(p11, p7, p8, p9, p10)
			end, function(Text: string): string
				-- upvalues: p8 (upval), p7 (upval)
				local Text1 = p8 .. p7.indent
				
				return Text1 .. Text:gsub("\n", "\n" .. Text1)
			end, {
				edgeSpacing = p7.spacingOuter,
				min = p7.min,
				spacing = p7.spacingInner
			}, p7.colors)
		end
	end)
	
	if not Success then
		if typeof(Result) == "table" and Result.name == "PrettyFormatPluginError" then
			error(Result)
		end
		error(PrettyFormatPluginError(Result))
	end
	if typeof(SerializeResult) ~= "string" then
		error(ErrorFunction(string.format("pretty-format: Plugin must return type \"string\" but instead returned \"%s\".", (typeof(SerializeResult)))))
	end
	return SerializeResult
end

local function findPlugin(Plugins, p5)
	-- upvalues: PrettyFormatPluginError (copy)
	for _, _plugin in ipairs(Plugins) do
		local Success, Result = pcall(_plugin.test, p5)
		
		if not Success then
			error(PrettyFormatPluginError(Result))
		elseif Result then
			return _plugin
		end
	end
	return nil
end

Callback = function(JSON, p6, p7, p8, p9, p10)
	-- upvalues: findPlugin (copy), printBasicValue (copy), printComplexValue (copy)
	local Plugin = findPlugin(p6.plugins, JSON)
	
	if Plugin == nil then
		local PrintBasicValueResult = printBasicValue(JSON, p6.printFunctionName, p6.escapeRegex, p6.escapeString)
		
		return if PrintBasicValueResult == nil then printComplexValue(JSON, p6, p7, p8, p9, p10) else PrintBasicValueResult
	else
		return printPlugin(Plugin, JSON, p6, p7, p8, p9)
	end
end

local config = {
	callToJSON = true,
	escapeRegex = false,
	escapeString = true,
	highlight = false,
	indent = 2,
	maxDepth = 1e999,
	maxWidth = 1e999,
	min = false,
	printBasicPrototype = true,
	printInstanceDefaults = true,
	printInstanceTags = false,
	printFunctionName = true,
	redactStackTracesInStrings = false,
	theme = nil,
	useStyledProperties = false,
	compareKeys = Object.None,
	plugins = {}
}

local function validateOptions(List)
	-- upvalues: config (copy), ErrorFunction (copy)
	for i, _ in pairs(List) do
		if config[i] == nil then
			error(ErrorFunction(string.format("pretty-format: Unknown option \"%s\".", (tostring(i)))))
		end
	end
	if List.min and List.indent ~= nil and List.indent ~= 0 then
		error(ErrorFunction("pretty-format: Options \"min\" and \"indent\" cannot be used together."))
	end
end

local _ = function(p6, p7)
	-- upvalues: config (copy)
	return if p6 and p6[p7] ~= nil then p6[p7] else config[p7]
end

local _ = function(p6)
	-- upvalues: config (copy), Callback1 (ref)
	return if p6 and p6.min then "" else Callback1(if p6 and p6.indent ~= nil then p6.indent else config.indent)
end

local _ = function(p6): string
	return if p6 and p6.min then " " else "\n"
end

local _ = function(p6): string
	return if p6 and p6.min then "" else "\n"
end

local function getConfig(p6)
	-- upvalues: config (copy), Callback1 (ref)
	return {
		colors = nil,
		callToJSON = if p6 and p6.callToJSON ~= nil then p6.callToJSON else config.callToJSON,
		compareKeys = if p6 == nil or typeof(p6.compareKeys) ~= "function" then config.compareKeys else p6.compareKeys,
		escapeRegex = if p6 and p6.escapeRegex ~= nil then p6.escapeRegex else config.escapeRegex,
		escapeString = if p6 and p6.escapeString ~= nil then p6.escapeString else config.escapeString,
		indent = if p6 and p6.min then "" else Callback1(if p6 and p6.indent ~= nil then p6.indent else config.indent),
		maxDepth = if p6 and p6.maxDepth ~= nil then p6.maxDepth else config.maxDepth,
		maxWidth = if p6 and p6.maxWidth ~= nil then p6.maxWidth else config.maxWidth,
		min = if p6 and p6.min ~= nil then p6.min else config.min,
		plugins = if p6 and p6.plugins ~= nil then p6.plugins else config.plugins,
		printBasicPrototype = p6 == nil or p6.printBasicPrototype == nil or p6.printBasicPrototype,
		printInstanceDefaults = if p6 and p6.printInstanceDefaults ~= nil then p6.printInstanceDefaults else config.printInstanceDefaults,
		printInstanceTags = if p6 and p6.printInstanceTags ~= nil then p6.printInstanceTags else config.printInstanceTags,
		redactStackTracesInStrings = if p6 and p6.redactStackTracesInStrings ~= nil then p6.redactStackTracesInStrings else config.redactStackTracesInStrings,
		printFunctionName = if p6 and p6.printFunctionName ~= nil then p6.printFunctionName else config.printFunctionName,
		spacingInner = if p6 and p6.min then " " else "\n",
		spacingOuter = if p6 and p6.min then "" else "\n",
		useStyledProperties = if p6 and p6.useStyledProperties ~= nil then p6.useStyledProperties else config.useStyledProperties
	}
end

Callback1 = function(Count: number): string
	return string.rep(" ", Count)
end

local function format(p6, p7)
	-- upvalues: validateOptions (copy), findPlugin (copy), getConfig (copy), printBasicValue (copy), config (copy), printComplexValue (copy)
	if p7 then
		validateOptions(p7)
		
		if p7.plugins then
			local Plugin = findPlugin(p7.plugins, p6)
			
			if Plugin ~= nil then
				return printPlugin(Plugin, p6, getConfig(p7), "", 0, {})
			end
		end
	end
	local PrintBasicValueResult = printBasicValue(p6, if p7 and p7.printFunctionName ~= nil then p7.printFunctionName else config.printFunctionName, if p7 and p7.escapeRegex ~= nil then p7.escapeRegex else config.escapeRegex, if p7 and p7.escapeString ~= nil then p7.escapeString else config.escapeString)
	
	return if PrintBasicValueResult == nil then printComplexValue(p6, getConfig(p7), "", 0, {}, nil) else PrintBasicValueResult
end

local Plugins = {
	AsymmetricMatcher = AsymmetricMatcherModule,
	ConvertAnsi = ConvertAnsiModule,
	ReactElement = ReactElementModule,
	ReactTestComponent = ReactTestComponentModule,
	RobloxInstance = RobloxInstanceModule,
	RedactStackTraces = RedactStackTracesModule
}
setmetatable(Plugins, {
	__index = function(_, Text)
		-- upvalues: ErrorFunction (copy)
		error(ErrorFunction.new("Can't find pretty-format plugin: " .. Text))
	end
})

return {
	format = format,
	default = format,
	plugins = Plugins,
	DEFAULT_OPTIONS = config
}