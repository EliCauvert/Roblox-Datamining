-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local _ = require(ProfilePlatform.Types.Component)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local GetSupportedActionsForProfileTypeModule = require(ProfilePlatform.Hooks.getSupportedActionsForProfileType)
local FFlagAddCommunityLockedToCommunityProfile = require(Parent.SharedFlags).FFlagAddCommunityLockedToCommunityProfile
local FFlagAddEventsToCommunityProfileModule = require(ProfilePlatform.Flags.FFlagAddEventsToCommunityProfile)
local FFlagHideLeaveFromOpenCommunityOwnerModule = require(ProfilePlatform.Flags.FFlagHideLeaveFromOpenCommunityOwner)
local FFlagGroupAnnouncementsSdui = require(Parent.SharedFlags).FFlagGroupAnnouncementsSdui
local FFlagGroupForumsDiscoverySdui = require(Parent.SharedFlags).FFlagGroupForumsDiscoverySdui

return function()
	-- upvalues: EnumsModule (copy), GetSupportedActionsForProfileTypeModule (copy), FFlagAddCommunityLockedToCommunityProfile (copy), FFlagHideLeaveFromOpenCommunityOwnerModule (copy), FFlagAddEventsToCommunityProfileModule (copy), FFlagGroupAnnouncementsSdui (copy), FFlagGroupForumsDiscoverySdui (copy)
	local List = {
		{
			component = EnumsModule.Components.CommunityProfileHeader
		},
		{ component = EnumsModule.Components.About },
		{
			isActionsV2Supported = true,
			component = EnumsModule.Components.Actions,
			supportedActions = GetSupportedActionsForProfileTypeModule(EnumsModule.ProfileTypes.Community)
		},
		{ component = EnumsModule.Components.Experiences },
		{ component = EnumsModule.Components.Store },
		{ component = EnumsModule.Components.ViewFullProfile },
		{ component = EnumsModule.Components.CoverPhoto }
	}
	table.insert(List, { component = EnumsModule.Components.SocialLinks })
	
	if FFlagAddCommunityLockedToCommunityProfile then
		table.insert(List, { component = EnumsModule.Components.CommunityLocked })
	end
	if FFlagHideLeaveFromOpenCommunityOwnerModule then
		table.insert(List, { component = EnumsModule.Components.CommunityDeactivated })
	end
	if FFlagAddEventsToCommunityProfileModule then
		table.insert(List, { component = EnumsModule.Components.Events })
	end
	if FFlagGroupAnnouncementsSdui then
		table.insert(List, { component = EnumsModule.Components.Announcements })
	end
	if FFlagGroupForumsDiscoverySdui then
		table.insert(List, { component = EnumsModule.Components.GroupForumsDiscovery })
	end
	return List
end