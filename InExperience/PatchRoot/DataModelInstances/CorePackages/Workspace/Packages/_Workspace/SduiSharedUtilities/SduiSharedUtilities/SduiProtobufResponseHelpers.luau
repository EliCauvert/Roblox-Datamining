local HttpService = game:GetService("HttpService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local GetProtoVariableMapperFunction = require(Parent.SduiCoreSystem).getProtoVariableMapper
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local FFlagSduiHydrationDataCamelCasePropertyKeys = require(Parent.SharedFlags).FFlagSduiHydrationDataCamelCasePropertyKeys
local FFlagSduiPageListContent = require(Parent.SharedFlags).FFlagSduiPageListContent
local FFlagSduiSandboxContentInputData = require(Parent.SharedFlags).FFlagSduiSandboxContentInputData
local FFlagSduiPreserveIarcRatingListsModule = require(script.Parent.Flags.FFlagSduiPreserveIarcRatingLists)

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
	
	for i, value in CamelCaseKeysResult do
		CamelCaseKeysResult[i] = camelCaseKeysDeep(value)
	end
	return CamelCaseKeysResult
end

local function parseListContentPropNames(ListContent)
	-- upvalues: GetProtoVariableMapperFunction (copy)
	local ProtoVariableMapper = GetProtoVariableMapperFunction()
	
	local function _(p2)
		-- upvalues: ProtoVariableMapper (copy)
		return if p2 == nil then nil else ProtoVariableMapper.mapPropName(p2)
	end
	
	local ItemsProp = ListContent.itemsProp
	local MapPropNameResult = if ItemsProp == nil then nil else ProtoVariableMapper.mapPropName(ItemsProp)
	local ItemGapProp = ListContent.itemGapProp
	local MapPropNameResult1 = if ItemGapProp == nil then nil else ProtoVariableMapper.mapPropName(ItemGapProp)
	local GapAfterFirstItemProp = ListContent.gapAfterFirstItemProp
	local MapPropNameResult2 = if GapAfterFirstItemProp == nil then nil else ProtoVariableMapper.mapPropName(GapAfterFirstItemProp)
	local SamePoolItemGapProp = ListContent.samePoolItemGapProp
	
	return {
		itemsProp = MapPropNameResult,
		itemGapProp = MapPropNameResult1,
		gapAfterFirstItemProp = MapPropNameResult2,
		samePoolItemGapProp = if SamePoolItemGapProp == nil then nil else ProtoVariableMapper.mapPropName(SamePoolItemGapProp)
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
	local config = {
		[ProtoVariableMapper.mapPropName(Kind.type)] = camelCaseKeysDeep(Kind.value)
	}
	local FullPage = config.fullPage
	
	if FullPage ~= nil and FullPage.listContent ~= nil then
		FullPage.listContent = parseListContentPropNames(FullPage.listContent)
	end
	return config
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
	local t = {}
	local Values = if typeof(Kind.value) == "table" and typeof(Kind.value.values) == "table" then Kind.value.values else {}
	for i, value in Values do
		t[i] = unwrapSandboxValue(value)
	end
	return t
end

Callback = function(p3)
	-- upvalues: unwrapSandboxValue (copy)
	if typeof(p3) ~= "table" or typeof(p3.fields) ~= "table" then
		return p3
	end
	local t = {}
	
	for i, field in p3.fields do
		t[i] = unwrapSandboxValue(field)
	end
	return t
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
			for _, pageEntry in p4.page_entries do
				local RobloxComponent = pageEntry.page_entry.roblox_component
				local Value = pageEntry.input_data and (pageEntry.input_data.kind and pageEntry.input_data.kind.value)
				
				if FFlagSduiSandboxContentInputData then
					local Kind = pageEntry.input_data and pageEntry.input_data.kind
					
					if Kind and Kind.type == "sandbox_content" then
						Value = Callback(Kind.value)
					end
				end
				local Identifier = pageEntry.page_entry.identifier
				local Category = pageEntry.page_entry.category
				table.insert(List, {
					robloxComponentType = RobloxComponent,
					identifier = if Identifier == "" then nil else Identifier,
					componentInputData = Value,
					title = pageEntry.page_entry.title,
					category = if Category == nil or Category == "" then nil else Category,
					surfacing = parseSurfacing(pageEntry.page_entry.surfacing)
				})
			end
		end
		return List
	end,
	parseHydrationDataFromResponse = function(p5)
		-- upvalues: FFlagSduiPreserveIarcRatingListsModule (copy), FFlagSduiHydrationDataCamelCasePropertyKeys (copy), GetProtoVariableMapperFunction (copy)
		local HydrationData = p5.hydration_data
		
		if HydrationData then
			for i, value in HydrationData do
				for _, value1 in value do
					if FFlagSduiPreserveIarcRatingListsModule and i == "universe" then
						if value1.rating_descriptors and #value1.rating_descriptors == 0 then
							value1.rating_descriptors = nil
						end
						if value1.interactive_elements and #value1.interactive_elements == 0 then
							value1.interactive_elements = nil
						end
						value1.ratingDescriptors = value1.rating_descriptors
						value1.interactiveElements = value1.interactive_elements
					end
					if FFlagSduiHydrationDataCamelCasePropertyKeys then
						local t = {}
						
						for i1, value2 in value1 do
							t[GetProtoVariableMapperFunction().mapPropName(i1)] = value2
						end
						for i2, value3 in t do
							value1[i2] = value3
						end
					else
						for i3, value4 in value1 do
							value1[GetProtoVariableMapperFunction().mapPropName(i3)] = value4
						end
					end
				end
			end
			local ProtoVariableMapper = GetProtoVariableMapperFunction()
			local t = {}
			
			for i4, value5 in HydrationData do
				if value5 then
					t[ProtoVariableMapper.mapPropName(i4)] = value5
				end
			end
			for i5, value6 in t do
				HydrationData[i5] = value6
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
		local t = {}
		
		if p6.templates then
			for i, template in p6.templates do
				Templates1[template.roblox_component] = template.template
				
				if p7 then
					t[template.roblox_component] = i
				end
				Templates[i] = template.template
			end
		end
		return Templates, Templates1, t
	end
}