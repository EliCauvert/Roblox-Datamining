local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local Console = LuauPolyfillModule.console
local LuauRegExpModule = require(Parent.LuauRegExp)
local GetNodeTestIdFunction = require(script.Parent["get-node-test-id"]).getNodeTestId
local _ = require(script.Parent.types.suggestions)
local GetNodeTextFunction = require(script.Parent["get-node-text"]).getNodeText
local GetConfigFunction = require(script.Parent.config).getConfig
local DefaultNormalizer = require(script.Parent.matches).getDefaultNormalizer()

local function _(Text: string): string
	return (Text:gsub("([\\%.%*%+\\%-%?%^%${}%(%)|%[%]])", "\\%1"))
end

local _ = function(Text: string)
	-- upvalues: LuauRegExpModule (copy)
	return LuauRegExpModule((Text:lower():gsub("([\\%.%*%+\\%-%?%^%${}%(%)|%[%]])", "\\%1")))
end

local function makeSuggestion(QueryName, _, Text: string, p1)
	-- upvalues: Array (copy), LuauRegExpModule (copy), Boolean (copy), Object (copy), Console (copy)
	local Variant = p1.variant
	local Name: string = p1.name
	local t = {}
	local QueryArgs = {
		if Array.includes({ "Role", "TestId" }, QueryName) then Text else LuauRegExpModule((Text:lower():gsub("([\\%.%*%+\\%-%?%^%${}%(%)|%[%]])", "\\%1")))
	}
	
	if Boolean.toJSBoolean(Name) then
		t.name = LuauRegExpModule((Name:lower():gsub("([\\%.%*%+\\%-%?%^%${}%(%)|%[%]])", "\\%1")))
	end
	if #Object.keys(t) > 0 then
		table.insert(QueryArgs, t)
	end
	local Text1: string = ("%sBy%s"):format(Variant, QueryName)
	
	return {
		warning = "",
		queryName = QueryName,
		queryMethod = Text1,
		queryArgs = QueryArgs,
		variant = Variant,
		toString = function(): string
			-- upvalues: Boolean (upval), Console (upval), QueryArgs (copy), Array (upval), Object (upval), Text1 (copy)
			if Boolean.toJSBoolean("") then
				Console.warn("")
			end
			local Unpacked, Unpacked2 = table.unpack(QueryArgs, 1, 2)
			
			if typeof(Unpacked) == "string" then
				Unpacked = ("'%s'"):format(Unpacked)
			end
			return ("%s(%s%s)"):format(Text1, tostring(Unpacked), (tostring(if Unpacked2 == nil then "" else (", { %s }"):format(Array.join(Array.map(Object.entries(Unpacked2), function(p2): string
				local Unpacked, Unpacked2 = table.unpack(p2, 1, 2)
				
				return ("%s: %s"):format(tostring(Unpacked), (tostring(Unpacked2)))
			end), ", ")))))
		end
	}
end

local _ = function(Text: string, Text1: string, p2): boolean
	-- upvalues: Boolean (copy)
	local Inverted = nil
	if Boolean.toJSBoolean(p2) then
		Inverted = not Boolean.toJSBoolean(Text1)
		
		if not Inverted then
			return Text1:lower() == Text:lower()
		end
	else
		Inverted = false
	end
	return Inverted
end

return {
	getSuggestedQuery = function(TextBox, p2, Text: string)
		-- upvalues: Array (copy), GetConfigFunction (copy), Boolean (copy), makeSuggestion (copy), DefaultNormalizer (copy), GetNodeTextFunction (copy), GetNodeTestIdFunction (copy)
		local Get = if p2 == nil then "get" else p2
		
		if Array.includes(GetConfigFunction().defaultIgnore, TextBox.ClassName) then
			return nil
		end
		local Success, Result = pcall(function()
			-- upvalues: TextBox (copy)
			return TextBox.PlaceholderText
		end)
		
		if Success and (if Boolean.toJSBoolean(Result) then not Boolean.toJSBoolean(Text) or Text:lower() == ("PlaceholderText"):lower() else false) then
			return (makeSuggestion("PlaceholderText", TextBox, Result, { variant = Get }))
		end
		local DefaultNormalizerResult = DefaultNormalizer(GetNodeTextFunction(TextBox))
		
		if if Boolean.toJSBoolean(DefaultNormalizerResult) then not Boolean.toJSBoolean(Text) or Text:lower() == ("Text"):lower() else false then
			return (makeSuggestion("Text", TextBox, DefaultNormalizerResult, { variant = Get }))
		end
		local Success1, Result1 = pcall(function()
			-- upvalues: TextBox (copy)
			return TextBox.Text
		end)
		
		if Success1 and (if Boolean.toJSBoolean(Result1) then not Boolean.toJSBoolean(Text) or Text:lower() == ("DisplayValue"):lower() else false) then
			return (makeSuggestion("DisplayValue", TextBox, DefaultNormalizer(Result1), { variant = Get }))
		end
		local NodeTestId = GetNodeTestIdFunction(TextBox)
		
		if NodeTestId and (if Boolean.toJSBoolean(NodeTestId) then not Boolean.toJSBoolean(Text) or Text:lower() == ("TestId"):lower() else false) then
			return (makeSuggestion("TestId", TextBox, NodeTestId, { variant = Get }))
		else
			return nil
		end
	end
}