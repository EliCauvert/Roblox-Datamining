local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent
local HubJsonReadsModule = require(script.Parent.HubJsonReads)
local FieldFunction = HubJsonReadsModule.field
local TextFieldFunction = HubJsonReadsModule.textField
local ValuesOfFunction = HubJsonReadsModule.valuesOf

local function _(p1)
	-- upvalues: TextFieldFunction (copy), FieldFunction (copy)
	return TextFieldFunction(FieldFunction(p1, "kind"), "type")
end

local function kindValueOf(p1)
	-- upvalues: FieldFunction (copy)
	return FieldFunction(FieldFunction(p1, "kind"), "value")
end

local _ = function(p1)
	-- upvalues: TextFieldFunction (copy)
	return TextFieldFunction(p1, "roblox_component") or (TextFieldFunction(p1, "robloxComponent") or "")
end

local _ = function(p1): boolean
	-- upvalues: FieldFunction (copy)
	return FieldFunction(p1, "inline_component") ~= nil or FieldFunction(p1, "inlineComponent") ~= nil
end

local _ = function(List, Value)
	if Value ~= "" and not table.find(List, Value) then
		table.insert(List, Value)
	end
end

local function translationRefOf(Key)
	-- upvalues: TextFieldFunction (copy)
	local Namespace = TextFieldFunction(Key, "namespace")
	local Key1 = TextFieldFunction(Key, "key")
	local MapKey = TextFieldFunction(Key, "map_key") or TextFieldFunction(Key, "mapKey")
	
	return if Namespace == nil or Namespace == "" or Key1 == nil or Key1 == "" or MapKey == nil or MapKey == "" then nil else { namespace = Namespace, key = Key1, mapKey = MapKey }
end

local config = {
	responsive = true,
	policy = true,
	clientPageScope = true,
	capability = true
}

local _ = function(Text: string, List)
	-- upvalues: config (copy)
	if typeof(Text) ~= "string" or Text == "" or config[string.split(Text, ".")[1]] then return end
	if Text ~= "" and not table.find(List, Text) then
		table.insert(List, Text)
	end
end

local config1 = {
	component_list = true,
	componentList = true,
	array_map = true,
	arrayMap = true
}

local function collectItemRobloxComponents(p1, List)
	-- upvalues: TextFieldFunction (copy), ValuesOfFunction (copy), FieldFunction (copy)
	local RobloxComponent = TextFieldFunction(p1, "roblox_component") or (TextFieldFunction(p1, "robloxComponent") or "")
	
	if RobloxComponent ~= "" and not table.find(List, RobloxComponent) then
		table.insert(List, RobloxComponent)
	end
	local ItemOverrides = FieldFunction(p1, "item_overrides") or FieldFunction(p1, "itemOverrides")
	for _, value in ValuesOfFunction(ItemOverrides) do
		local RobloxComponent1 = TextFieldFunction(value, "roblox_component") or (TextFieldFunction(value, "robloxComponent") or "")
		
		if RobloxComponent1 ~= "" and not table.find(List, RobloxComponent1) then
			table.insert(List, RobloxComponent1)
		end
	end
	for _, value1 in ValuesOfFunction(FieldFunction(p1, "items")) do
		local RobloxComponent2 = TextFieldFunction(value1, "roblox_component") or (TextFieldFunction(value1, "robloxComponent") or "")
		
		if RobloxComponent2 ~= "" and not table.find(List, RobloxComponent2) then
			table.insert(List, RobloxComponent2)
		end
	end
	local DefaultItem = FieldFunction(p1, "default_item") or FieldFunction(p1, "defaultItem")
	local RobloxComponent3 = TextFieldFunction(DefaultItem, "roblox_component") or (TextFieldFunction(DefaultItem, "robloxComponent") or "")
	
	if RobloxComponent3 ~= "" and not table.find(List, RobloxComponent3) then
		table.insert(List, RobloxComponent3)
	end
end

local function bindingPathFromSource(Source)
	-- upvalues: TextFieldFunction (copy)
	if typeof(Source) == "string" and Source ~= "" then
		return Source
	end
	if typeof(Source) ~= "table" then
		return nil
	end
	if TextFieldFunction(Source, "type") == "binding_path" then
		local Value = TextFieldFunction(Source, "value")
		
		if Value ~= nil and Value ~= "" then
			return Value
		end
	end
	local BindingPath = TextFieldFunction(Source, "binding_path") or TextFieldFunction(Source, "bindingPath")
	
	return if BindingPath == nil or BindingPath == "" then nil else BindingPath
end

local function visitCondition(Condition, List, Callback: (any) -> ())
	-- upvalues: TextFieldFunction (copy), FieldFunction (copy), config (copy), ValuesOfFunction (copy), visitCondition (copy)
	if typeof(Condition) ~= "table" then return end
	local Type = TextFieldFunction(FieldFunction(Condition, "kind"), "type") or TextFieldFunction(Condition, "type")
	local Value = FieldFunction(FieldFunction(Condition, "kind"), "value")
	
	if Value == nil and FieldFunction(Condition, "field") ~= nil then
		Value = Condition
	end
	if typeof(Value) ~= "table" then
		Value = Condition
	end
	local Field: string = TextFieldFunction(Value, "field")
	
	if Field ~= nil and typeof(Field) == "string" and Field ~= "" and not config[string.split(Field, ".")[1]] and Field ~= "" and not table.find(List, Field) then
		table.insert(List, Field)
	end
	for _, value in ValuesOfFunction(FieldFunction(Value, "conditions")) do
		visitCondition(value, List, Callback)
	end
	if Type == nil then
		Callback(Condition)
	end
end

local function pick(Shared, Text: string)
	-- upvalues: FieldFunction (copy)
	local FieldResult = FieldFunction(Shared, Text)
	
	return if FieldResult == nil then FieldFunction(Shared, (string.gsub(string.gsub(Text, "(%u)", function(Text: string): string
		return "_" .. string.lower(Text)
	end), "^_", ""))) else FieldResult
end

local function rootComponentValue(p2)
	-- upvalues: TextFieldFunction (copy), FieldFunction (copy), kindValueOf (copy), ValuesOfFunction (copy)
	if typeof(p2) ~= "table" then
		return nil
	end
	if TextFieldFunction(FieldFunction(p2, "kind"), "type") ~= nil then
		return kindValueOf(p2)
	end
	for _, value in ValuesOfFunction(p2) do
		if typeof(FieldFunction(value, "props")) == "table" then
			return value
		end
	end
	return nil
end

local config2 = { MARKETPLACE_CATALOG_SORT = "catalog_sort" }

local _ = function(Text: string)
	-- upvalues: config2 (copy)
	if string.sub(Text, 1, 23) == "HYDRATION_CONTENT_TYPE_" then
		local Segment = string.sub(Text, 24)
		
		return if Segment == "" or Segment == "INVALID" then nil else config2[Segment] or string.lower(Segment)
	else
		return nil
	end
end

local _ = function(Text: string): string
	return (string.gsub(string.lower((string.sub(Text, 24))), "_(%w)", string.upper))
end

local function idOf(IdBinding)
	-- upvalues: FieldFunction (copy), TextFieldFunction (copy)
	if typeof(IdBinding) ~= "table" then
		return "default", ""
	end
	local Kind = FieldFunction(IdBinding, "kind")
	
	if typeof(Kind) == "table" then
		return if TextFieldFunction(Kind, "type") == "input_path" then "inputPath" else "literal", TextFieldFunction(Kind, "value") or ""
	end
	local InputPath = TextFieldFunction(IdBinding, "inputPath") or TextFieldFunction(IdBinding, "input_path")
	
	if InputPath ~= nil then
		return "inputPath", InputPath
	end
	local Literal = TextFieldFunction(IdBinding, "literal")
	
	if Literal == nil then
		return "default", ""
	else
		return "literal", Literal
	end
end

return table.freeze({
	inspect = function(p3)
		-- upvalues: translationRefOf (copy), TextFieldFunction (copy), FieldFunction (copy), config (copy), bindingPathFromSource (copy), collectItemRobloxComponents (copy), ValuesOfFunction (copy), visitCondition (copy), config1 (copy)
		local BindingPaths = {}
		local ItemBindingPaths = {}
		local List = {}
		local TranslationRefs = {}
		local config2 = {
			bindingPaths = BindingPaths,
			itemBindingPaths = ItemBindingPaths,
			nestedRobloxComponents = List,
			translationRefs = TranslationRefs
		}
		
		if typeof(p3) == "table" then
			local t = {}
			local t1 = {}
			local Flag = false
			local Flag1 = false
			local BindingPaths1 = BindingPaths
			local Callback = nil
			
			local function _(p4, p5, p6)
				-- upvalues: Flag (ref), Flag1 (ref), BindingPaths1 (ref), ItemBindingPaths (copy), BindingPaths (copy), Callback (ref)
				local Flag2 = Flag
				local Flag3 = Flag1
				local BindingPaths2 = BindingPaths1
				Flag = p5
				Flag1 = p6
				BindingPaths1 = if Flag1 then ItemBindingPaths else BindingPaths
				Callback(p4)
				Flag = Flag2
				Flag1 = Flag3
				BindingPaths1 = BindingPaths2
			end
			
			Callback = function(Key)
				-- upvalues: t1 (copy), translationRefOf (upval), t (copy), TranslationRefs (copy), List (copy), TextFieldFunction (upval), FieldFunction (upval), BindingPaths1 (ref), config (upval), bindingPathFromSource (upval), collectItemRobloxComponents (upval), ValuesOfFunction (upval), Callback (ref), visitCondition (upval), config1 (upval), Flag1 (ref), Flag (ref), ItemBindingPaths (copy), BindingPaths (copy)
				if typeof(Key) ~= "table" or t1[Key] then return end
				t1[Key] = true
				local TranslationRefOfResult = translationRefOf(Key)
				
				if TranslationRefOfResult and not t[TranslationRefOfResult.mapKey] then
					t[TranslationRefOfResult.mapKey] = true
					table.insert(TranslationRefs, TranslationRefOfResult)
				end
				local RobloxComponent = TextFieldFunction(Key, "roblox_component") or (TextFieldFunction(Key, "robloxComponent") or "")
				
				if RobloxComponent ~= "" and not table.find(List, RobloxComponent) then
					table.insert(List, RobloxComponent)
				end
				local BindingPath = FieldFunction(Key, "binding_path") or FieldFunction(Key, "bindingPath")
				local List2 = BindingPaths1
				
				if typeof(BindingPath) == "string" and BindingPath ~= "" and not config[string.split(BindingPath, ".")[1]] and BindingPath ~= "" and not table.find(List2, BindingPath) then
					table.insert(List2, BindingPath)
				end
				local Type = TextFieldFunction(FieldFunction(Key, "kind"), "type")
				
				if Type ~= nil then
					local Value: string = FieldFunction(FieldFunction(Key, "kind"), "value")
					
					if Type == "binding_path" then
						local List4 = BindingPaths1
						
						if typeof(Value) == "string" and Value ~= "" and not config[string.split(Value, ".")[1]] and Value ~= "" and not table.find(List4, Value) then
							table.insert(List4, Value)
						end
					elseif (Type == "component_list" or Type == "componentList" or Type == "item_list" or Type == "itemList") and typeof(Value) == "table" then
						local BindingPathFromSourceResult = bindingPathFromSource(FieldFunction(Value, "source")) or bindingPathFromSource(Value)
						local List3 = BindingPaths1
						
						if typeof(BindingPathFromSourceResult) == "string" and BindingPathFromSourceResult ~= "" and not config[string.split(BindingPathFromSourceResult, ".")[1]] and BindingPathFromSourceResult ~= "" and not table.find(List3, BindingPathFromSourceResult) then
							table.insert(List3, BindingPathFromSourceResult)
						end
						collectItemRobloxComponents(Value, List)
					elseif Type == "array_map" and typeof(Value) == "table" then
						local BindingPath1 = FieldFunction(Value, "binding_path") or FieldFunction(Value, "bindingPath")
						local List1 = BindingPaths1
						
						if typeof(BindingPath1) == "string" and BindingPath1 ~= "" and not config[string.split(BindingPath1, ".")[1]] and (BindingPath1 ~= "" and not table.find(List1, BindingPath1)) then
							table.insert(List1, BindingPath1)
						end
						collectItemRobloxComponents(Value, List)
					elseif Type == "format" and typeof(Value) == "table" then
						for _, value1 in ValuesOfFunction(FieldFunction(Value, "args")) do
							Callback(value1)
						end
					elseif Type == "conditional" and typeof(Value) == "table" then
						for _, value2 in ValuesOfFunction(FieldFunction(Value, "options")) do
							if typeof(value2) == "table" then
								if FieldFunction(value2, "condition") ~= nil then
									visitCondition(FieldFunction(value2, "condition"), BindingPaths1, Callback)
								end
								Callback(value2)
							end
						end
					end
					if typeof(Value) == "table" then
						local RobloxComponent1 = TextFieldFunction(Value, "roblox_component") or (TextFieldFunction(Value, "robloxComponent") or "")
						
						if RobloxComponent1 ~= "" and (FieldFunction(Value, "inline_component") == nil and FieldFunction(Value, "inlineComponent") == nil and RobloxComponent1 ~= "" and not table.find(List, RobloxComponent1)) then
							table.insert(List, RobloxComponent1)
						end
					end
				end
				local IsEntry: boolean = Type ~= nil and config1[Type] == true
				for i, value in Key do
					if i ~= "descriptor" then
						if IsEntry then
							local Flag2: boolean = Flag
							local Flag3: boolean = Flag1
							local BindingPaths2 = BindingPaths1
							Flag = true
							BindingPaths1 = if Flag1 then ItemBindingPaths else BindingPaths
							Callback(value)
							Flag = Flag2
							Flag1 = Flag3
							BindingPaths1 = BindingPaths2
						elseif Flag and (i == "inline_component" or i == "inlineComponent") then
							local Flag4: boolean = Flag
							local Flag5: boolean = Flag1
							local BindingPaths3 = BindingPaths1
							Flag = false
							Flag1 = true
							BindingPaths1 = if Flag1 then ItemBindingPaths else BindingPaths
							Callback(value)
							Flag = Flag4
							Flag1 = Flag5
							BindingPaths1 = BindingPaths3
						else
							Callback(value)
						end
					end
				end
			end
			
			Callback(p3)
			
			return config2
		else
			return config2
		end
	end,
	hydrationSpecsFromSchema = function(p4, Callback)
		-- upvalues: pick (copy), rootComponentValue (copy), ValuesOfFunction (copy), TextFieldFunction (copy), config2 (copy), idOf (copy), FieldFunction (copy)
		local List = {}
		
		for _, value in ValuesOfFunction((pick(pick(rootComponentValue(p4), "shared"), "data"))) do
			local ContentType = TextFieldFunction(value, "content_type") or TextFieldFunction(value, "contentType")
			local MapKey = nil
			
			if ContentType == nil then
				MapKey = nil
			elseif string.sub(ContentType, 1, 23) == "HYDRATION_CONTENT_TYPE_" then
				local Segment = string.sub(ContentType, 24)
				MapKey = if Segment == "" or Segment == "INVALID" then nil else config2[Segment] or string.lower(Segment)
			else
				MapKey = nil
			end
			if ContentType ~= nil and MapKey ~= nil then
				local IdOfResult, IdOfResult2 = idOf(FieldFunction(value, "id_binding") or FieldFunction(value, "idBinding"))
				local Alias = TextFieldFunction(value, "alias") or ""
				local Replaced = string.gsub(string.lower((string.sub(ContentType, 24))), "_(%w)", string.upper)
				
				if IdOfResult == "default" then
					local CallbackResult = Callback(Replaced)
					IdOfResult2 = if CallbackResult then table.concat(CallbackResult, ".") else ""
				end
				table.insert(List, {
					mapKey = MapKey,
					key = if Alias == "" then Replaced else Alias,
					idKind = IdOfResult,
					idValue = IdOfResult2,
					alias = Alias
				})
			end
		end
		return List
	end
})