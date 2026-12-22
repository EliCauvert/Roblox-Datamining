local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local HubJsonReadsModule = require(script.Parent.HubJsonReads)
local MappingResolverModule = require(script.Parent.MappingResolver)
local TemplateInspectorModule = require(script.Parent.TemplateInspector)

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.ServiceContractsProto).apppageplatform.shared
end

local function decodePageEntry(p1)
	-- upvalues: Parent (copy)
	local JsonDecodeResult = require(Parent.ServiceContractsProto).apppageplatform.shared.page_entry_content.UniversalPageEntry.jsonDecode(p1)
	local Kind = (if JsonDecodeResult.input_data == nil then nil else JsonDecodeResult.input_data.kind) or { type = "static_content", value = {} }
	
	return {
		page_entry = JsonDecodeResult.page_entry or {},
		kind = Kind,
		input_data = { kind = Kind }
	}
end

local _ = function(p1)
	-- upvalues: HubJsonReadsModule (copy)
	return HubJsonReadsModule.textField(HubJsonReadsModule.field(p1, "pageEntry"), "robloxComponent") or ""
end

local function visitInputRcts(InputData, Callback: (any) -> ())
	-- upvalues: visitInputRcts (copy)
	if typeof(InputData) ~= "table" then return end
	for i, value in InputData do
		if i == "robloxComponent" and typeof(value) == "string" then
			Callback(value)
		else
			visitInputRcts(value, Callback)
		end
	end
end

local function reachable(p1)
	-- upvalues: HubJsonReadsModule (copy), visitInputRcts (copy), MappingResolverModule (copy), TemplateInspectorModule (copy)
	local config = { rcts = {}, templateIds = {} }
	local t = {}
	local List = {}
	
	local function visit(Key)
		-- upvalues: t (copy), List (copy)
		if Key ~= "" and not t[Key] then
			t[Key] = true
			table.insert(List, Key)
		end
	end
	
	for _, pageEntry in p1.pageEntries do
		local RobloxComponent = HubJsonReadsModule.textField(HubJsonReadsModule.field(pageEntry, "pageEntry"), "robloxComponent") or ""
		
		if RobloxComponent ~= "" and not t[RobloxComponent] then
			t[RobloxComponent] = true
			table.insert(List, RobloxComponent)
		end
	end
	for _, pageEntry1 in p1.pageEntries do
		visitInputRcts(HubJsonReadsModule.field(pageEntry1, "inputData"), visit)
	end
	local Count = 1
	while List[Count] do
		local Entry = List[Count]
		Count += 1
		local ResolveTemplateIdResult = MappingResolverModule.resolveTemplateId(p1.rctMap, Entry) or (if p1.schemas[Entry] == nil then nil else Entry)
		table.insert(config.rcts, { rct = Entry, templateId = ResolveTemplateIdResult })
		
		if not ResolveTemplateIdResult or table.find(config.templateIds, ResolveTemplateIdResult) then continue end
		table.insert(config.templateIds, ResolveTemplateIdResult)
		local Schema = p1.schemas[ResolveTemplateIdResult]
		
		if Schema == nil then continue end
		for _, nestedRobloxComponent in TemplateInspectorModule.inspect(Schema).nestedRobloxComponents do
			if nestedRobloxComponent ~= "" and not t[nestedRobloxComponent] then
				t[nestedRobloxComponent] = true
				table.insert(List, nestedRobloxComponent)
			end
		end
	end
	return config
end

local _ = function(p2)
	return { payload = nil, unresolvedRcts = {}, error = p2 }
end

return table.freeze({
	PREVIEW_IDENTIFIER = "preview",
	pageEntriesError = function(List): string?
		if typeof(List) ~= "table" then
			return "Page entries must be a JSON array of { pageEntry, inputData }"
		end
		local Count = 0
		
		for i in List do
			Count += 1
		end
		if Count ~= #List then
			return "Page entries must be a JSON array of { pageEntry, inputData }"
		end
		for i, value in List do
			if typeof(value) ~= "table" then
				return `Page entry {i} must be an object with pageEntry and inputData`
			end
		end
		return nil
	end,
	reachable = reachable,
	nextFetchTargets = function(p2)
		-- upvalues: reachable (copy)
		local List = {}
		
		for _, templateId in reachable(p2).templateIds do
			if p2.schemas[templateId] == nil and not p2.failedIds[templateId] then
				table.insert(List, templateId)
			end
		end
		return List
	end,
	rootRobloxComponent = function(List, p3)
		local List1 = {}
		
		for i, value in List do
			if value == p3 then
				table.insert(List1, i)
			end
		end
		table.sort(List1)
		
		return List1[1] or p3
	end,
	assemble = function(p4)
		-- upvalues: HubJsonReadsModule (copy), decodePageEntry (copy), Parent (copy), reachable (copy)
		if #p4.pageEntries == 0 then
			return {
				payload = nil,
				error = "No page entries to seed",
				unresolvedRcts = {}
			}
		end
		local Page_entries = {}
		local Result = nil
		
		for i, pageEntry in p4.pageEntries do
			if (HubJsonReadsModule.textField(HubJsonReadsModule.field(pageEntry, "pageEntry"), "robloxComponent") or "") == "" then
				return {
					payload = nil,
					unresolvedRcts = {},
					error = `Decode failed: Page entry {i} has no robloxComponent`
				}
			end
			local Success
			Success, Result = pcall(decodePageEntry, pageEntry)
			
			if not Success then
				return {
					payload = nil,
					unresolvedRcts = {},
					error = `Decode failed: {Result}`
				}
			end
			table.insert(Page_entries, Result)
		end
		local Success1, Result1 = pcall(function()
			-- upvalues: Parent (upval), p4 (copy)
			return require(Parent.ServiceContractsProto).apppageplatform.shared.hydration_content.HydrationContent.jsonDecode(p4.hydrationData or {})
		end)
		
		if not Success1 then
			return {
				payload = nil,
				unresolvedRcts = {},
				error = `Decode failed: {Result1}`
			}
		end
		local ReachableResult = reachable(p4)
		local Templates = {}
		
		for _, templateId in ReachableResult.templateIds do
			local Schema = p4.schemas[templateId]
			
			if Schema ~= nil then
				Templates[templateId] = { roblox_component = templateId, template = Schema }
			end
		end
		local UnresolvedRcts = {}
		
		for _, rct in ReachableResult.rcts do
			local Schema = if rct.templateId then p4.schemas[rct.templateId] else nil
			
			if Schema and rct.rct ~= rct.templateId then
				Templates["preview-rct:" .. rct.rct] = { roblox_component = rct.rct, template = Schema }
			elseif rct.templateId == nil then
				table.insert(UnresolvedRcts, rct.rct)
			end
		end
		return {
			error = nil,
			payload = {
				page_entries = Page_entries,
				templates = Templates,
				hydration_data = Result1,
				localized_literals = p4.localizedLiterals
			},
			unresolvedRcts = UnresolvedRcts
		}
	end
})