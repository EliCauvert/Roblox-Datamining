local _ = script:FindFirstAncestor("SduiPage").Parent

local function _(p1)
	return if typeof(p1) == "string" and p1 ~= "" then p1 else nil
end

local _ = function(p1)
	return if typeof(p1) == "table" then p1 else nil
end

return table.freeze({
	readNextPageToken = function(p1, p2)
		local Path: string = p2.path
		
		if Path then
			local v1 = p1
			
			for i in string.gmatch(Path, "[^%.]+") do
				local v2 = if typeof(v1) == "table" then v1 else nil
				
				if v2 == nil then
					return nil
				end
				v1 = v2[i]
			end
			return if typeof(v1) == "string" and v1 ~= "" then v1 else nil
		else
			local PageEntries = p1.page_entries
			local PageEntries1 = if typeof(PageEntries) == "table" then PageEntries else nil
			
			if PageEntries1 == nil then
				return nil
			end
			local Value = nil
			for _, value in PageEntries1 do
				local v3 = if typeof(value) == "table" then value else nil
				local PageEntry = v3 and v3.page_entry
				local PageEntry1 = if typeof(PageEntry) == "table" then PageEntry else nil
				
				if PageEntry1 and PageEntry1.identifier == p2.pageEntry then
					local InputData = v3 and v3.input_data
					local InputData1 = if typeof(InputData) == "table" then InputData else nil
					local Kind = InputData1 and InputData1.kind
					local Kind1 = if typeof(Kind) == "table" then Kind else nil
					local Value1 = Kind1 and Kind1.value
					local Value11 = if typeof(Value1) == "table" then Value1 else nil
					Value = Value11
					
					if Value then
						local Entry = Value11[p2.field]
						Value = if typeof(Entry) == "string" and Entry ~= "" then Entry else nil
					end
					if Value then
						return Value
					end
				end
			end
			return nil
		end
	end,
	addSduiProtocolFields = function(p3, p4, Tbl, p5)
		local Copy = table.clone(Tbl)
		
		if p5 and p3.pagination then
			Copy[p3.pagination.requestField] = p5
		end
		local IsProtoJson = p3.bodyForm == "protoJson"
		
		if p3.enableTemplateCache then
			local CachedTemplateIdsResult = p4.cachedTemplateIds()
			
			if IsProtoJson then
				if next(CachedTemplateIdsResult) ~= nil then
					Copy.cachedRobloxComponentToTemplateId = CachedTemplateIdsResult
				end
			else
				Copy.cached_roblox_component_to_template_id = CachedTemplateIdsResult
			end
		end
		if p3.clientCapabilities then
			local ClientCapabilitiesResult = p4.clientCapabilities()
			
			if IsProtoJson then
				Copy.clientCapabilities = ClientCapabilitiesResult:jsonEncode()
				
				return Copy
			end
			Copy.client_capabilities = ClientCapabilitiesResult
		end
		return Copy
	end
})