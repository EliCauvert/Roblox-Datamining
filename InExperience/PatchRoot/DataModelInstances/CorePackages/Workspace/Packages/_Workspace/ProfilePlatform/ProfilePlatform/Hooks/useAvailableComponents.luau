-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.SocialCommon)
local _ = require(ProfilePlatform.Types.Component)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local GetAvailableUserComponentsModule = require(ProfilePlatform.Hooks.getAvailableUserComponents)
local GetAvailableCommunityComponentsModule = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local GetAvailableContactComponentsModule = require(ProfilePlatform.Hooks.getAvailableContactComponents)
local GetDeepValueModule = require(ProfilePlatform.Utils.getDeepValue)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local UseAreWebViewsSupportedModule = require(ProfilePlatform.Hooks.useAreWebViewsSupported)
local UseIsProfileQrCodeEnabledModule = require(ProfilePlatform.Hooks.useIsProfileQrCodeEnabled)
local UseCanRenderTransferOnProfileModule = require(ProfilePlatform.Hooks.useCanRenderTransferOnProfile)
local UseCanSeeChatTabModule = require(ProfilePlatform.Hooks.useCanSeeChatTab)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local FFlagProfilePlatformEnableVRModule = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableVR)
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer
local FFlagLuaProfileWebParity = require(Parent.SharedFlags).FFlagLuaProfileWebParity
local FFlagAddIEMProfilePage = require(Parent.SharedFlags).FFlagAddIEMProfilePage

return function()
	-- upvalues: UseProfileWrapperContextModule (copy), GetDeepValueModule (copy), UseAreWebViewsSupportedModule (copy), UseIsProfileQrCodeEnabledModule (copy), UseCanRenderTransferOnProfileModule (copy), UseCanSeeChatTabModule (copy), UseLocalUserIdFunction (copy), FFlagLuaProfileWebParity (copy), FFlagAddIEMProfilePage (copy), EnumsModule (copy), ReactModule (copy), GetAvailableUserComponentsModule (copy), FFlagProfilePlatformEnableVRModule (copy), FFlagProfilePlatformEnableCurrencyTransfer (copy), GetAvailableCommunityComponentsModule (copy), GetAvailableContactComponentsModule (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local ProfileType = UseProfileWrapperContextModuleResult.profileType
	local SourceInfoContextualInfoType = GetDeepValueModule(UseProfileWrapperContextModuleResult, "sourceInfo.contextualInfoType")
	local UseAreWebViewsSupportedModuleResult = UseAreWebViewsSupportedModule()
	local UseIsProfileQrCodeEnabledModuleResult = UseIsProfileQrCodeEnabledModule()
	local UseCanRenderTransferOnProfileModuleResult = UseCanRenderTransferOnProfileModule()
	local UseCanSeeChatTabModuleResult = UseCanSeeChatTabModule()
	local IsTextMatch = tostring(UseProfileWrapperContextModuleResult.profileId) == tostring((UseLocalUserIdFunction()))
	local IsSourceInfoSourceMatch: boolean = FFlagLuaProfileWebParity and (FFlagAddIEMProfilePage and GetDeepValueModule(UseProfileWrapperContextModuleResult, "sourceInfo.source") == EnumsModule.Sources.InExperienceProfile)
	
	return (ReactModule.useMemo(function()
		-- upvalues: ProfileType (copy), EnumsModule (upval), GetAvailableUserComponentsModule (upval), SourceInfoContextualInfoType (copy), FFlagProfilePlatformEnableVRModule (upval), UseAreWebViewsSupportedModuleResult (copy), UseIsProfileQrCodeEnabledModuleResult (copy), FFlagProfilePlatformEnableCurrencyTransfer (upval), UseCanRenderTransferOnProfileModuleResult (copy), UseCanSeeChatTabModuleResult (copy), IsTextMatch (copy), FFlagLuaProfileWebParity (upval), IsSourceInfoSourceMatch (copy), GetAvailableCommunityComponentsModule (upval), GetAvailableContactComponentsModule (upval)
		if ProfileType == EnumsModule.ProfileTypes.User then
			return GetAvailableUserComponentsModule(SourceInfoContextualInfoType, if FFlagProfilePlatformEnableVRModule then {
				areWebViewsSupported = UseAreWebViewsSupportedModuleResult,
				isProfileQrCodeEnabled = UseIsProfileQrCodeEnabledModuleResult,
				canRenderTransferInProfile = if FFlagProfilePlatformEnableCurrencyTransfer then UseCanRenderTransferOnProfileModuleResult else false,
				canSeeChatTab = UseCanSeeChatTabModuleResult,
				isSelfView = IsTextMatch,
				isInExperienceProfile = if FFlagLuaProfileWebParity then IsSourceInfoSourceMatch else nil
			} else {
				canRenderTransferInProfile = if FFlagProfilePlatformEnableCurrencyTransfer then UseCanRenderTransferOnProfileModuleResult else false,
				canSeeChatTab = UseCanSeeChatTabModuleResult,
				isSelfView = IsTextMatch,
				isInExperienceProfile = if FFlagLuaProfileWebParity then IsSourceInfoSourceMatch else nil
			})
		elseif ProfileType == EnumsModule.ProfileTypes.Community then
			return GetAvailableCommunityComponentsModule()
		elseif ProfileType == EnumsModule.ProfileTypes.Contact then
			return GetAvailableContactComponentsModule()
		else
			return {}
		end
	end, if FFlagProfilePlatformEnableVRModule then {
		ProfileType, SourceInfoContextualInfoType, IsTextMatch,
		if FFlagProfilePlatformEnableCurrencyTransfer then UseCanRenderTransferOnProfileModuleResult else nil,
		UseCanSeeChatTabModuleResult,
		if FFlagLuaProfileWebParity then IsSourceInfoSourceMatch else nil
	} else {
		ProfileType, SourceInfoContextualInfoType, UseAreWebViewsSupportedModuleResult,
		UseIsProfileQrCodeEnabledModuleResult, IsTextMatch,
		if FFlagProfilePlatformEnableCurrencyTransfer then UseCanRenderTransferOnProfileModuleResult else nil,
		UseCanSeeChatTabModuleResult,
		if FFlagLuaProfileWebParity then IsSourceInfoSourceMatch else nil
	}))
end