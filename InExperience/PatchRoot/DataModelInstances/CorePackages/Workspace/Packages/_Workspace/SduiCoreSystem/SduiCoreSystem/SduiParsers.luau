-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 23.2ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local Images = require(Parent.FoundationImages).Images
local GetImageDataFunction = require(Parent.RobloxAppAssets).GetImageData
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local InputHandlersModule = require(Parent.InputHandlers)
local ExecuteActionModule = require(SduiCoreSystem.executeAction)
local _ = require(SduiCoreSystem.SduiActionType)
local SduiBuilderModule = require(SduiCoreSystem.SduiBuilder)
local SduiBuilderProcessingPhase = require(SduiCoreSystem.SduiBuilderTypes).SduiBuilderProcessingPhase
local _ = require(SduiCoreSystem.SduiComponentType)
local _ = require(SduiCoreSystem.SduiConfigTypes)
local SduiResponsiveHelpersModule = require(SduiCoreSystem.SduiResponsiveHelpers)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local SduiErrorType = SduiErrorsModule.SduiErrorType
local GetSduiComponentWrapperModule = require(SduiCoreSystem.getSduiComponentWrapper)
local GetSduiActionHandlerRegistryModule = require(SduiCoreSystem.getSduiActionHandlerRegistry)
local GetSduiTokensStoreModule = require(SduiCoreSystem.ClientBinding.getSduiTokensStore)
local _ = require(SduiCoreSystem.SduiContentTypes)
local SduiParseHelpersModule = require(SduiCoreSystem.SduiParseHelpers)
local _ = require(SduiCoreSystem.SduiFocusNavigationTypes)

local function withErrorHandling(Callback)
	-- upvalues: CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
	return function(p1, p2, p3, p4)
		-- upvalues: Callback (copy), CryoModule (upval), SduiParseHelpersModule (upval), SduiErrorType (upval)
		local Success, Result = pcall(function()
			-- upvalues: Callback (upval), p1 (copy), p2 (copy), p3 (copy), p4 (copy)
			return Callback(p1, p2, p3, p4)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p1) })
			p2.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p2.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end
end

local function parseFoundationTokenHelper(Text: string, ValueType, ParserName, p1)
	-- upvalues: GetSduiTokensStoreModule (copy)
	local ValueType1 = typeof(Text)
	
	if ValueType1 == ValueType then
		return Text
	end
	if ValueType1 ~= "string" then
		error({
			parserName = ParserName,
			message = `Invalid inputType. Expect string. {ValueType1}`
		})
	end
	local Tokens = GetSduiTokensStoreModule().getTokens(false, p1.appPage)
	
	for _, Value in Text:split(".") do
		if typeof(Tokens) == "table" then
			Tokens = Tokens[Value]
		else
			error({
				parserName = ParserName,
				message = `Invalid path for token for input {Text}`
			})
		end
		if Tokens == nil then
			error({
				parserName = ParserName,
				message = `Nil tokens for input {Text}`
			})
		end
	end
	if typeof(Tokens) ~= ValueType then
		error({
			parserName = ParserName,
			message = `Unexpected token type for {Text}. {typeof(Tokens)} ~= {ValueType}`
		})
	end
	return Tokens
end

local function parseNumberToken(p2, p3, _, _) --[[ Line: 121 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: parseFoundationTokenHelper (copy)
	return (parseFoundationTokenHelper(p2, "number", "parseNumberToken", p3))
end

local function parseTypographyToken(p2, p3, _, _)
	-- upvalues: parseFoundationTokenHelper (copy)
	return (parseFoundationTokenHelper(p2, "table", "parseTypographyToken", p3))
end

local function parseFontFromTypographyToken(p2, p3, _, _)
	-- upvalues: parseFoundationTokenHelper (copy)
	return (parseFoundationTokenHelper(p2, "EnumItem", "parseFontFromTypographyToken", p3))
end

local function parseColorToken(p2, p3, _, _) --[[ Line: 148 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: parseFoundationTokenHelper (copy)
	return (parseFoundationTokenHelper(p2, "table", "parseColorToken", p3))
end

local function parseLuaTableEnumHelper(p2, ValueType, FocusNavigationEventNameEnum, List)
	local ValueType1 = typeof(p2)
	
	if ValueType1 == ValueType and List[p2] then
		return p2
	end
	if ValueType1 ~= "string" then
		error({
			parserName = "parseLuaTableEnumHelper",
			message = `Invalid input type to parser: {ValueType1}. Expected string.`
		})
	end
	local FocusNavigationEventNameEnumEntry = FocusNavigationEventNameEnum[p2]
	
	if FocusNavigationEventNameEnumEntry ~= nil then
		return FocusNavigationEventNameEnumEntry
	end
	local Text = ""
	
	for i in List do
		Text ..= i .. ", "
	end
	error({
		parserName = "parseLuaTableEnumHelper",
		message = `Failed to parse lua table enum. input: {p2} validValues: {Text}`
	})
end

local T = {}

local function makeLuaTableEnumParser(Key, p3) --[[ Line: 195 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: parseLuaTableEnumHelper (copy)
	local T = {}
	
	for _, Value in Key do
		T[Value] = true
	end
	return function(p4, _, _, _)
		-- upvalues: parseLuaTableEnumHelper (upval), p3 (copy), Key (copy), T (copy)
		return parseLuaTableEnumHelper(p4, p3, Key, T)
	end
end

local function parseEngineEnumHelper(p4, KeyCode)
	if typeof(p4) == "EnumItem" then
		return p4
	end
	if typeof(p4) ~= "string" then
		error({
			parserName = "parseEngineEnumHelper",
			message = `Invalid input type Engine Enum value. Expect string. received {p4}`
		})
	end
	local Success, Result = pcall(function()
		-- upvalues: KeyCode (copy), p4 (copy)
		return KeyCode[p4]
	end)
	
	if Success then
		return Result
	else
		error({ parserName = "parseEngineEnumHelper", message = Result })
	end
end

local T1 = {}

local function makeEngineEnumParser(p4)
	-- upvalues: parseEngineEnumHelper (copy)
	return function(p5, _, _, _)
		-- upvalues: parseEngineEnumHelper (upval), p4 (copy)
		return parseEngineEnumHelper(p5, p4)
	end
end

local function parseUDim2(Entry, _, _, _)
	local ValueType = typeof(Entry)
	
	if ValueType == "UDim2" then
		return Entry
	end
	local Success, Result = pcall(function(): UDim2?
		-- upvalues: ValueType (copy), Entry (copy)
		if ValueType == "string" then
			local Parts = string.split(Entry, ",")
			
			if #Parts == 4 then
				return UDim2.new(tonumber(Parts[1]) or 0, tonumber(Parts[2]) or 0, tonumber(Parts[3]) or 0, tonumber(Parts[4]) or 0)
			else
				error("Not enough components in string to parse UDim2")
			end
		elseif ValueType ~= "table" then
			error(`Invalid input type for parseUDim2: {ValueType}`)
		else
			if #Entry == 4 then
				return UDim2.new(tonumber(Entry[1]) or 0, tonumber(Entry[2]) or 0, tonumber(Entry[3]) or 0, tonumber(Entry[4]) or 0)
			else
				error("Not enough components in table to parse UDim2")
			end
		end
	end)
	
	if Success and Result then
		return Result
	else
		error({
			parserName = "parseUDim2",
			message = if typeof(Result) == "string" then Result else nil
		})
	end
end

local function parseUDim(Entry, _, _, _)
	local ValueType = typeof(Entry)
	
	if ValueType == "UDim" then
		return Entry
	end
	local Success, Result = pcall(function(): UDim?
		-- upvalues: ValueType (copy), Entry (copy)
		if ValueType == "string" then
			local Parts = string.split(Entry, ",")
			
			if #Parts == 2 then
				return UDim.new(tonumber(Parts[1]) or 0, tonumber(Parts[2]) or 0)
			else
				error("Not enough components in string to parse UDim")
			end
		elseif ValueType == "table" then
			if #Entry == 2 then
				return UDim.new(tonumber(Entry[1]) or 0, tonumber(Entry[2]) or 0)
			else
				error("Not enough components in table to parse UDim")
			end
		elseif ValueType == "number" then
			return UDim.new(0, Entry)
		else
			error(`Invalid input type for parseUDim: {ValueType}`)
		end
	end)
	
	if Success and Result then
		return Result
	else
		error({
			parserName = "parseUDim",
			message = if typeof(Result) == "string" then Result else nil
		})
	end
end

local function parseColor3(EndColor, p4, p5, p6)
	-- upvalues: parseFoundationTokenHelper (copy), parseColorToken (copy)
	local ValueType = typeof(EndColor)
	
	if ValueType == "Color3" then
		return EndColor
	end
	local Success, Result = pcall(function()
		-- upvalues: ValueType (copy), EndColor (copy), p4 (copy), p5 (copy), p6 (copy), parseFoundationTokenHelper (upval), parseColorToken (upval)
		if ValueType == "string" then
			local Success, Result = pcall(function(): Color3
				-- upvalues: EndColor (upval)
				return Color3.fromHex(EndColor)
			end)
			
			if Success and Result then
				return Result
			end
			local Success1, Result1 = pcall(function()
				-- upvalues: EndColor (upval), p4 (upval), p5 (upval), p6 (upval), parseFoundationTokenHelper (upval), parseColorToken (upval)
				return parseColorToken(EndColor, p4)
			end)
			
			if Success1 and typeof(Result1) == "table" and Result1.Color3 ~= nil then
				return Result1.Color3
			else
				error(`Invalid input for Color3: {EndColor}`)
			end
		elseif ValueType == "table" then
			return Color3.fromRGB(EndColor.r, EndColor.g, EndColor.b)
		else
			error(`Invalid input type for parseColor3: {ValueType}`)
		end
	end)
	
	if Success and Result then
		return Result
	else
		error({
			parserName = "parseColor3",
			message = if typeof(Result) == "string" then Result elseif typeof(Result) == "table" then Result.message else nil
		})
	end
end

local _Color3 = Color3.new(0, 0, 0)
local Data = {
	startOpacity = 0,
	endOpacity = 1,
	degree = 270,
	startColor = _Color3,
	endColor = _Color3
}

local function isValidGradient(p7): boolean
	return typeof(p7) == "table" and (typeof(p7.startColor) == "Color3" and (typeof(p7.endColor) == "Color3" and (typeof(p7.startOpacity) == "number" and (typeof(p7.endOpacity) == "number" and typeof(p7.degree) == "number"))))
end

local function parseGradient(p7, p8, p9, p10)
	-- upvalues: isValidGradient (copy), parseColor3 (copy), Data (copy)
	local ValueType = typeof(p7)
	
	if ValueType ~= "table" then
		error({
			parserName = "parseGradient",
			message = `invalid input type for parseGradient: {ValueType}`
		})
	elseif isValidGradient(p7) then
		return p7
	end
	local Result = nil
	if p7.startColor then
		local Success
		Success, Result = pcall(function()
			-- upvalues: parseColor3 (upval), p7 (copy), p8 (copy), p9 (copy), p10 (copy)
			return parseColor3(p7.startColor, p8, p9, p10)
		end)
		
		if not Success then
			error({
				parserName = "parseGradient",
				message = if typeof(Result) == "string" then Result else "failed to parse startColor field"
			})
		end
	else
		Result = Data.startColor
	end
	local Result1 = nil
	if p7.endColor then
		local Success1
		Success1, Result1 = pcall(function()
			-- upvalues: parseColor3 (upval), p7 (copy), p8 (copy), p9 (copy), p10 (copy)
			return parseColor3(p7.endColor, p8, p9, p10)
		end)
		
		if not Success1 then
			error({
				parserName = "parseGradient",
				message = if typeof(Result1) == "string" then Result1 else "failed to parse endColor field"
			})
		end
	else
		Result1 = Data.endColor
	end
	local StartOpacity = nil
	
	if typeof(p7.startOpacity) == "number" then
		StartOpacity = p7.startOpacity
	elseif p7.startOpacity ~= nil then
		error({
			parserName = "parseGradient",
			message = `invalid input type for startOpacity: {typeof(p7.startOpacity)}`
		})
	end
	local EndOpacity = nil
	
	if typeof(p7.endOpacity) == "number" then
		EndOpacity = p7.endOpacity
	elseif p7.endOpacity ~= nil then
		error({
			parserName = "parseGradient",
			message = `invalid input type for endOpacity: {typeof(p7.endOpacity)}`
		})
	end
	local Degree = nil
	
	if typeof(p7.degree) == "number" then
		Degree = p7.degree
	elseif p7.degree ~= nil then
		error({
			parserName = "parseGradient",
			message = `invalid input type for degree: {typeof(p7.degree)}`
		})
	end
	return {
		startColor = Result,
		endColor = Result1,
		startOpacity = StartOpacity or Data.startOpacity,
		endOpacity = EndOpacity or Data.endOpacity,
		degree = Degree or Data.degree
	}
end

local Set = {
	truncate_arrows = true,
	squircles = true,
	gradient = true,
	component_assets = true,
	chat_bubble = true,
	icons = true
}

local function isValidIconString(Text: string): boolean --[[ Line: 552 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Set (copy)
	local Parts = Text:split("/")
	
	return if Parts and #Parts > 1 and Set[Parts[1]] then true else false
end

local function parseIcon(Image, _, _, _)
	-- upvalues: GetImageDataFunction (copy), Images (copy)
	local v1 = nil
	
	if typeof(Image) == "table" and typeof(Image.ImageRectOffset) == "Vector2" and typeof(Image.Image) == "string" and typeof(Image.ImageRectSize) == "Vector2" then
		return Image
	end
	if typeof(Image) == "string" then
		local Success
		Success, v92 = pcall(function()
			-- upvalues: GetImageDataFunction (upval), Image (copy), Images (upval)
			return GetImageDataFunction(Image) or Images[Image]
		end)
		
		if not Success or not v1 then
			error({
				parserName = "parseIcon",
				message = `No icon found for {Image}`
			})
		end
	end
	if not v1 then
		error({
			parserName = "parseIcon",
			message = `Bad input for icon: {Image}`
		})
	end
	return v1
end

local function isCallableTable(p11): boolean
	if typeof(p11) == "table" then
		local Meta = getmetatable(p11)
		
		if Meta and type(Meta.__call) == "function" then
			return true
		end
	end
	return false
end

local function parseCallback(p11, SduiContext, AnalyticsContext, _)
	-- upvalues: GetSduiActionHandlerRegistryModule (copy), ExecuteActionModule (copy), SduiErrorsModule (copy)
	local v2 = nil
	
	if typeof(p11) == "function" then
		return p11
	end
	local Flag = false
	local Flag1 = nil
	
	if typeof(p11) == "table" then
		local Meta = getmetatable(p11)
		
		if Meta and type(Meta.__call) == "function" then
			Flag1 = true
		else
			Flag = true
		end
	else
		Flag = true
	end
	if Flag then
		Flag1 = false
	end
	if Flag1 then
		p11.analyticsContext = AnalyticsContext
		p11.sduiContext = SduiContext
		
		return p11
	end
	local HasHandler = nil
	if typeof(p11) == "table" and typeof(p11.actionType) == "string" then
		local ActionHandlerConfig = GetSduiActionHandlerRegistryModule().getActionHandlerConfig(p11.actionType)
		HasHandler = ActionHandlerConfig ~= nil and (ActionHandlerConfig.handler ~= nil or ActionHandlerConfig.telemetryHandler ~= nil)
	else
		HasHandler = false
	end
	if HasHandler then
		v2 = p11
	end
	if not v2 then
		local ActionType = typeof(p11) == "table" and p11.actionType or "unknown"
		error({
			parserName = "parseCallback",
			message = `Could not find action for: {p11} actionType: {ActionType}`,
			overrideValue = function()
				-- upvalues: SduiContext (copy), SduiErrorsModule (upval), ActionType (copy)
				SduiContext.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.ExecutedInvalidAction, { name = ActionType })
			end
		})
		
		return
	end
	local Data = {
		analyticsContext = AnalyticsContext,
		sduiContext = SduiContext
	}
	setmetatable(Data, {
		__call = function(p12, p13)
			-- upvalues: ExecuteActionModule (upval), v2 (ref)
			return ExecuteActionModule(v2, p12.analyticsContext, p12.sduiContext, p13)
		end
	})
	
	return Data
end

local function parseUiComponent(ComponentConfig, SduiContext, ParentAnalyticsContext, Eager)
	-- upvalues: SduiBuilderProcessingPhase (copy), SduiBuilderModule (copy), GetSduiComponentWrapperModule (copy), ReactModule (copy)
	local Success = nil
	local Result = nil
	if Eager == SduiBuilderProcessingPhase.Eager then
		Success, Result = pcall(function()
			-- upvalues: ComponentConfig (copy), SduiBuilderModule (upval), SduiContext (copy), ParentAnalyticsContext (copy)
			if typeof(ComponentConfig) ~= "table" then
				error(`Invalid input type {typeof(ComponentConfig)}`)
			end
			local ParseUiComponent, ParseUiComponent2 = SduiBuilderModule.tryCreateEagerProcessedComponentConfig(ComponentConfig, SduiContext, "parseUiComponent", ParentAnalyticsContext)
			
			if ParseUiComponent then
				return ParseUiComponent2
			else
				error("Unable to parse componentConfig during Eager phase")
			end
		end)
	else
		Success, Result = pcall(function()
			-- upvalues: ComponentConfig (copy), GetSduiComponentWrapperModule (upval), ReactModule (upval), SduiContext (copy), ParentAnalyticsContext (copy)
			if typeof(ComponentConfig) == "table" then
				return ReactModule.createElement(GetSduiComponentWrapperModule(ComponentConfig), {
					componentConfig = ComponentConfig,
					sduiContext = SduiContext,
					parentAnalyticsContext = ParentAnalyticsContext,
					debugName = `parsedUiComponent-{ComponentConfig.componentType}`
				})
			else
				error(`Invalid input type {typeof(ComponentConfig)}`)
			end
		end)
	end
	if Success and Result then
		return Result
	else
		error({
			parserName = "parseUiComponent",
			message = if typeof(Result) == "string" then Result else nil
		})
	end
end

local function parseVector2(Entry, _, _, _)
	local ValueType = typeof(Entry)
	
	if ValueType == "Vector2" then
		return Entry
	end
	local Success, Result = pcall(function(): Vector2?
		-- upvalues: ValueType (copy), Entry (copy)
		if ValueType == "string" then
			local Parts = string.split(Entry, ",")
			
			if #Parts == 2 then
				return Vector2.new(tonumber(Parts[1]) or 0, tonumber(Parts[2]) or 0)
			else
				error("Not enough components in string to parse Vector2")
			end
		elseif ValueType ~= "table" then
			error(`Invalid input type for parseVector2: {ValueType}`)
		else
			if #Entry == 2 then
				return Vector2.new(tonumber(Entry[1]) or 0, tonumber(Entry[2]) or 0)
			else
				error("Not enough components in table to parse Vector2")
			end
		end
	end)
	
	if Success and Result then
		return Result
	else
		error({
			parserName = "parseVector2",
			message = if typeof(Result) == "string" then Result else nil
		})
	end
end

local function parseNumber(p12, p13, p14, p15)
	-- upvalues: parseFoundationTokenHelper (copy), parseNumberToken (copy)
	local ValueType = typeof(p12)
	
	if ValueType == "number" then
		return p12
	end
	if ValueType ~= "string" then
		error({
			parserName = "parseNumber",
			message = `Invalid input type for parseNumber: {ValueType}`
		})
		
		return
	end
	local Success, Result = pcall(function(): number
		-- upvalues: p12 (copy)
		return (tonumber(p12))
	end)
	
	if not Success or Result == nil then
		Success, Result = pcall(function()
			-- upvalues: p12 (copy), p13 (copy), p14 (copy), p15 (copy), parseFoundationTokenHelper (upval), parseNumberToken (upval)
			return parseNumberToken(p12, p13)
		end)
	end
	if Success and Result then
		return Result
	else
		error({
			parserName = "parseNumber",
			message = if typeof(Result) == "string" then Result else `Failed to parse string {p12} to number`
		})
	end
end

local function parseInteger(p16, _, _, _)
	local ValueType = typeof(p16)
	
	if ValueType == "number" then
		return p16
	end
	if ValueType ~= "string" then
		error({
			parserName = "parseInteger",
			message = `Invalid input type for parseInteger: {ValueType}`
		})
		
		return
	end
	local Success, Result = pcall(function(): number
		-- upvalues: p16 (copy)
		return (tonumber(p16))
	end)
	
	if not Success or not Result then
		error({
			parserName = "parseInteger",
			message = if typeof(Result) == "string" then Result else `Failed to parse string {p16} to number`
		})
		
		return
	end
	if p16 ~= tostring((math.round(Result))) then
		error({
			parserName = "parseInteger",
			message = if typeof(Result) == "string" then Result else `Unexpected output {Result} does not match input {p16}.`
		})
	end
	return Result
end

local function parseBoolean(Text: string, _, _, _)
	local ValueType = typeof(Text)
	
	if ValueType == "boolean" then
		return Text
	elseif ValueType == "number" then
		if Text == 1 then
			return true
		elseif Text == 0 then
			return false
		else
			error({
				parserName = "parseBoolean",
				message = `Failed to parse number {Text} to boolean`
			})
		end
	elseif ValueType ~= "string" then
		error({
			parserName = "parseBoolean",
			message = `Invalid input type for parseBoolean: {ValueType}`
		})
	else
		local Lowered = string.lower(Text)
		
		if Lowered == "t" or Lowered == "true" then
			return true
		elseif Lowered == "f" or Lowered == "false" then
			return false
		else
			error({
				parserName = "parseBoolean",
				message = `Failed to parse string {Text} to boolean`
			})
		end
	end
end

local function parseString(p17, _, _, _)
	local ValueType = typeof(p17)
	
	if ValueType == "string" then
		return p17
	elseif ValueType == "number" or ValueType == "boolean" then
		return (tostring(p17))
	else
		error({
			parserName = "parseString",
			message = `Invalid input type for parseString: {ValueType}`
		})
	end
end

local function parseImageString(Text: string, _, _, _): string
	-- upvalues: SduiResponsiveHelpersModule (copy)
	local ValueType = typeof(Text)
	
	if ValueType ~= "string" then
		error({
			parserName = "parseImageString",
			message = `Invalid input type for parseImageString: {ValueType}`
		})
	end
	local Parts = Text:split("://")
	
	if #Parts <= 1 or Parts[1] ~= "rbxthumb" then
		return Text
	end
	local T = {}
	
	for _, Text1 in Parts[2]:split("&") do
		local v3 = Text1:split("=")
		
		if #v3 == 2 then
			T[v3[1]] = v3[2]
		end
	end
	if T.mw == nil or T.mh == nil then
		return Text
	end
	local Number: number? = tonumber(T.w)
	local Number1: number? = tonumber(T.h)
	local Number2: number? = tonumber(T.mw)
	local Number3: number? = tonumber(T.mh)
	
	if Number == nil or Number1 == nil or Number2 == nil or Number3 == nil or T.type == nil or T.id == nil then
		error({
			parserName = "parseImageString",
			message = `Invalid params for rbxthumb in parseImageString: {Text}`
		})
	end
	assert(Number, "inputWidth must exist")
	assert(Number1, "inputHeight must exist")
	assert(Number2, "inputWidth must exist")
	assert(Number3, "inputHeight must exist")
	local AdaptThumbnailDimensionsResult, AdaptThumbnailDimensionsResult2 = SduiResponsiveHelpersModule.adaptThumbnailDimensions(Number, Number1, Number2, Number3, T.type)
	local RbxthumbName: string = `rbxthumb://type={T.type}&id={T.id}&w={AdaptThumbnailDimensionsResult}&h={AdaptThumbnailDimensionsResult2}`
	T.w = nil
	T.h = nil
	T.mw = nil
	T.mh = nil
	T.id = nil
	T.type = nil
	
	for i, Value in T do
		RbxthumbName ..= string.format("&%s=%s", i, Value)
	end
	return RbxthumbName
end

local function parseImageSetOrImage(Image: string, p18, p19, p20)
	-- upvalues: Set (copy), parseIcon (copy), parseImageString (copy), isValidIconString (copy)
	local ValueType = typeof(Image)
	
	if ValueType == "table" then
		return Image
	end
	if ValueType ~= "string" then
		error({
			parserName = "parseImageSetOrImage",
			message = `Invalid input type for parseImageSetOrImage: {ValueType}`
		})
	end
	local IsValidIconString: boolean = isValidIconString(Image)
	
	return if IsValidIconString then parseIcon(Image, p18, p19, p20) else parseImageString(Image, p18, p19, p20)
end

local function isValidFocusNavActions(p21): boolean
	-- upvalues: FocusNavigationEventNameEnum (copy)
	if typeof(p21) ~= "table" then
		return false
	end
	local Flag: boolean? = nil
	local Flag1: boolean? = nil
	local Keys = p21.keys
	
	if Keys then
		if typeof(Keys) ~= "table" then
			return false
		end
		for i, Key in Keys do
			if typeof(i) ~= "EnumItem" then
				return false
			end
			if FocusNavigationEventNameEnum[Key] == nil then
				return false
			end
			Flag = true
		end
	end
	local Events = p21.events
	
	if Events then
		if typeof(Events) ~= "table" then
			return false
		end
		for i1, Event in Events do
			if FocusNavigationEventNameEnum[i1] == nil then
				return false
			end
			if typeof(Event) ~= "table" then
				return false
			end
			if typeof(Event.handler) ~= "function" then
				return false
			end
			Flag1 = true
		end
	end
	return Flag or (Flag1 or false)
end

local function parseFocusNavActions(p22, SduiContext, AnalyticsContext, p23)
	-- upvalues: isValidFocusNavActions (copy), FocusNavigationEventNameEnum (copy), T (copy), parseLuaTableEnumHelper (copy), T1 (copy), parseEngineEnumHelper (copy), InputHandlersModule (copy), parseCallback (copy)
	if isValidFocusNavActions(p22) then
		return p22
	end
	local ValueType = typeof(p22)
	
	if ValueType ~= "table" then
		error({
			parserName = "parseFocusNavActions",
			message = `Invalid input type for parseFocusNavActions: {ValueType}`
		})
	end
	assert(typeof(p22) == "table", "input must be table")
	local Success, Result = pcall(function()
		-- upvalues: FocusNavigationEventNameEnum (upval), T (upval), parseLuaTableEnumHelper (upval), p22 (copy), ValueType (copy), T1 (upval), parseEngineEnumHelper (upval), SduiContext (copy), AnalyticsContext (copy), p23 (copy), InputHandlersModule (upval), parseCallback (upval)
		if T[FocusNavigationEventNameEnum] == nil then
			local T2 = {}
			
			for _, Value in FocusNavigationEventNameEnum do
				T2[Value] = true
			end
			local Str = "string"
			
			T[FocusNavigationEventNameEnum] = function(p24, _, _, _)
				-- upvalues: parseLuaTableEnumHelper (upval), Str (copy), FocusNavigationEventNameEnum (copy), T2 (copy)
				return parseLuaTableEnumHelper(p24, Str, FocusNavigationEventNameEnum, T2)
			end
		end
		local Entry = T[FocusNavigationEventNameEnum]
		local Flag: boolean? = nil
		local Flag1: boolean? = nil
		local Keys = p22.keys
		
		if Keys then
			if typeof(Keys) ~= "table" then
				error({
					parserName = "parseFocusNavActions",
					message = `Invalid input type for keys: {ValueType}`
				})
			end
			assert(typeof(Keys) == "table", "keys must be table")
			local KeyCode = Enum.KeyCode
			
			if T1[KeyCode] == nil then
				T1[KeyCode] = function(p24, _, _, _)
					-- upvalues: parseEngineEnumHelper (upval), KeyCode (copy)
					return parseEngineEnumHelper(p24, KeyCode)
				end
			end
			local Entry1 = T1[KeyCode]
			
			for i, Key in Keys do
				local v4 = nil
				
				if typeof(i) == "string" then
					Keys[i] = nil
					v4 = Entry1(i, SduiContext, AnalyticsContext, p23)
				end
				Keys[v4] = Entry(Key, SduiContext, AnalyticsContext, p23)
				Flag = true
			end
		end
		local Events = p22.events
		
		if Events then
			if typeof(Events) ~= "table" then
				error({
					parserName = "parseFocusNavActions",
					message = `Invalid input type for events: {ValueType}`
				})
			end
			assert(typeof(Events) == "table", "events must be table")
			
			for i, Event in Events do
				if typeof(Event) == "table" and typeof(Event.handler) ~= "function" then
					Events[i] = nil
					Events[Entry(i, SduiContext, AnalyticsContext, p23)] = {
						handler = InputHandlersModule.onRelease(parseCallback(Event, SduiContext, AnalyticsContext, p23))
					}
					Flag1 = true
				end
			end
		end
		if not Flag and not Flag1 then
			error("Invalid format. keys or events required")
		end
		return { keys = Keys, events = Events }
	end)
	
	if Success and Result then
		return Result
	elseif typeof(Result) == "table" then
		Result.parserName = "parseFocusNavActions"
		Result.overrideValue = nil
		error(Result)
	else
		error({
			parserName = "parseFocusNavActions",
			message = if typeof(Result) == "string" then Result else "Failed to parse focus nav event"
		})
	end
end

local T2 = {}

return {
	parseBooleanProp_ = parseBoolean,
	parseCallbackProp_ = parseCallback,
	parseColor3Prop_ = parseColor3,
	parseGradientProp_ = parseGradient,
	parseIconProp_ = parseIcon,
	parseImageStringProp_ = parseImageString,
	parseIntegerProp_ = parseInteger,
	parseLazyCallbackProp_ = function(p24, _, _, _)
		return p24
	end,
	parseLazyUiComponentProp_ = function(p24, p25, p26, Eager)
		-- upvalues: SduiBuilderProcessingPhase (copy), SduiBuilderModule (copy)
		if Eager ~= SduiBuilderProcessingPhase.Eager then
			return p24
		end
		local Success, Result = pcall(function()
			-- upvalues: p24 (copy), SduiBuilderModule (upval), p25 (copy), p26 (copy)
			if typeof(p24) ~= "table" then
				error(`Invalid input type {typeof(p24)}`)
			end
			local ParseUiComponent, ParseUiComponent2 = SduiBuilderModule.tryCreateEagerProcessedComponentConfig(p24, p25, "parseUiComponent", p26)
			
			if ParseUiComponent then
				return ParseUiComponent2
			else
				error("Unable to parse componentConfig during Eager phase")
			end
		end)
		
		if Success and Result then
			return Result
		else
			error({
				parserName = "parseLazyUiComponent",
				message = if typeof(Result) == "string" then Result else nil
			})
		end
	end,
	parseNumberProp_ = parseNumber,
	parseStringProp_ = parseString,
	parseUDimProp_ = parseUDim,
	parseUDim2Prop_ = parseUDim2,
	parseUiComponentProp_ = parseUiComponent,
	parseVector2Prop_ = parseVector2,
	parseNumberTokenProp_ = parseNumberToken,
	parseTypographyTokenProp_ = parseTypographyToken,
	parseColorTokenProp_ = parseColorToken,
	parseFontFromTypographyTokenProp_ = parseFontFromTypographyToken,
	parseFocusNavActionsProp_ = parseFocusNavActions,
	parseImageSetOrImageProp_ = parseImageSetOrImage,
	getArrayMetatableParser = function(Key)
		-- upvalues: T2 (copy)
		if T2[Key] == nil then
			T2[Key] = setmetatable({}, {
				__index = function(_, p24)
					-- upvalues: Key (copy)
					return if type(p24) == "number" then Key else nil
				end
			})
		end
		return T2[Key]
	end,
	getEngineEnumParser = function(Key)
		-- upvalues: T1 (copy), parseEngineEnumHelper (copy)
		if T1[Key] == nil then
			T1[Key] = function(p24, _, _, _)
				-- upvalues: parseEngineEnumHelper (upval), Key (copy)
				return parseEngineEnumHelper(p24, Key)
			end
		end
		return T1[Key]
	end,
	getLuaTableEnumParser = function(Key, p24)
		-- upvalues: T (copy), parseLuaTableEnumHelper (copy), makeLuaTableEnumParser (copy)
		if T[Key] == nil then
			T[Key] = makeLuaTableEnumParser(Key, p24)
		end
		return T[Key]
	end,
	isValidActionConfig = function(p24, _): boolean
		-- upvalues: GetSduiActionHandlerRegistryModule (copy)
		if typeof(p24) == "table" and typeof(p24.actionType) == "string" then
			local ActionHandlerConfig = GetSduiActionHandlerRegistryModule().getActionHandlerConfig(p24.actionType)
			
			return ActionHandlerConfig ~= nil and (ActionHandlerConfig.handler ~= nil or ActionHandlerConfig.telemetryHandler ~= nil)
		else
			return false
		end
	end,
	isValidImageSet = function(Image): boolean
		return typeof(Image) == "table" and typeof(Image.ImageRectOffset) == "Vector2" and typeof(Image.Image) == "string" and typeof(Image.ImageRectSize) == "Vector2"
	end,
	isValidGradient = isValidGradient,
	isValidFocusNavActions = isValidFocusNavActions,
	safeParseBoolean = function(p24, p25, p26, p27)
		-- upvalues: parseBoolean (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseBoolean (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseBoolean(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseCallback = function(p24, p25, p26, p27)
		-- upvalues: parseCallback (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseCallback (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseCallback(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseColor3 = function(p24, p25, p26, p27)
		-- upvalues: parseColor3 (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseColor3 (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseColor3(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseGradient = function(p24, p25, p26, p27)
		-- upvalues: parseGradient (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseGradient (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseGradient(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseIcon = function(p24, p25, p26, p27)
		-- upvalues: parseIcon (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseIcon (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseIcon(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseImageString = function(p24, p25, p26, p27)
		-- upvalues: parseImageString (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseImageString (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseImageString(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseInteger = function(p24, p25, p26, p27)
		-- upvalues: parseInteger (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseInteger (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseInteger(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseNumber = function(p24, p25, p26, p27)
		-- upvalues: parseNumber (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseNumber (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseNumber(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseString = function(p24, p25, p26, p27)
		-- upvalues: parseString (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseString (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseString(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseUDim = function(p24, p25, p26, p27)
		-- upvalues: parseUDim (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseUDim (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseUDim(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseUDim2 = function(p24, p25, p26, p27)
		-- upvalues: parseUDim2 (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseUDim2 (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseUDim2(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseUiComponent = function(p24, p25, p26, p27)
		-- upvalues: parseUiComponent (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseUiComponent (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseUiComponent(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseVector2 = function(p24, p25, p26, p27)
		-- upvalues: parseVector2 (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseVector2 (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseVector2(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseNumberToken = function(p24, p25, p26, p27)
		-- upvalues: parseNumberToken (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseNumberToken (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseNumberToken(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseTypographyToken = function(p24, p25, p26, p27)
		-- upvalues: parseTypographyToken (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseTypographyToken (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseTypographyToken(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseFontFromTypographyToken = function(p24, p25, p26, p27)
		-- upvalues: parseFontFromTypographyToken (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseFontFromTypographyToken (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseFontFromTypographyToken(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseColorToken = function(p24, p25, p26, p27)
		-- upvalues: parseColorToken (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseColorToken (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseColorToken(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseFocusNavActions = function(p24, p25, p26, p27)
		-- upvalues: parseFocusNavActions (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseFocusNavActions (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseFocusNavActions(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	safeParseImageSetOrImageProp_ = function(p24, p25, p26, p27)
		-- upvalues: parseImageSetOrImage (copy), CryoModule (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseImageSetOrImage (upval), p24 (copy), p25 (copy), p26 (copy), p27 (copy)
			return parseImageSetOrImage(p24, p25, p26, p27)
		end)
		
		if Success then
			return Result
		else
			local JoinResult = CryoModule.Dictionary.join(if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}, { value = SduiParseHelpersModule.stringifyValue(p24) })
			p25.dependencies.logger.reportError(SduiErrorType.FailedToParse, JoinResult, p25.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end
}