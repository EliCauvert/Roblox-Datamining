-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local ParseSectionsFromDataModule = require(ProfilePlatform.Components.About.parseSectionsFromData)
local AboutBadgesModule = require(ProfilePlatform.Components.About.Sections.AboutBadges)
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled

return function()
	-- upvalues: UseProfileWrapperContextModule (copy), UseProfileJsonComponentModule (copy), EnumsModule (copy), FFlagTrustedFriendStarEnabled (copy), ReactModule (copy), ParseSectionsFromDataModule (copy), AboutBadgesModule (copy), FFlagProfileAboutDetailsUseSheet (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local ProfileType = UseProfileWrapperContextModuleResult.profileType
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.About) or {}
	local UseProfileJsonComponentModuleResult1 = if FFlagTrustedFriendStarEnabled then UseProfileJsonComponentModule(EnumsModule.Components.UserProfileHeader) or {} else nil
	
	return {
		aboutDetails = UseProfileJsonComponentModuleResult,
		aboutSections = ReactModule.useMemo(function()
			-- upvalues: ParseSectionsFromDataModule (upval), UseProfileJsonComponentModuleResult (copy), ProfileType (copy), EnumsModule (upval), FFlagTrustedFriendStarEnabled (upval), ReactModule (upval), AboutBadgesModule (upval), UseProfileWrapperContextModuleResult (copy), UseProfileJsonComponentModuleResult1 (copy)
			local ParseSectionsFromDataModuleResult = ParseSectionsFromDataModule(UseProfileJsonComponentModuleResult, ProfileType, if ProfileType == EnumsModule.ProfileTypes.User and UseProfileJsonComponentModuleResult.name then `@{UseProfileJsonComponentModuleResult.name}` else UseProfileJsonComponentModuleResult.name or "")
			
			if FFlagTrustedFriendStarEnabled and ProfileType == EnumsModule.ProfileTypes.User then
				table.insert(ParseSectionsFromDataModuleResult, 1, ReactModule.createElement(AboutBadgesModule, {
					layoutOrder = 0,
					userId = tostring(UseProfileWrapperContextModuleResult.profileId),
					isVerified = UseProfileJsonComponentModuleResult1.isVerified,
					isRobloxAdmin = UseProfileJsonComponentModuleResult1.isRobloxAdmin
				}))
			end
			return ParseSectionsFromDataModuleResult
		end, {
			UseProfileJsonComponentModuleResult,
			ProfileType,
			UseProfileJsonComponentModuleResult.name,
			UseProfileWrapperContextModuleResult.profileId,
			if FFlagTrustedFriendStarEnabled then UseProfileJsonComponentModuleResult1 else nil
		}),
		profileName = if FFlagProfileAboutDetailsUseSheet then if ProfileType == EnumsModule.ProfileTypes.User and UseProfileJsonComponentModuleResult.name then `@{UseProfileJsonComponentModuleResult.name}` else UseProfileJsonComponentModuleResult.name else nil
	}
end