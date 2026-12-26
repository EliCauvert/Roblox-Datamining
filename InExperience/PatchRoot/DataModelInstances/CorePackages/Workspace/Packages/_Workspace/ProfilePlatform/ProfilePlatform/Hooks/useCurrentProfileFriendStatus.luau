-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local EnumsModule = require(ProfilePlatform.Common.Enums)
local ViewerRelationshipUtilsModule = require(ProfilePlatform.Components.ProfilePlatformPage.viewerRelationshipUtils)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)

return function()
	-- upvalues: UseProfileJsonComponentModule (copy), EnumsModule (copy), ViewerRelationshipUtilsModule (copy)
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.UserProfileHeader) or {}
	
	return ViewerRelationshipUtilsModule.mapViewerRelationshipAndContextToAnalyticsFriendStatus(UseProfileJsonComponentModuleResult.viewerRelationship, UseProfileJsonComponentModuleResult.contextualInformation)
end