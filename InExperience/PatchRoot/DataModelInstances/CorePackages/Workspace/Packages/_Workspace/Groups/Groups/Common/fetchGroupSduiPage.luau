local Parent = script:FindFirstAncestor("Groups").Parent
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local GetGroupSduiPageConfigModule = require(script.Parent.getGroupSduiPageConfig)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local Frozen = table.freeze({
	expanded = "GROUP_SIDEBAR_PRESENTATION_EXPANDED",
	compactTouch = "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH"
})
local Frozen1 = table.freeze({
	getDecodedResponse = function()
		return nil
	end
})

return function(p1, LoadTimer, p2, StaleTimeSec)
	-- upvalues: GetGroupSduiPageConfigModule (copy), Parent (copy), SduiSharedUtilitiesModule (copy), Frozen (copy), FFlagEnableGroupOverviewPane (copy), Frozen1 (copy)
	local Page = GetGroupSduiPageConfigModule.pages[p1.page]
	local Group = require(Parent.ServiceContractsProto).apppageplatform.groups[Page.protoModule]
	local GroupEntry = Group[`{Page.protoMessage}Request`]
	local config = {
		group_id = p1.groupId,
		client_capabilities = SduiSharedUtilitiesModule.SduiCapabilities.buildClientCapabilities(),
		cached_roblox_component_to_template_id = SduiSharedUtilitiesModule.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(p1.surfaceKey)
	}
	
	if Page.hasPresentation then
		config.presentation = Frozen[p1.presentation or "expanded"]
	end
	local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
	local NewGroupEntry = GroupEntry.new(config)
	local Config = if Page.requestContentType == SduiApiStorePostConfigContentType.Proto then {
		contentType = SduiApiStorePostConfigContentType.Proto,
		protoMessage = GroupEntry,
		body = NewGroupEntry
	} else {
		contentType = SduiApiStorePostConfigContentType.Json,
		body = GroupEntry.jsonEncode(NewGroupEntry)
	}
	
	local function _(p3, Type)
		local Kind = p3 and (p3.input_data and p3.input_data.kind)
		
		return if Kind and Kind.type == Type then Kind.value else nil
	end
	
	local _ = function(p3)
		local PageEntry = p3 and p3.page_entries[1]
		local Kind = PageEntry and (PageEntry.input_data and PageEntry.input_data.kind)
		local Value = if Kind and Kind.type == "group_overview_pane" then Kind.value else nil
		local GroupExperiences = Value and Value.entry_map.groupExperiences
		local Kind1 = GroupExperiences and (GroupExperiences.input_data and GroupExperiences.input_data.kind)
		local Value1 = if Kind1 and Kind1.type == "group_experiences" then Kind1.value else nil
		local NextPageToken = Value1 and (Value1.carousel and Value1.carousel.next_page_token)
		
		return if NextPageToken and NextPageToken ~= "" then NextPageToken else nil
	end
	
	local function buildPageBody(Experiences_page_token)
		-- upvalues: config (copy), SduiSharedUtilitiesModule (upval), p1 (copy), GroupEntry (copy), Page (copy), SduiApiStorePostConfigContentType (copy)
		local Copy = table.clone(config)
		Copy.cached_roblox_component_to_template_id = SduiSharedUtilitiesModule.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(p1.surfaceKey)
		Copy.experiences_page_token = Experiences_page_token
		local NewGroupEntry = GroupEntry.new(Copy)
		
		return if Page.requestContentType == SduiApiStorePostConfigContentType.Proto then NewGroupEntry else GroupEntry.jsonEncode(NewGroupEntry)
	end
	
	local PagesExperiences = FFlagEnableGroupOverviewPane and Page.pagesExperiences
	
	return SduiSharedUtilitiesModule.getSduiApiStore().fetchIfNeeded({
		enableTemplateCache = true,
		responseType = SduiSharedUtilitiesModule.SduiResponseType.Protobuf,
		url = p1.url,
		surfaceKey = p1.surfaceKey,
		configKey = p1.configKey,
		loadTimer = LoadTimer,
		apiProto = Group[`{Page.protoMessage}Response`],
		postConfig = Config,
		allowNoConfigsBuilt = Page.allowNoConfigsBuilt,
		cacheSingleEntryWithIdentifier = Page.cacheSingleEntryWithIdentifier,
		recoverFromError = if Page.keepsSavedPage then Frozen1 else nil,
		replaceOnFetch = Page.replacesSavedEntries,
		clearOnEmptyResponse = Page.clearsSavedPageWhenEmpty,
		staleTimeSec = StaleTimeSec,
		buildNextPageUrl = if PagesExperiences then function(p3)
			-- upvalues: p1 (copy)
			local PageEntry = p3 and p3.page_entries[1]
			local Kind = PageEntry and (PageEntry.input_data and PageEntry.input_data.kind)
			local Value = if Kind and Kind.type == "group_overview_pane" then Kind.value else nil
			local GroupExperiences = Value and Value.entry_map.groupExperiences
			local Kind1 = GroupExperiences and (GroupExperiences.input_data and GroupExperiences.input_data.kind)
			local Value1 = if Kind1 and Kind1.type == "group_experiences" then Kind1.value else nil
			local NextPageToken = Value1 and (Value1.carousel and Value1.carousel.next_page_token)
			local NextPageToken1 = if NextPageToken and NextPageToken ~= "" then NextPageToken else nil
			
			return if NextPageToken1 then p1.url else nil
		end else nil,
		buildNextPagePostBody = if PagesExperiences then function(p3)
			-- upvalues: buildPageBody (copy)
			local PageEntry = p3 and p3.page_entries[1]
			local Kind = PageEntry and (PageEntry.input_data and PageEntry.input_data.kind)
			local Value = if Kind and Kind.type == "group_overview_pane" then Kind.value else nil
			local GroupExperiences = Value and Value.entry_map.groupExperiences
			local Kind1 = GroupExperiences and (GroupExperiences.input_data and GroupExperiences.input_data.kind)
			local Value1 = if Kind1 and Kind1.type == "group_experiences" then Kind1.value else nil
			local NextPageToken = Value1 and (Value1.carousel and Value1.carousel.next_page_token)
			local NextPageToken1 = if NextPageToken and NextPageToken ~= "" then NextPageToken else nil
			
			return if NextPageToken1 then buildPageBody(NextPageToken1) else nil
		end else nil,
		buildRefreshUrl = if PagesExperiences then function()
			-- upvalues: p1 (copy)
			return p1.url
		end else nil,
		buildRefreshPostBody = if PagesExperiences then function()
			-- upvalues: buildPageBody (copy)
			return (buildPageBody(nil))
		end else nil
	}, p2)
end