-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local _ = require(ProfilePlatform.Common.Types)
local FoundationModule = require(Parent.Foundation)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local UseAreWebViewsSupportedModule = require(ProfilePlatform.Hooks.useAreWebViewsSupported)
local ChipGroup = require(ProfilePlatform.Components.ChipGroup).ChipGroup
local UseLocalUserIdFunction = RobloxAppHooksModule.useLocalUserId
local UseSignalProfileInsightsByUserIdFunction = require(Parent.ProfileInsights).useSignalProfileInsightsByUserId
local Parent1 = script.Parent
local UseSocialCountsDataModule = require(Parent1.hooks.useSocialCountsData)
local UseSocialCountsActionsModule = require(Parent1.hooks.useSocialCountsActions)
local UseSchoolChipModule = require(Parent1.hooks.useSchoolChip)
local UseDynamicSizeMarginModule = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local ChipSize = FoundationModule.Enums.ChipSize
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagAddIEMProfilePage = SharedFlagsModule.FFlagAddIEMProfilePage
local FFlagEnableSocialTabsPage = SharedFlagsModule.FFlagEnableSocialTabsPage
local FFlagProfilePlatformEnableSchoolChip = SharedFlagsModule.FFlagProfilePlatformEnableSchoolChip
local FFlagProfilePlatformGracefulVisibilityModule = require(ProfilePlatform.Flags.FFlagProfilePlatformGracefulVisibility)
local FFlagSocialTabsPageIxpEnabledModule = require(ProfilePlatform.Flags.FFlagSocialTabsPageIxpEnabled)
local FFlagLuaAppAddTestIdsForArrow = SharedFlagsModule.FFlagLuaAppAddTestIdsForArrow

return function(p1)
	-- upvalues: UseProfileWrapperContextModule (copy), UseProfileAnalyticsContextModule (copy), UseAreWebViewsSupportedModule (copy), UseLocalUserIdFunction (copy), UseDynamicSizeMarginModule (copy), FFlagAddIEMProfilePage (copy), UseSignalProfileInsightsByUserIdFunction (copy), UseSocialCountsDataModule (copy), UseSocialCountsActionsModule (copy), FFlagEnableSocialTabsPage (copy), FFlagSocialTabsPageIxpEnabledModule (copy), FFlagProfilePlatformEnableSchoolChip (copy), UseSchoolChipModule (copy), ReactModule (copy), EnumsModule (copy), FFlagProfilePlatformGracefulVisibilityModule (copy), ChipSize (copy), FFlagLuaAppAddTestIdsForArrow (copy), ChipGroup (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local UseProfileAnalyticsContextModuleResult = UseProfileAnalyticsContextModule()
	local UseAreWebViewsSupportedModuleResult = UseAreWebViewsSupportedModule()
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseDynamicSizeMarginModuleResult, UseDynamicSizeMarginModuleResult2 = UseDynamicSizeMarginModule()
	local ProfileId = UseProfileWrapperContextModuleResult.profileId
	local Source = if FFlagAddIEMProfilePage then UseProfileWrapperContextModuleResult.sourceInfo.source else nil
	local IsProfileIdMatch = ProfileId == tostring(UseLocalUserIdResult)
	local UseSignalProfileInsightsByUserIdResult = UseSignalProfileInsightsByUserIdFunction({ rankingStrategy = "tc_info_boost", userId = ProfileId })
	local MutualFriends = if UseSignalProfileInsightsByUserIdResult and UseSignalProfileInsightsByUserIdResult.mutualFriends then UseSignalProfileInsightsByUserIdResult.mutualFriends else {}
	local Ids = {}
	
	for _, MutualFriend in ipairs(MutualFriends) do
		table.insert(Ids, MutualFriend.id)
	end
	local UseSocialCountsDataModuleResult = UseSocialCountsDataModule(ProfileId, IsProfileIdMatch, UseAreWebViewsSupportedModuleResult, Ids)
	local UseSocialCountsActionsModuleResult = UseSocialCountsActionsModule(ProfileId, IsProfileIdMatch, UseProfileAnalyticsContextModuleResult, Ids, if FFlagEnableSocialTabsPage then p1.title else nil, if FFlagSocialTabsPageIxpEnabledModule then UseAreWebViewsSupportedModuleResult else nil)
	local UseSchoolChipModuleResult = if FFlagProfilePlatformEnableSchoolChip then UseSchoolChipModule(UseProfileAnalyticsContextModuleResult) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagAddIEMProfilePage (upval), Source (copy), EnumsModule (upval), FFlagProfilePlatformEnableSchoolChip (upval), UseSchoolChipModuleResult (ref), UseSocialCountsDataModuleResult (copy), FFlagProfilePlatformGracefulVisibilityModule (upval), UseSocialCountsActionsModuleResult (copy), ChipSize (upval), FFlagLuaAppAddTestIdsForArrow (upval)
		local List = {}
		local IsSourceMatch: boolean = FFlagAddIEMProfilePage and Source == EnumsModule.Sources.InExperienceProfile
		
		if FFlagProfilePlatformEnableSchoolChip and UseSchoolChipModuleResult and not IsSourceMatch then
			table.insert(List, UseSchoolChipModuleResult)
		end
		for _, Value in ipairs(UseSocialCountsDataModuleResult) do
			if Value.fieldName ~= "mutualFriendsCount" or tonumber(Value.count) ~= 0 then
				local IsDisabled = FFlagProfilePlatformGracefulVisibilityModule and (Value.fieldName == "friendsCount" and Value.isDisabled)
				table.insert(List, {
					count = Value.count,
					text = Value.text,
					layoutOrder = Value.layoutOrder,
					onActivated = if IsDisabled or FFlagAddIEMProfilePage and Source == EnumsModule.Sources.InExperienceProfile then nil else UseSocialCountsActionsModuleResult[Value.fieldName],
					isDisabled = Value.isDisabled,
					size = ChipSize.Medium,
					leading = Value.leading,
					testId = if FFlagLuaAppAddTestIdsForArrow then `--profile-social-count-{Value.fieldName}` else nil
				})
			end
		end
		return List
	end, {
		UseSocialCountsDataModuleResult,
		UseSocialCountsActionsModuleResult,
		UseSchoolChipModuleResult,
		Source
	})
	
	return ReactModule.createElement("Frame", {
		LayoutOrder = p1.layoutOrder,
		Size = p1.size,
		BackgroundTransparency = 1,
		[ReactModule.Change.AbsoluteSize] = UseDynamicSizeMarginModuleResult2,
		AutomaticSize = Enum.AutomaticSize.Y
	}, {
		UIPadding = ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, UseDynamicSizeMarginModuleResult),
			PaddingRight = UDim.new(0, UseDynamicSizeMarginModuleResult)
		}),
		ChipGroup = ReactModule.createElement(ChipGroup, {
			scrollingEnabledOverride = true,
			chips = UseMemoResult,
			automaticSize = Enum.AutomaticSize.Y,
			size = UDim2.new(1, 0, 0, 32),
			layoutOrder = p1.layoutOrder
		})
	})
end