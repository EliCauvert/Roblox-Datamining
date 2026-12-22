local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local SduiActionTypeModule = require(SduiBuilder.Generated.SduiActionType)
local SduiComponentTypeModule = require(SduiBuilder.Generated.SduiComponentType)
local SduiDataBindingContentTypeModule = require(SduiBuilder.Generated.SduiDataBindingContentType)
local SnakeToCamelFunction = require(SduiBuilder.SduiDataBinderTransformUtilities).snakeToCamel
local SduiBuilderProtoEnumMappings = require(SduiBuilder.Parent.Host.HostScope).declare("SduiBuilder.protoEnumMappings", function()
	return {
		toLua = {
			AUTOMATIC_SIZE_XY = "XY",
			SIZE_CONSTRAINT_RELATIVE_XY = "RelativeXY",
			SIZE_CONSTRAINT_RELATIVE_XX = "RelativeXX",
			SIZE_CONSTRAINT_RELATIVE_YY = "RelativeYY"
		},
		toProtoName = {}
	}
end)

local function convertToLuaEnum(Text: string, Text1, p1): string
	local Match: string? = string.match(Text, "^" .. Text1 .. "(.*)")
	
	if Match then
		local L: string = Match:lower():gsub("_(%l)", function(Text: string): string
			return Text:upper()
		end)
		
		return if p1 then L:gsub("^%l", string.upper) else L
	else
		return Text
	end
end

local function _(p1, p2, p3)
	-- upvalues: SduiBuilderProtoEnumMappings (copy), convertToLuaEnum (copy)
	local ToLuaEntry = SduiBuilderProtoEnumMappings.get().toLua[p1]
	
	if not ToLuaEntry then
		ToLuaEntry = convertToLuaEnum(p1, p2, p3)
		SduiBuilderProtoEnumMappings.get().toLua[p1] = ToLuaEntry
	end
	return ToLuaEntry
end

local function camelCaseKeysDeep(List)
	-- upvalues: SduiBuilderProtoEnumMappings (copy), SnakeToCamelFunction (copy), camelCaseKeysDeep (copy)
	if type(List) ~= "table" then
		return List
	end
	local t = {}
	local t1 = {}
	
	for i, value in List do
		if type(i) ~= "string" then
			t1[i] = camelCaseKeysDeep(value)
			continue
		end
		local v1 = nil
		if i == nil then
			v1 = nil
		elseif typeof(i) == "number" then
			v1 = i
		else
			local ToLuaEntry = SduiBuilderProtoEnumMappings.get().toLua[i]
			
			if not ToLuaEntry then
				ToLuaEntry = SnakeToCamelFunction(i)
				SduiBuilderProtoEnumMappings.get().toLua[i] = ToLuaEntry
			end
			v1 = ToLuaEntry
		end
		t[v1] = camelCaseKeysDeep(value)
	end
	return if next(t) == nil then t1 else t
end

return {
	mapLuaEnumFormatToProto = function(Text: string, Text1, p1)
		-- upvalues: SduiBuilderProtoEnumMappings (copy)
		local Text2 = Text1 .. Text
		local ToProtoNameEntry = SduiBuilderProtoEnumMappings.get().toProtoName[Text2]
		
		if ToProtoNameEntry == nil then
			ToProtoNameEntry = Text1 .. string.upper((Text:gsub("(%l)(%u)", "%1_%2")))
			SduiBuilderProtoEnumMappings.get().toProtoName[Text2] = ToProtoNameEntry
		end
		return p1.fromName(ToProtoNameEntry)
	end,
	mapUiComponentTypeToLua = function(p1)
		-- upvalues: SduiBuilderProtoEnumMappings (copy), convertToLuaEnum (copy), SduiComponentTypeModule (copy)
		if p1 == nil then
			return nil
		end
		local ToLuaEntry = SduiBuilderProtoEnumMappings.get().toLua[p1]
		
		if not ToLuaEntry then
			ToLuaEntry = convertToLuaEnum(p1, "UI_COMPONENT_TYPE_", true)
			SduiBuilderProtoEnumMappings.get().toLua[p1] = ToLuaEntry
		end
		return if SduiComponentTypeModule[ToLuaEntry] then SduiComponentTypeModule[ToLuaEntry] else nil
	end,
	mapHydrationContentTypeToLua = function(Text: string)
		-- upvalues: SduiBuilderProtoEnumMappings (copy), SduiDataBindingContentTypeModule (copy)
		if Text == nil then
			return nil
		end
		local ToLuaEntry = SduiBuilderProtoEnumMappings.get().toLua[Text]
		
		if not ToLuaEntry then
			local Match: string? = string.match(Text, "^HYDRATION_CONTENT_TYPE_(.*)")
			ToLuaEntry = if Match then Match:lower():gsub("_(%l)", function(Text: string): string
				return Text:upper()
			end) else Text
			SduiBuilderProtoEnumMappings.get().toLua[Text] = ToLuaEntry
		end
		return if SduiDataBindingContentTypeModule[ToLuaEntry] then SduiDataBindingContentTypeModule[ToLuaEntry] else nil
	end,
	mapActionTypeToLua = function(p1)
		-- upvalues: SduiBuilderProtoEnumMappings (copy), convertToLuaEnum (copy), SduiActionTypeModule (copy)
		if p1 == nil then
			return nil
		end
		local ToLuaEntry = SduiBuilderProtoEnumMappings.get().toLua[p1]
		
		if not ToLuaEntry then
			ToLuaEntry = convertToLuaEnum(p1, "ACTION_TYPE_", true)
			SduiBuilderProtoEnumMappings.get().toLua[p1] = ToLuaEntry
		end
		return if SduiActionTypeModule[ToLuaEntry] then SduiActionTypeModule[ToLuaEntry] else nil
	end,
	mapPropName = function(p1)
		-- upvalues: SduiBuilderProtoEnumMappings (copy), SnakeToCamelFunction (copy)
		if p1 == nil then
			return nil
		end
		if typeof(p1) == "number" then
			return p1
		end
		local ToLuaEntry = SduiBuilderProtoEnumMappings.get().toLua[p1]
		
		if not ToLuaEntry then
			ToLuaEntry = SnakeToCamelFunction(p1)
			SduiBuilderProtoEnumMappings.get().toLua[p1] = ToLuaEntry
		end
		return ToLuaEntry
	end,
	componentTypesByName = SduiComponentTypeModule,
	actionTypesByName = SduiActionTypeModule,
	camelCaseKeysDeep = camelCaseKeysDeep,
	mapProtoEngineEnumToLua = function(p1, p2, Callback)
		-- upvalues: SduiBuilderProtoEnumMappings (copy), convertToLuaEnum (copy)
		if p1 == nil then
			return nil
		end
		local ToLuaEntry = SduiBuilderProtoEnumMappings.get().toLua[p1]
		
		if not ToLuaEntry then
			ToLuaEntry = convertToLuaEnum(p1, p2, true)
			SduiBuilderProtoEnumMappings.get().toLua[p1] = ToLuaEntry
		end
		return if ToLuaEntry then Callback(ToLuaEntry) else nil
	end
}