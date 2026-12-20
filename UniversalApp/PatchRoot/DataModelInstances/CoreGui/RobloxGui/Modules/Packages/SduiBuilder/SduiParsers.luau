local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local HostScopeModule = require(Parent.Host.HostScope)
local FoundationImagesModule = require(Parent.FoundationImages)
local SduiEnvironmentModule = require(SduiBuilder.SduiEnvironment)
local SduiErrorType = require(SduiBuilder.SduiErrors).SduiErrorType
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local SduiResponsiveHelpersModule = require(SduiBuilder.SduiResponsiveHelpers)
local Images = FoundationImagesModule.Images
local SduiBuilderEngineEnumParsers = HostScopeModule.declare("SduiBuilder.engineEnumParsers", function()
	return {}
end)
local config = {
	truncate_arrows = true,
	squircles = true,
	gradient = true,
	component_assets = true,
	chat_bubble = true,
	icons = true
}

local function _(Callback)
	-- upvalues: SduiParseHelpersModule (copy), SduiErrorType (copy)
	return function(p1, p2, p3, p4)
		-- upvalues: Callback (copy), SduiParseHelpersModule (upval), SduiErrorType (upval)
		local Success, Result = pcall(function()
			-- upvalues: Callback (upval), p1 (copy), p2 (copy), p3 (copy), p4 (copy)
			return Callback(p1, p2, p3, p4)
		end)
		
		if Success then
			return Result
		else
			local Copy = if typeof(Result) == "table" then table.clone(Result) elseif typeof(Result) == "string" then { message = Result } else {}
			Copy.value = SduiParseHelpersModule.stringifyValue(p1)
			p2.dependencies.logger.reportError(SduiErrorType.FailedToParse, Copy, p2.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end
end

local function parseEngineEnumHelper(p1, Key)
	if typeof(p1) == "EnumItem" then
		return p1
	end
	if typeof(p1) ~= "string" then
		error({
			parserName = "parseEngineEnumHelper",
			message = `Invalid input type Engine Enum value. Expect string. received {p1}`
		})
	end
	local Success, Result = pcall(function()
		-- upvalues: Key (copy), p1 (copy)
		return Key[p1]
	end)
	
	if Success then
		return Result
	else
		error({ parserName = "parseEngineEnumHelper", message = Result })
	end
end

local _ = function(p1)
	-- upvalues: parseEngineEnumHelper (copy)
	return function(p2)
		-- upvalues: parseEngineEnumHelper (upval), p1 (copy)
		return parseEngineEnumHelper(p2, p1)
	end
end

local _ = function(Image): boolean
	return typeof(Image) == "table" and typeof(Image.ImageRectOffset) == "Vector2" and typeof(Image.Image) == "string" and typeof(Image.ImageRectSize) == "Vector2"
end

local _ = function(Text: string): boolean
	-- upvalues: config (copy)
	local Parts = Text:split("/")
	
	return if Parts and #Parts > 1 and config[Parts[1]] then true else false
end

local function parseIcon(Image, _, _, _)
	-- upvalues: SduiEnvironmentModule (copy), Images (copy)
	local v1 = nil
	
	if typeof(Image) == "table" and typeof(Image.ImageRectOffset) == "Vector2" and typeof(Image.Image) == "string" and typeof(Image.ImageRectSize) == "Vector2" then
		return Image
	end
	if typeof(Image) == "string" then
		local Success
		Success, v26 = pcall(function()
			-- upvalues: SduiEnvironmentModule (upval), Image (copy), Images (upval)
			return SduiEnvironmentModule.getSduiAppFunctions().getImageData(Image) or Images[Image]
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
			
			return
		end
	elseif ValueType ~= "string" then
		error({
			parserName = "parseBoolean",
			message = `Invalid input type for parseBoolean: {ValueType}`
		})
		
		return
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
	local t = {}
	
	for _, Text1 in Parts[2]:split("&") do
		local v2 = Text1:split("=")
		
		if #v2 == 2 then
			t[v2[1]] = v2[2]
		end
	end
	if t.mw == nil or t.mh == nil then
		return Text
	end
	local Number: number? = tonumber(t.w)
	local Number1: number? = tonumber(t.h)
	local Number2: number? = tonumber(t.mw)
	local Number3: number? = tonumber(t.mh)
	
	if Number == nil or Number1 == nil or Number2 == nil or Number3 == nil or t.type == nil or t.id == nil then
		error({
			parserName = "parseImageString",
			message = `Invalid params for rbxthumb in parseImageString: {Text}`
		})
	end
	assert(Number, "inputWidth must exist")
	assert(Number1, "inputHeight must exist")
	assert(Number2, "inputWidth must exist")
	assert(Number3, "inputHeight must exist")
	local AdaptThumbnailDimensionsResult, AdaptThumbnailDimensionsResult2 = SduiResponsiveHelpersModule.adaptThumbnailDimensions(Number, Number1, Number2, Number3, t.type)
	local RbxthumbName: string = `rbxthumb://type={t.type}&id={t.id}&w={AdaptThumbnailDimensionsResult}&h={AdaptThumbnailDimensionsResult2}`
	t.w = nil
	t.h = nil
	t.mw = nil
	t.mh = nil
	t.id = nil
	t.type = nil
	
	for i, value in t do
		RbxthumbName ..= string.format("&%s=%s", i, value)
	end
	return RbxthumbName
end

return {
	parseBooleanProp_ = parseBoolean,
	safeParseBoolean = function(p1, p2, p3, p4)
		-- upvalues: parseBoolean (copy), SduiParseHelpersModule (copy), SduiErrorType (copy)
		local Success, Result = pcall(function()
			-- upvalues: parseBoolean (upval), p1 (copy), p2 (copy), p3 (copy), p4 (copy)
			return parseBoolean(p1, p2, p3, p4)
		end)
		
		if Success then
			return Result
		else
			local Copy = if typeof(Result) == "table" then table.clone(Result) elseif typeof(Result) == "string" then { message = Result } else {}
			Copy.value = SduiParseHelpersModule.stringifyValue(p1)
			p2.dependencies.logger.reportError(SduiErrorType.FailedToParse, Copy, p2.appPage)
			
			return if typeof(Result) == "table" then Result.overrideValue else nil
		end
	end,
	parseIconProp_ = parseIcon,
	parseImageStringProp_ = parseImageString,
	parseVector2Prop_ = function(Entry, _, _, _)
		local ValueType = typeof(Entry)
		
		if typeof(Entry) == "Vector2" then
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
					
					return
				end
			elseif ValueType ~= "table" then
				error(`Invalid input type for parseVector2: {ValueType}`)
				
				return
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
	end,
	parseImageSetOrImageProp_ = function(Text: string, p1, p2, p3)
		-- upvalues: config (copy), parseIcon (copy), parseImageString (copy)
		local ValueType = typeof(Text)
		
		if ValueType == "table" then
			return Text
		end
		if ValueType ~= "string" then
			error({
				parserName = "parseImageSetOrImage",
				message = `Invalid input type for parseImageSetOrImage: {ValueType}`
			})
		end
		local Parts = Text:split("/")
		local v3: boolean = if Parts and #Parts > 1 and config[Parts[1]] then true else false
		
		return if v3 then parseIcon(Text, p1, p2, p3) else parseImageString(Text, p1, p2, p3)
	end,
	getEngineEnumParser = function(Key)
		-- upvalues: SduiBuilderEngineEnumParsers (copy), parseEngineEnumHelper (copy)
		local GetResult = SduiBuilderEngineEnumParsers.get()
		
		if GetResult[Key] == nil then
			GetResult[Key] = function(p4)
				-- upvalues: parseEngineEnumHelper (upval), Key (copy)
				return parseEngineEnumHelper(p4, Key)
			end
		end
		return GetResult[Key]
	end
}