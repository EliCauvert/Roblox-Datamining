-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)

return function()
	-- upvalues: UseProfileWrapperContextModule (copy), ReactModule (copy), EnumsModule (copy), Contexts (copy), AppPage (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	
	return ReactModule.useMemo(function()
		-- upvalues: UseProfileWrapperContextModuleResult (copy), EnumsModule (upval), Contexts (upval), AppPage (upval)
		return if UseProfileWrapperContextModuleResult.profileType == EnumsModule.ProfileTypes.Community then Contexts.CommunityProfile elseif UseProfileWrapperContextModuleResult.profileType == EnumsModule.ProfileTypes.User then Contexts.PlayerProfile else AppPage.ProfilePlatform
	end, { UseProfileWrapperContextModuleResult.profileType })
end