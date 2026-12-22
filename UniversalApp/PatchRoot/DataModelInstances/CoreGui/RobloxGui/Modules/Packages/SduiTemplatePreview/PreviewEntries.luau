local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent
local HubJsonReadsModule = require(script.Parent.HubJsonReads)
local PreviewPayloadModule = require(script.Parent.PreviewPayload)
local TemplateInspectorModule = require(script.Parent.TemplateInspector)

local function _(p1)
	-- upvalues: HubJsonReadsModule (copy)
	local Identifier = HubJsonReadsModule.textField(HubJsonReadsModule.objectOf(HubJsonReadsModule.field(p1, "pageEntry")) or {}, "identifier")
	
	return if Identifier == nil or Identifier == "" then nil else Identifier
end

return table.freeze({
	usable = function(p1)
		local List = {}
		local P0 = p1 or {}
		for _, value in P0 do
			local PageEntry = value.pageEntry
			
			if PageEntry ~= nil then
				table.insert(List, {
					pageEntry = {
						identifier = PageEntry.identifier,
						robloxComponent = PageEntry.robloxComponent
					},
					inputData = value.inputData
				})
			end
		end
		return List
	end,
	pageEntryOf = function(p2)
		-- upvalues: HubJsonReadsModule (copy)
		return HubJsonReadsModule.objectOf(HubJsonReadsModule.field(p2, "pageEntry")) or {}
	end,
	rctOf = function(p2)
		-- upvalues: HubJsonReadsModule (copy)
		local RobloxComponent = HubJsonReadsModule.textField(HubJsonReadsModule.objectOf(HubJsonReadsModule.field(p2, "pageEntry")) or {}, "robloxComponent")
		
		return if RobloxComponent == nil or RobloxComponent == "" then nil else RobloxComponent
	end,
	labelOf = function(p2, p3): string
		-- upvalues: HubJsonReadsModule (copy)
		local ObjectOfResult = HubJsonReadsModule.objectOf(HubJsonReadsModule.field(p2, "pageEntry")) or {}
		
		return `{HubJsonReadsModule.textField(ObjectOfResult, "identifier") or `#{p3}`} ({HubJsonReadsModule.textField(ObjectOfResult, "robloxComponent") or "?"})`
	end,
	identifierOf = function(p2)
		-- upvalues: HubJsonReadsModule (copy), PreviewPayloadModule (copy)
		local Identifier = HubJsonReadsModule.textField(HubJsonReadsModule.objectOf(HubJsonReadsModule.field(p2, "pageEntry")) or {}, "identifier")
		
		return (if Identifier == nil or Identifier == "" then nil else Identifier) or PreviewPayloadModule.PREVIEW_IDENTIFIER
	end,
	withInput = function(p2, InputData)
		-- upvalues: HubJsonReadsModule (copy)
		local Copy = table.clone(HubJsonReadsModule.objectOf(p2) or {})
		Copy.inputData = InputData
		
		return Copy
	end,
	replaced = function(Tbl, Key, p2)
		if Tbl[Key] == nil then
			return Tbl
		else
			local Copy = table.clone(Tbl)
			Copy[Key] = p2
			
			return Copy
		end
	end,
	withIdentifier = function(Tbl, Key)
		-- upvalues: HubJsonReadsModule (copy), PreviewPayloadModule (copy)
		local Entry = Tbl[Key]
		
		if Entry ~= nil then
			local Identifier = HubJsonReadsModule.textField(HubJsonReadsModule.objectOf(HubJsonReadsModule.field(Entry, "pageEntry")) or {}, "identifier")
			
			if (if Identifier == nil or Identifier == "" then nil else Identifier) == nil then
				local Copy = table.clone(HubJsonReadsModule.objectOf(HubJsonReadsModule.field(Entry, "pageEntry")) or {})
				Copy.identifier = PreviewPayloadModule.PREVIEW_IDENTIFIER
				local Copy1 = table.clone(HubJsonReadsModule.objectOf(Entry) or {})
				Copy1.pageEntry = Copy
				
				if Tbl[Key] == nil then
					return Tbl
				else
					local Copy2 = table.clone(Tbl)
					Copy2[Key] = Copy1
					
					return Copy2
				end
			end
		end
		return Tbl
	end,
	templateEntry = function(RobloxComponent, InputData)
		-- upvalues: PreviewPayloadModule (copy)
		return {
			pageEntry = {
				robloxComponent = RobloxComponent,
				identifier = PreviewPayloadModule.PREVIEW_IDENTIFIER
			},
			inputData = InputData
		}
	end,
	otherTemplateSpecs = function(p2, List, TemplateId, p3)
		-- upvalues: TemplateInspectorModule (copy)
		local List1 = {}
		
		for _, TemplateId1 in List do
			local v1 = p2[TemplateId1]
			
			if v1 ~= nil and TemplateId1 ~= TemplateId then
				local HydrationSpecsFromSchemaResult = TemplateInspectorModule.hydrationSpecsFromSchema(v1, p3)
				
				if #HydrationSpecsFromSchemaResult > 0 then
					table.insert(List1, {
						templateId = TemplateId1,
						specs = HydrationSpecsFromSchemaResult
					})
				end
			end
		end
		return List1
	end
})