local _ = script:FindFirstAncestor("SduiTemplatePreview")

local function _(Text: string): string
	return (string.gsub(string.gsub(string.lower(Text), "[^%w]", ""), "^displaylocation", ""))
end

local _ = function(Text: string): boolean
	return string.gsub(string.gsub(string.lower(Text), "[^%w]", ""), "^displaylocation", "") == "global"
end

local _ = function(Text: string): string
	return string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)
end

local function displayLocations(Configuration)
	local List = {}
	local Configuration1 = Configuration or {}
	for i in Configuration1 do
		if i ~= "" then
			table.insert(List, i)
		end
	end
	table.sort(List, function(Text: string, Text1: string): boolean
		return if string.gsub(string.gsub(string.lower(Text), "[^%w]", ""), "^displaylocation", "") == "global" == (string.gsub(string.gsub(string.lower(Text1), "[^%w]", ""), "^displaylocation", "") == "global") then Text < Text1 else not (string.gsub(string.gsub(string.lower(Text), "[^%w]", ""), "^displaylocation", "") == "global")
	end)
	
	return List
end

local function blockFor(List, Text: string)
	for i, value in List do
		if string.gsub(string.gsub(string.lower(i), "[^%w]", ""), "^displaylocation", "") == string.gsub(string.gsub(string.lower(Text), "[^%w]", ""), "^displaylocation", "") then
			return value
		end
	end
	return nil
end

local function collect(Configuration, p1, Callback)
	-- upvalues: blockFor (copy)
	if Configuration == nil then
		return {}, "Mapping source has no display locations"
	end
	local t = {}
	local BlockForResult = blockFor(Configuration, p1)
	
	local function _(p2)
		-- upvalues: Callback (copy), t (copy)
		if p2 ~= nil then
			for Text, value in Callback(p2) do
				t[string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)] = value
			end
		end
	end
	
	local Global = blockFor(Configuration, "Global")
	
	if Global ~= nil then
		for Text, value in Callback(Global) do
			t[string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)] = value
		end
	end
	if BlockForResult ~= nil then
		for Text1, value1 in Callback(BlockForResult) do
			t[string.upper((string.sub(Text1, 1, 1))) .. string.sub(Text1, 2)] = value1
		end
	end
	if BlockForResult == nil and next(t) == nil then
		return {}, `No mapping for display location '{p3}'`
	else
		return t, nil
	end
end

local _ = function(p3)
	local DraftConfig = p3.draftConfig
	
	return if DraftConfig == nil then nil else DraftConfig.configuration
end

return table.freeze({
	displayLocationsFromDraftConfig = function(p3)
		-- upvalues: displayLocations (copy)
		local DraftConfig = p3.draftConfig
		
		return (displayLocations(if DraftConfig == nil then nil else DraftConfig.configuration))
	end,
	displayLocationsFromTemplateIdMappings = function(p3)
		-- upvalues: displayLocations (copy)
		return (displayLocations(p3.displayLocationMappings))
	end,
	pickDisplayLocation = function(Entry, Text: string)
		if Text then
			for _, value in Entry do
				if string.gsub(string.gsub(string.lower(value), "[^%w]", ""), "^displaylocation", "") == string.gsub(string.gsub(string.lower(Text), "[^%w]", ""), "^displaylocation", "") then
					return value
				end
			end
		end
		return Entry[1]
	end,
	fromDraftConfig = function(p3, p4)
		-- upvalues: collect (copy)
		local DraftConfig = p3.draftConfig
		
		return collect(if DraftConfig == nil then nil else DraftConfig.configuration, p4, function(p5)
			local FallbackTemplateIds = {}
			local Defaults = p5.defaults or {}
			for i, default in Defaults do
				if typeof(default.fallbackTemplateId) == "string" then
					FallbackTemplateIds[i] = default.fallbackTemplateId
				end
			end
			return FallbackTemplateIds
		end)
	end,
	fromTemplateIdMappings = function(p5, p6)
		-- upvalues: collect (copy)
		return collect(p5.displayLocationMappings, p6, function(p7)
			return p7.componentTypeToTemplateId or {}
		end)
	end,
	fromIndexEntries = function(List)
		local t = {}
		
		for _, value in List do
			for _, robloxComponent in value.robloxComponents do
				local Text = string.upper((string.sub(robloxComponent, 1, 1))) .. string.sub(robloxComponent, 2)
				t[Text] = t[Text] or value.templateId
			end
		end
		return t
	end,
	merge = function(List)
		local t = {}
		
		for _, value in List do
			for Text, value1 in value do
				t[string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)] = value1
			end
		end
		return t
	end,
	resolveTemplateId = function(p5, Text: string)
		if Text == "" then
			return nil
		else
			local v1 = p5[string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)]
			
			return if v1 == "" then nil else v1
		end
	end,
	pin = function(Tbl, Text: string, p5)
		local v1 = nil
		if Text == "" then
			v1 = nil
		else
			local Entry = Tbl[string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)]
			v1 = if Entry == "" then nil else Entry
		end
		if v1 == p5 then
			return Tbl
		else
			local Copy = table.clone(Tbl)
			Copy[string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)] = p5
			
			return Copy
		end
	end
})