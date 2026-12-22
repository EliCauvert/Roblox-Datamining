local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local InputHandlersModule = require(Parent.InputHandlers)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local ProtoVariableMapperModule = require(SduiBuilder.ProtoVariableMapper)
local SplitDottedPathModule = require(SduiBuilder.splitDottedPath)
local Callback1 = nil
local Callback = nil

local function resolveTokenValueToNumber(Tokens, Text: string)
	-- upvalues: SplitDottedPathModule (copy)
	local IsSegmentMatch = string.sub(Text, 1, 1) == "-"
	local Segment: string = if IsSegmentMatch then string.sub(Text, 2) else Text
	local Tokens1 = Tokens
	local SplitDottedPathModuleResult = SplitDottedPathModule(Segment)
	local CountSplitDottedPathModuleResult = #SplitDottedPathModuleResult
	
	for i, value in SplitDottedPathModuleResult do
		local Token = Tokens1[value]
		
		if i ~= CountSplitDottedPathModuleResult and typeof(Token) ~= "table" then
			error(`Token path {Segment} invalid`)
		end
		Tokens1 = Tokens1[value]
	end
	if typeof(Tokens1) ~= "number" then
		error(`Token path {Segment} did not resolve to a number: {Text}`)
	end
	return if IsSegmentMatch then Tokens1 * -1 else Tokens1
end

local function getTokenOrNumber(p1, p2, p3)
	-- upvalues: GetStoreModule (copy), resolveTokenValueToNumber (copy)
	local Number: number? = tonumber(p1)
	
	if Number then
		return if p3 then Number * GetStoreModule().getTokens(p2).Config.UI.Scale else Number
	elseif typeof(p1) ~= "string" then
		error("Expected number or token string, got " .. typeof(p1))
		
		return
	else
		local Success, Result = pcall(function()
			-- upvalues: resolveTokenValueToNumber (upval), GetStoreModule (upval), p2 (copy), p1 (copy)
			return (resolveTokenValueToNumber(GetStoreModule().getTokens(p2), p1))
		end)
		
		if Success and Result then
			return Result
		else
			error(if typeof(Result) == "string" then Result else nil)
		end
	end
end

local function ParseUDim2(Text, p1, p2)
	-- upvalues: getTokenOrNumber (copy)
	local Success, Result = pcall(function(): UDim2?
		-- upvalues: Text (copy), getTokenOrNumber (upval), p1 (copy), p2 (copy)
		local Parts = string.split(Text, ",")
		
		if #Parts == 4 then
			return UDim2.new(tonumber(Parts[1]) or 0, getTokenOrNumber(Parts[2], p1, p2), tonumber(Parts[3]) or 0, (getTokenOrNumber(Parts[4], p1, p2)))
		else
			error("Not enough components in string to parse UDim2")
		end
	end)
	
	if Success and Result then
		return Result
	else
		error(if typeof(Result) == "string" then Result else nil)
	end
end

local function ParseUDim(Text, p1, p2)
	-- upvalues: getTokenOrNumber (copy)
	local Success, Result = pcall(function(): UDim?
		-- upvalues: Text (copy), getTokenOrNumber (upval), p1 (copy), p2 (copy)
		local Parts = string.split(Text, ",")
		
		if #Parts == 2 then
			return UDim.new(tonumber(Parts[1]) or 0, (getTokenOrNumber(Parts[2], p1, p2)))
		else
			error("Not enough components in string to parse UDim")
		end
	end)
	
	if Success and Result then
		return Result
	else
		error(if typeof(Result) == "string" then Result else nil)
	end
end

local function parseNumber(p1, p2, p3)
	-- upvalues: GetStoreModule (copy)
	local Success, Result = pcall(function(): number
		-- upvalues: p1 (copy)
		return (tonumber(p1))
	end)
	
	if Success and Result then
		return if p3 then Result * GetStoreModule().getTokens(p2).Config.UI.Scale else Result
	else
		error(if typeof(Result) == "string" then Result else nil)
	end
end

local function isStructEnvelope(List): boolean
	local Fields = List.fields
	
	if typeof(Fields) ~= "table" then
		return false
	end
	for i in List do
		if i ~= "fields" then
			return false
		end
	end
	local Flag = false
	
	for _, field in Fields do
		if typeof(field) ~= "table" then
			return false
		end
		local Kind = field.kind
		
		if typeof(Kind) == "table" and typeof(Kind.type) == "string" then
			Flag = true
		end
	end
	if Flag then
		return true
	end
	for _ in Fields do
		return false
	end
	return true
end

local function parseStruct(List)
	-- upvalues: isStructEnvelope (copy), Callback (ref), ProtoVariableMapperModule (copy), parseStruct (copy)
	if typeof(List) ~= "table" then
		return List
	end
	if isStructEnvelope(List) then
		return Callback(List)
	end
	local MapPropNameFunction = ProtoVariableMapperModule.mapPropName
	local t = {}
	
	for i, value in List do
		t[typeof(i) == "string" and MapPropNameFunction(i) or i] = if typeof(value) == "table" then parseStruct(value) else value
	end
	return t
end

local function unwrapStructList(p1)
	-- upvalues: Callback1 (ref)
	local t = {}
	local Values = if typeof(p1) == "table" then p1.values else nil
	
	if typeof(Values) ~= "table" then
		return t
	end
	for i, value in Values do
		local CallbackResult = Callback1(value)
		
		if CallbackResult ~= nil then
			t[i] = CallbackResult
		end
	end
	return t
end

Callback1 = function(p2)
	-- upvalues: parseStruct (copy), unwrapStructList (copy)
	if typeof(p2) == "table" then
		local Kind = p2.kind
		
		return if typeof(Kind) == "table" and typeof(Kind.type) == "string" then if Kind.type == "null_value" then nil elseif Kind.type == "struct_value" then parseStruct(Kind.value) elseif Kind.type == "list_value" then unwrapStructList(Kind.value) else Kind.value else parseStruct(p2)
	else
		return p2
	end
end

Callback = function(p2)
	-- upvalues: ProtoVariableMapperModule (copy), Callback1 (ref)
	local MapPropNameFunction = ProtoVariableMapperModule.mapPropName
	local t = {}
	
	for i, field in p2.fields do
		local MapPropNameResult = typeof(i) == "string" and MapPropNameFunction(i) or i
		local CallbackResult = Callback1(field)
		
		if CallbackResult ~= nil then
			t[MapPropNameResult] = CallbackResult
		end
	end
	return t
end

local config = {
	startOpacity = 0,
	endOpacity = 1,
	degree = 270,
	startColor = Color3.new(0, 0, 0),
	endColor = Color3.new(0, 0, 0)
}

local function parseColor3(EndColor)
	if typeof(EndColor) == "Color3" then
		return EndColor
	elseif typeof(EndColor) == "string" then
		local Success, Result = pcall(function(): Color3
			-- upvalues: EndColor (copy)
			return Color3.fromHex(EndColor)
		end)
		
		return if Success then Result else nil
	elseif typeof(EndColor) == "table" and typeof(EndColor.Color3) == "Color3" then
		return EndColor.Color3
	else
		error(`Could not resolve Color3 from input: {EndColor}`)
	end
end

return {
	applyTokenScaling = function(p3, p4)
		return p3 * p4.Config.UI.Scale
	end,
	resolveTokenValueToNumber = resolveTokenValueToNumber,
	parseUDim = ParseUDim,
	parseUDim2 = ParseUDim2,
	parseUiScaledNumber = function(p3, p4)
		-- upvalues: parseNumber (copy)
		return parseNumber(p3, p4, true)
	end,
	parseUiScaledUDim = function(p3, p4)
		-- upvalues: ParseUDim (copy)
		return ParseUDim(p3, p4, true)
	end,
	parseUiScaledUDim2 = function(p3, p4)
		-- upvalues: ParseUDim2 (copy)
		return ParseUDim2(p3, p4, true)
	end,
	parseStruct = parseStruct,
	parseArrayOfStruct = function(List)
		-- upvalues: parseStruct (copy)
		if typeof(List) ~= "table" then
			return List
		end
		local t = {}
		
		for i, value in List do
			t[i] = parseStruct(value)
		end
		return t
	end,
	parsePymkItems = require(SduiBuilder.PropBuilder.parsePymkItems),
	parseStringArray = function(p3)
		return if typeof(p3) == "table" then p3.items or p3 else nil
	end,
	parseToString = function(p3)
		return if p3 == nil then nil else tostring(p3)
	end,
	parseColor3 = parseColor3,
	parseGradient = function(p3)
		-- upvalues: parseStruct (copy), config (copy), parseColor3 (copy)
		local ParseStructResult = parseStruct(p3)
		
		if typeof(ParseStructResult) ~= "table" then
			error(`Could not resolve gradient from input: {p3}`)
		end
		local StartColor = if ParseStructResult.startColor == nil then config.startColor else parseColor3(ParseStructResult.startColor)
		local EndColor = if ParseStructResult.endColor == nil then config.endColor else parseColor3(ParseStructResult.endColor)
		
		if StartColor == nil or EndColor == nil then
			error(`Could not resolve gradient colors from input: {p3}`)
		end
		if ParseStructResult.startOpacity ~= nil and typeof(ParseStructResult.startOpacity) ~= "number" then
			error(`Could not resolve gradient startOpacity from input: {p3}`)
		end
		if ParseStructResult.endOpacity ~= nil and typeof(ParseStructResult.endOpacity) ~= "number" then
			error(`Could not resolve gradient endOpacity from input: {p3}`)
		end
		if ParseStructResult.degree ~= nil and typeof(ParseStructResult.degree) ~= "number" then
			error(`Could not resolve gradient degree from input: {p3}`)
		end
		return {
			startColor = StartColor,
			endColor = EndColor,
			startOpacity = if ParseStructResult.startOpacity == nil then config.startOpacity else ParseStructResult.startOpacity,
			endOpacity = if ParseStructResult.endOpacity == nil then config.endOpacity else ParseStructResult.endOpacity,
			degree = if ParseStructResult.degree == nil then config.degree else ParseStructResult.degree
		}
	end,
	parseColorPropLegacy = function(p3)
		return if typeof(p3) == "string" then Color3.fromHex(p3) else p3
	end,
	parseFocusNavActions = function(p3)
		-- upvalues: InputHandlersModule (copy)
		if typeof(p3) ~= "table" then
			return nil
		end
		local Keys = {}
		
		if typeof(p3.keys) == "table" then
			for i, key in p3.keys do
				if typeof(key) == "EnumItem" and typeof(i) == "string" then
					Keys[key] = i
				end
			end
		end
		local Events = {}
		
		if typeof(p3.events) == "table" then
			for i1, event in p3.events do
				if typeof(i1) == "string" and typeof(event) == "function" then
					Events[i1] = { handler = InputHandlersModule.onRelease(event) }
				end
			end
		end
		return { keys = Keys, events = Events }
	end
}