-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseNavigationPropsFunction = require(Parent.RobloxAppNavigation).useNavigationProps
local GetProfilePlatformModule = require(ProfilePlatform.Networking.getProfilePlatform)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local GetAvailableCommunityComponentsModule = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local _ = require(script.Parent.CommunityVerificationModal)

return function()
	-- upvalues: UseDispatchFunction (copy), UseProfileWrapperContextModule (copy), UseNavigationPropsFunction (copy), ReactModule (copy), GetProfilePlatformModule (copy), GetAvailableCommunityComponentsModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local ProfileType = UseProfileWrapperContextModuleResult.profileType
	local ProfileId = UseProfileWrapperContextModuleResult.profileId
	
	return {
		disabledReason = UseNavigationPropsFunction(function(_, p1)
			return { disabledReason = p1.disabledReason }
		end).disabledReason,
		onClose = ReactModule.useCallback(function()
			-- upvalues: UseDispatchResult (copy), GetProfilePlatformModule (upval), ProfileType (copy), ProfileId (copy), GetAvailableCommunityComponentsModule (upval)
			UseDispatchResult(GetProfilePlatformModule.API({
				includeComponentOrdering = true,
				profileType = ProfileType,
				profileId = ProfileId,
				components = GetAvailableCommunityComponentsModule()
			}))
		end, { UseDispatchResult, ProfileType, ProfileId })
	}
end