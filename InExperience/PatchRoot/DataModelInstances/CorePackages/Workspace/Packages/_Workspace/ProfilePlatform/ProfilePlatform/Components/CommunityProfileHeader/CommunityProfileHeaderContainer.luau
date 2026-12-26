-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local UserLibModule = require(Parent.UserLib)
local Constants = UserLibModule.Utils.Constants
local GetRbxthumbWithTypeSizeAndOptionsFunction = UserLibModule.Utils.getRbxthumbWithTypeSizeAndOptions
local VerifiedBadgesModule = require(Parent.VerifiedBadges)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local GetDeepValueModule = require(ProfilePlatform.Utils.getDeepValue)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local FFlagEnablePressingCommunityOwnerInPeekViewModule = require(ProfilePlatform.Flags.FFlagEnablePressingCommunityOwnerInPeekView)
local CommunityProfileHeaderModule = require(ProfilePlatform.Components.CommunityProfileHeader.CommunityProfileHeader)

return function(p1)
	-- upvalues: UseProfileWrapperContextModule (copy), UseProfileJsonComponentModule (copy), EnumsModule (copy), VerifiedBadgesModule (copy), GetDeepValueModule (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (copy), Constants (copy), FFlagEnablePressingCommunityOwnerInPeekViewModule (copy), ReactModule (copy), CommunityProfileHeaderModule (copy)
	local ProfileId = UseProfileWrapperContextModule().profileId
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.CommunityProfileHeader)
	local Text = if UseProfileJsonComponentModuleResult.isVerified then `{UseProfileJsonComponentModuleResult.name}{VerifiedBadgesModule.emoji.verified}` else UseProfileJsonComponentModuleResult.name
	local Text1 = if UseProfileJsonComponentModuleResult.ownerIsVerified then `{UseProfileJsonComponentModuleResult.ownerName}{VerifiedBadgesModule.emoji.verified}` else UseProfileJsonComponentModuleResult.ownerName
	local CountsMembersCount = GetDeepValueModule(UseProfileJsonComponentModuleResult, "counts.membersCount") or 0
	local RbxthumbWithTypeSizeAndOptions = GetRbxthumbWithTypeSizeAndOptionsFunction(ProfileId, Constants.RbxthumbTypes.GroupIcon, 150)
	local OwnerUserId = if FFlagEnablePressingCommunityOwnerInPeekViewModule then UseProfileJsonComponentModuleResult.ownerUserId else nil
	
	return ReactModule.createElement(CommunityProfileHeaderModule, {
		layoutOrder = p1.layoutOrder,
		name = Text,
		ownerName = Text1,
		membersCount = CountsMembersCount,
		hasSocialModules = UseProfileJsonComponentModuleResult.hasSocialModules,
		thumbnail = RbxthumbWithTypeSizeAndOptions,
		ownerUserId = if FFlagEnablePressingCommunityOwnerInPeekViewModule then OwnerUserId else nil
	})
end