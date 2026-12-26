-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local HttpModule = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local FFlagSduiAlwaysCacheWithIdentifier = require(Parent.SharedFlags).FFlagSduiAlwaysCacheWithIdentifier

local function groupsApi(Path)
	-- upvalues: UrlBuilder (copy), HttpModule (copy)
	return UrlBuilder.new({ base = HttpModule.Url.GROUPS_URL, path = Path })
end

local Frozen = table.freeze({
	overview = table.freeze({
		surfaceKey = "OverviewPane",
		configKey = "Groups-OverviewPane-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_overview_page",
		protoMessage = "GroupOverviewPage",
		allowNoConfigsBuilt = true,
		keepsSavedPage = true,
		pagesExperiences = true,
		buildUrl = UrlBuilder.new({
			path = "v1/groups/{groupId}/pages/overview",
			base = HttpModule.Url.GROUPS_URL
		}),
		requestContentType = if FFlagEnableGroupSidebarSdui then nil else "Proto",
		clearsSavedPageWhenEmpty = FFlagEnableGroupHeader and not FFlagSduiAlwaysCacheWithIdentifier or nil
	}),
	sidebar = table.freeze({
		surfaceKey = "GroupSidebar",
		configKey = "Groups-GroupSidebar-{viewer}-{presentation}-{groupId}",
		requiresGroupId = false,
		protoModule = "group_sidebar_page",
		protoMessage = "GroupSidebarPage",
		hasPresentation = true,
		cacheSingleEntryWithIdentifier = true,
		keepsSavedPage = true,
		replacesSavedEntries = true,
		buildUrl = UrlBuilder.new({
			path = "v1/groups/pages/sidebar",
			base = HttpModule.Url.GROUPS_URL
		})
	}),
	sidebarSection = table.freeze({
		surfaceKey = "GroupSidebarSection",
		configKey = "Groups-GroupSidebarSection-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_sidebar_section_page",
		protoMessage = "GroupSidebarSectionPage",
		keepsSavedPage = true,
		buildUrl = UrlBuilder.new({
			path = "v1/groups/{groupId}/pages/sidebar-section",
			base = HttpModule.Url.GROUPS_URL
		})
	}),
	header = table.freeze({
		surfaceKey = "GroupHeader",
		configKey = "Groups-GroupHeader-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_header_page",
		protoMessage = "GroupHeaderPage",
		keepsSavedPage = true,
		buildUrl = UrlBuilder.new({
			path = "v1/groups/{groupId}/pages/header",
			base = HttpModule.Url.GROUPS_URL
		}),
		cacheSingleEntryWithIdentifier = if FFlagEnableGroupHeader then true else nil,
		replacesSavedEntries = if FFlagEnableGroupHeader then true else nil
	}),
	members = table.freeze({
		surfaceKey = "GroupMembers",
		configKey = "Groups-GroupMembers-{viewer}-{groupId}-{role}",
		requiresGroupId = true,
		protoModule = "group_members_page",
		protoMessage = "GroupMembersPage",
		allowNoConfigsBuilt = true,
		keepsSavedPage = true,
		pagesMembers = true,
		buildUrl = UrlBuilder.new({
			path = "v1/groups/{groupId}/pages/members",
			base = HttpModule.Url.GROUPS_URL
		}),
		clearsSavedPageWhenEmpty = not FFlagSduiAlwaysCacheWithIdentifier or nil
	})
})

return table.freeze({
	getGroupSduiPageConfig = function(Page, p1, p2, p3, p4)
		-- upvalues: Frozen (copy)
		local FrozenEntry = Frozen[Page]
		
		if p2 == nil and FrozenEntry.requiresGroupId or p2 ~= nil and (p2 == nil or string.match(tostring(p2), "^[1-9]%d*$") == nil) then
			return nil
		end
		local Text = if FrozenEntry.pagesMembers and p4 ~= nil then tostring(p4) else nil
		
		if Text ~= nil and (Text == nil or string.match(tostring(Text), "^[1-9]%d*$") == nil) then
			return nil
		end
		local Text1 = if p2 == nil then nil else tostring(p2)
		local p5 = if FrozenEntry.hasPresentation then p3 or "expanded" else nil
		local Data = {
			viewer = if p1 == "" then "unknown" else p1,
			groupId = Text1 or "primary"
		}
		
		if p5 then
			Data.presentation = p5
		end
		if FrozenEntry.pagesMembers then
			Data.role = Text or "default"
		end
		return {
			page = Page,
			surfaceKey = FrozenEntry.surfaceKey,
			configKey = string.gsub(FrozenEntry.configKey, "{(%a+)}", Data),
			url = FrozenEntry.buildUrl({ groupId = Text1 }),
			groupId = Text1,
			presentation = p5,
			roleSetId = Text
		}
	end,
	isValidGroupId = function(p1): boolean
		return p1 ~= nil and string.match(tostring(p1), "^[1-9]%d*$") ~= nil
	end,
	pages = Frozen
})