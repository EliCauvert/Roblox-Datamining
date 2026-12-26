-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local _ = require(SduiCoreSystem.Parent.ServiceContractsProto)
local SduiActionTypeModule = require(SduiCoreSystem.SduiActionType)
local SduiComponentTypeModule = require(SduiCoreSystem.SduiComponentType)
local SduiDataBindingContentTypeModule = require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
local SnakeToCamelFunction = require(SduiCoreSystem.ClientBinding.SduiDataBinderTransformUtils).snakeToCamel
local SizeConstraintRelativeConfig = {
	AUTOMATIC_SIZE_XY = "XY",
	SIZE_CONSTRAINT_RELATIVE_XY = "RelativeXY",
	SIZE_CONSTRAINT_RELATIVE_XX = "RelativeXX",
	SIZE_CONSTRAINT_RELATIVE_YY = "RelativeYY"
}
local T = {}

local function convertToLuaEnum(Text: string, Text1, p1): string
	local Match: string? = string.match(Text, "^" .. Text1 .. "(.*)")
	
	if not Match then
		return Text
	end
	local L: string = Match:lower():gsub("_(%l)", function(Text: string): string
		return Text:upper()
	end)
	
	if p1 then
		return L:gsub("^%l", string.upper)
	else
		return L
	end
end

return {
	mapProtoEnumFormatToLua = function(Key, p1, p2)
		-- upvalues: SizeConstraintRelativeConfig (copy), convertToLuaEnum (copy)
		local SizeConstraintRelativeSetting = SizeConstraintRelativeConfig[Key]
		
		if not SizeConstraintRelativeSetting then
			SizeConstraintRelativeSetting = convertToLuaEnum(Key, p1, p2)
			SizeConstraintRelativeConfig[Key] = SizeConstraintRelativeSetting
		end
		return SizeConstraintRelativeSetting
	end,
	mapLuaEnumFormatToProto = function(Text: string, Text1, p1)
		-- upvalues: T (copy)
		local Text2 = Text1 .. Text
		local Entry = T[Text2]
		
		if Entry == false then
			return nil
		elseif Entry == nil then
			local FromNameResult = p1.fromName(Text1 .. string.upper((Text:gsub("(%l)(%u)", "%1_%2"))))
			T[Text2] = FromNameResult or false
			
			return FromNameResult
		else
			return Entry
		end
	end,
	mapUiComponentTypeToLua = function(Key)
		-- upvalues: SizeConstraintRelativeConfig (copy), convertToLuaEnum (copy), SduiComponentTypeModule (copy)
		if Key == nil then
			return nil
		end
		local SizeConstraintRelativeSetting = SizeConstraintRelativeConfig[Key]
		
		if not SizeConstraintRelativeSetting then
			SizeConstraintRelativeSetting = convertToLuaEnum(Key, "UI_COMPONENT_TYPE_", true)
			SizeConstraintRelativeConfig[Key] = SizeConstraintRelativeSetting
		end
		return if SduiComponentTypeModule[SizeConstraintRelativeSetting] then SduiComponentTypeModule[SizeConstraintRelativeSetting] else nil
	end,
	mapHydrationContentTypeToLua = function(Text: string)
		-- upvalues: SizeConstraintRelativeConfig (copy), SduiDataBindingContentTypeModule (copy)
		if Text == nil then
			return nil
		end
		local SizeConstraintRelativeSetting = SizeConstraintRelativeConfig[Text]
		
		if not SizeConstraintRelativeSetting then
			local Match: string? = string.match(Text, "^HYDRATION_CONTENT_TYPE_(.*)")
			SizeConstraintRelativeSetting = if Match then Match:lower():gsub("_(%l)", function(Text: string): string
				return Text:upper()
			end) else Text
			SizeConstraintRelativeConfig[Text] = SizeConstraintRelativeSetting
		end
		return if SduiDataBindingContentTypeModule[SizeConstraintRelativeSetting] then SduiDataBindingContentTypeModule[SizeConstraintRelativeSetting] else nil
	end,
	mapActionTypeToLua = function(Key)
		-- upvalues: SizeConstraintRelativeConfig (copy), convertToLuaEnum (copy), SduiActionTypeModule (copy)
		if Key == nil then
			return nil
		end
		local SizeConstraintRelativeSetting = SizeConstraintRelativeConfig[Key]
		
		if not SizeConstraintRelativeSetting then
			SizeConstraintRelativeSetting = convertToLuaEnum(Key, "ACTION_TYPE_", true)
			SizeConstraintRelativeConfig[Key] = SizeConstraintRelativeSetting
		end
		return if SduiActionTypeModule[SizeConstraintRelativeSetting] then SduiActionTypeModule[SizeConstraintRelativeSetting] else nil
	end,
	mapPropName = function(Key)
		-- upvalues: SizeConstraintRelativeConfig (copy), SnakeToCamelFunction (copy)
		if Key == nil then
			return nil
		end
		if typeof(Key) == "number" then
			return Key
		end
		local SizeConstraintRelativeSetting = SizeConstraintRelativeConfig[Key]
		
		if not SizeConstraintRelativeSetting then
			SizeConstraintRelativeSetting = SnakeToCamelFunction(Key)
			SizeConstraintRelativeConfig[Key] = SizeConstraintRelativeSetting
		end
		return SizeConstraintRelativeSetting
	end,
	camelCaseKeys = function(List)
		-- upvalues: SizeConstraintRelativeConfig (copy), SnakeToCamelFunction (copy)
		if type(List) ~= "table" then
			return List
		end
		local T = {}
		
		for i, Value in List do
			local i1 = nil
			if type(i) == "string" then
				if i == nil then
					i1 = nil
				elseif typeof(i) == "number" then
					i1 = i
				else
					local SizeConstraintRelativeSetting = SizeConstraintRelativeConfig[i]
					
					if not SizeConstraintRelativeSetting then
						SizeConstraintRelativeSetting = SnakeToCamelFunction(i)
						SizeConstraintRelativeConfig[i] = SizeConstraintRelativeSetting
					end
					i1 = SizeConstraintRelativeSetting
				end
			else
				i1 = i
			end
			T[i1] = Value
		end
		return T
	end,
	mapProtoEngineEnumToLua = function(Key, p1, Callback)
		-- upvalues: SizeConstraintRelativeConfig (copy), convertToLuaEnum (copy)
		if Key == nil then
			return nil
		end
		local SizeConstraintRelativeSetting = SizeConstraintRelativeConfig[Key]
		
		if not SizeConstraintRelativeSetting then
			SizeConstraintRelativeSetting = convertToLuaEnum(Key, p1, true)
			SizeConstraintRelativeConfig[Key] = SizeConstraintRelativeSetting
		end
		if SizeConstraintRelativeSetting then
			return Callback(SizeConstraintRelativeSetting)
		else
			return nil
		end
	end
}