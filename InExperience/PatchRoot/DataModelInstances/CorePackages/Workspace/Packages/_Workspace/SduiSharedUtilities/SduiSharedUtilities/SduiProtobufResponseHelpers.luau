-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local HttpService = game:GetService("HttpService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local GetProtoVariableMapperFunction = require(Parent.SduiCoreSystem).getProtoVariableMapper
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local FFlagSduiHydrationDataCamelCasePropertyKeys = require(Parent.SharedFlags).FFlagSduiHydrationDataCamelCasePropertyKeys
local FFlagSduiPageListContent = require(Parent.SharedFlags).FFlagSduiPageListContent
local FFlagSduiSandboxContentInputData = require(Parent.SharedFlags).FFlagSduiSandboxContentInputData

local function decodeProto(p1, p2)
	return p1.decode(if typeof(p2) == "string" then buffer.fromstring(p2) else p2)
end

local function decodeProtobufJson(p1, Buf)
	-- upvalues: HttpService (copy)
	return p1.jsonDecode(HttpService:JSONDecode(if typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf))
end

local function camelCaseKeysDeep(p1)
	-- upvalues: GetProtoVariableMapperFunction (copy), camelCaseKeysDeep (copy)
	if type(p1) ~= "table" then
		return p1
	end
	local CamelCaseKeysResult = GetProtoVariableMapperFunction().camelCaseKeys(p1)
	
	for i, Value in CamelCaseKeysResult do
		CamelCaseKeysResult[i] = camelCaseKeysDeep(Value)
	end
	return CamelCaseKeysResult
end

local function parseListContentPropNames(ListContent)
	-- upvalues: GetProtoVariableMapperFunction (copy)
	local ProtoVariableMapper = GetProtoVariableMapperFunction()
	
	local function map(GapAfterFirstItemProp) --[[ Line: 74 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: ProtoVariableMapper (copy)
		return if GapAfterFirstItemProp == nil then nil else ProtoVariableMapper.mapPropName(GapAfterFirstItemProp)
	end
	
	local ItemsProp = ListContent.itemsProp
	local MapResult = map(ItemsProp)
	local ItemGapProp = ListContent.itemGapProp
	local MapResult1 = map(ItemGapProp)
	local GapAfterFirstItemProp = ListContent.gapAfterFirstItemProp
	local MapResult2 = map(GapAfterFirstItemProp)
	local SamePoolItemGapProp = ListContent.samePoolItemGapProp
	
	return {
		itemsProp = MapResult,
		itemGapProp = MapResult1,
		gapAfterFirstItemProp = MapResult2,
		samePoolItemGapProp = map(SamePoolItemGapProp)
	}
end

local function parseSurfacing(Surfacing)
	-- upvalues: GetProtoVariableMapperFunction (copy), FFlagSduiPageListContent (copy), camelCaseKeysDeep (copy), parseListContentPropNames (copy)
	if not Surfacing or not Surfacing.kind then
		return nil
	end
	local Kind = Surfacing.kind
	
	if Kind.type == nil or Kind.value == nil then
		return nil
	end
	local ProtoVariableMapper = GetProtoVariableMapperFunction()
	
	if not FFlagSduiPageListContent then
		return {
			[ProtoVariableMapper.mapPropName(Kind.type)] = ProtoVariableMapper.camelCaseKeys(Kind.value)
		}
	end
	local Map = {
		[ProtoVariableMapper.mapPropName(Kind.type)] = camelCaseKeysDeep(Kind.value)
	}
	local FullPage = Map.fullPage
	
	if FullPage ~= nil and FullPage.listContent ~= nil then
		FullPage.listContent = parseListContentPropNames(FullPage.listContent)
	end
	return Map
end

local Callback = nil

local function unwrapSandboxValue(p2)
	-- upvalues: Callback (ref), unwrapSandboxValue (copy)
	if typeof(p2) ~= "table" or typeof(p2.kind) ~= "table" then
		return p2
	end
	local Kind = p2.kind
	
	if Kind.type == "null_value" then
		return nil
	end
	if Kind.type == "struct_value" then
		return Callback(Kind.value)
	end
	if Kind.type ~= "list_value" then
		return Kind.value
	end
	local T = {}
	
	for i, Value in if typeof(Kind.value) == "table" and typeof(Kind.value.values) == "table" then Kind.value.values else {} do
		T[i] = unwrapSandboxValue(Value)
	end
	return T
end

Callback = function(p3)
	-- upvalues: unwrapSandboxValue (copy)
	if typeof(p3) ~= "table" or typeof(p3.fields) ~= "table" then
		return p3
	end
	local T = {}
	
	for i, Field in p3.fields do
		T[i] = unwrapSandboxValue(Field)
	end
	return T
end

return {
	decodeProto = decodeProto,
	decodeProtobufJson = decodeProtobufJson,
	makeProtoResponseDecoder = function(p4)
		-- upvalues: decodeProto (copy)
		return function(p5)
			-- upvalues: decodeProto (upval), p4 (copy)
			return decodeProto(p4, p5)
		end
	end,
	makeProtobufJsonResponseDecoder = function(p4)
		-- upvalues: decodeProtobufJson (copy)
		return function(p5)
			-- upvalues: decodeProtobufJson (upval), p4 (copy)
			return decodeProtobufJson(p4, p5)
		end
	end,
	parsePageEntriesFromResponse = function(p4)
		-- upvalues: FFlagSduiSandboxContentInputData (copy), Callback (ref), parseSurfacing (copy)
		local List = {}
		
		if p4.page_entries then
			for _, PageEntry in p4.page_entries do
				local RobloxComponent = PageEntry.page_entry.roblox_component
				local Value = PageEntry.input_data and (PageEntry.input_data.kind and PageEntry.input_data.kind.value)
				
				if FFlagSduiSandboxContentInputData then
					local Kind = PageEntry.input_data and PageEntry.input_data.kind
					
					if Kind and Kind.type == "sandbox_content" then
						Value = Callback(Kind.value)
					end
				end
				local Identifier = PageEntry.page_entry.identifier
				local Category = PageEntry.page_entry.category
				table.insert(List, {
					robloxComponentType = RobloxComponent,
					identifier = if Identifier == "" then nil else Identifier,
					componentInputData = Value,
					title = PageEntry.page_entry.title,
					category = if Category == nil or Category == "" then nil else Category,
					surfacing = parseSurfacing(PageEntry.page_entry.surfacing)
				})
			end
		end
		return List
	end,
	parseHydrationDataFromResponse = function(p5)
		-- upvalues: FFlagSduiHydrationDataCamelCasePropertyKeys (copy), GetProtoVariableMapperFunction (copy)
		local HydrationData = p5.hydration_data
		
		if HydrationData then
			for _, Value in HydrationData do
				for _, Value1 in Value do
					if FFlagSduiHydrationDataCamelCasePropertyKeys then
						local T = {}
						
						for i, Value2 in Value1 do
							T[GetProtoVariableMapperFunction().mapPropName(i)] = Value2
						end
						for i1, Value3 in T do
							Value1[i1] = Value3
						end
					else
						for i2, Value4 in Value1 do
							Value1[GetProtoVariableMapperFunction().mapPropName(i2)] = Value4
						end
					end
				end
			end
			local ProtoVariableMapper = GetProtoVariableMapperFunction()
			local T = {}
			
			for i3, Value5 in HydrationData do
				if Value5 then
					T[ProtoVariableMapper.mapPropName(i3)] = Value5
				end
			end
			for i4, Value6 in T do
				HydrationData[i4] = Value6
			end
		end
		return HydrationData
	end,
	parseLocalizedLiteralsFromResponse = function(p6)
		return if p6.localized_literals then p6.localized_literals else nil
	end,
	parseTemplateEntriesFromResponse = function(p6, p7)
		local Templates = {}
		local Templates1 = {}
		local T = {}
		
		if p6.templates then
			for i, Template in p6.templates do
				Templates1[Template.roblox_component] = Template.template
				
				if p7 then
					T[Template.roblox_component] = i
				end
				Templates[i] = Template.template
			end
		end
		return Templates, Templates1, T
	end
}