local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent
local HubJsonReadsModule = require(script.Parent.HubJsonReads)

local function _(Text: string): string
	return (string.gsub(Text, "_(%w)", string.upper))
end

local _ = function(p1): boolean
	-- upvalues: HubJsonReadsModule (copy)
	if p1 == nil or p1 == "" then
		return false
	else
		local ObjectOfResult = HubJsonReadsModule.objectOf(p1)
		
		return ObjectOfResult == nil or next(ObjectOfResult) ~= nil
	end
end

local function inputValueAt(InputData, Text: string)
	-- upvalues: HubJsonReadsModule (copy)
	local ObjectOfResult = HubJsonReadsModule.objectOf(InputData)
	local FieldResult = nil
	
	if ObjectOfResult == nil then
		FieldResult = nil
	else
		local _
		_, FieldResult = next(ObjectOfResult)
	end
	for _, value in string.split(Text, ".") do
		if typeof(FieldResult) ~= "table" then
			return nil
		end
		FieldResult = HubJsonReadsModule.field(FieldResult, (string.gsub(value, "_(%w)", string.upper)))
	end
	return FieldResult
end

local _ = function(p1)
	return if typeof(p1) == "string" then if p1 == "" then nil else p1 elseif typeof(p1) == "number" or typeof(p1) == "boolean" then tostring(p1) else nil
end

local _ = function(p1, p2)
	-- upvalues: HubJsonReadsModule (copy)
	return HubJsonReadsModule.objectOf(HubJsonReadsModule.field(p1, p2)) or {}
end

return table.freeze({
	inputKind = function(p1)
		-- upvalues: HubJsonReadsModule (copy)
		local ObjectOfResult = HubJsonReadsModule.objectOf(p1)
		
		if ObjectOfResult == nil then
			return nil, nil
		else
			local Key, Value = next(ObjectOfResult)
			
			return Key, Value
		end
	end,
	neededInputPaths = function(List, List1)
		local t = {}
		local List2 = {}
		
		for _, value in List1 do
			t[value.key] = true
			
			if (value.idKind == "inputPath" or value.idKind == "default") and value.idValue ~= "" and not table.find(List2, value.idValue) then
				table.insert(List2, value.idValue)
			end
		end
		for _, value1 in List do
			if not t[string.split(value1, ".")[1]] and not table.find(List2, value1) then
				table.insert(List2, value1)
			end
		end
		return List2
	end,
	pathStatus = function(p1, p2): string
		-- upvalues: inputValueAt (copy), HubJsonReadsModule (copy)
		local InputValueAtResult = inputValueAt(p1, p2)
		local v1 = nil
		
		if InputValueAtResult == nil or InputValueAtResult == "" then
			v1 = false
		else
			local ObjectOfResult = HubJsonReadsModule.objectOf(InputValueAtResult)
			v1 = ObjectOfResult == nil or next(ObjectOfResult) ~= nil
		end
		return if v1 then "set" else "empty"
	end,
	defaultInputFor = function(_)
		return {
			[string.gsub("static_content", "_(%w)", string.upper)] = {}
		}
	end,
	hydrationReads = function(p1)
		-- upvalues: HubJsonReadsModule (copy), inputValueAt (copy)
		local List = {}
		local t = {}
		
		local function add(Root, p2)
			-- upvalues: t (copy), p1 (copy), HubJsonReadsModule (upval), inputValueAt (upval), List (copy)
			for _, spec in Root.specs do
				local Text: string = `{Root.templateId}\0{spec.mapKey}\0{spec.idKind}\0{spec.idValue}`
				
				if not t[Text] then
					t[Text] = true
					local Replaced = string.gsub(spec.mapKey, "_(%w)", string.upper)
					local ObjectOfResult = HubJsonReadsModule.objectOf(HubJsonReadsModule.field(p1.hydrationData, Replaced)) or {}
					local Id = nil
					local Missing = "noId"
					local Text1 = nil
					
					if spec.idKind == "literal" then
						local IdValue = spec.idValue
						Id = if typeof(IdValue) == "string" then if IdValue == "" then nil else IdValue elseif typeof(IdValue) == "number" or typeof(IdValue) == "boolean" then tostring(IdValue) else nil
						Text1 = `id "{spec.idValue}"`
					elseif spec.idValue == "" then
						Text1 = "no default id path"
					else
						local DefaultInput: string = if spec.idKind == "default" then "default input" else "input"
						
						if p2 then
							local InputValueAtResult = inputValueAt(p1.inputData, spec.idValue)
							Id = if typeof(InputValueAtResult) == "string" then if InputValueAtResult == "" then nil else InputValueAtResult elseif typeof(InputValueAtResult) == "number" or typeof(InputValueAtResult) == "boolean" then tostring(InputValueAtResult) else nil
							Text1 = `{DefaultInput} {spec.idValue}`
						else
							Text1 = `its {DefaultInput} {spec.idValue}`
							Missing = "perItem"
						end
					end
					if Id ~= nil then
						Missing = if ObjectOfResult[Id] == nil then "missing" else "present"
					end
					local EntityCount = 0
					
					for _ in ObjectOfResult do
						EntityCount += 1
					end
					table.insert(List, {
						mapKey = spec.mapKey,
						jsonKey = Replaced,
						readBy = Root.templateId,
						id = Id,
						idSource = Text1,
						status = Missing,
						entityCount = EntityCount
					})
				end
			end
		end
		
		if p1.root then
			add(p1.root, true)
		end
		for _, other in p1.others do
			add(other, false)
		end
		return List
	end
})