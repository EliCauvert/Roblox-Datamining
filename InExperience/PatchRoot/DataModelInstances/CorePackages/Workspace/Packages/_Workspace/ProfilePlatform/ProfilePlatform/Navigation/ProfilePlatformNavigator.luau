-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local EnumsModule = require(ProfilePlatform.Common.Enums)
local SetAliasModule = require(Parent.SetAlias)
local ProfileContextualMenuModule = require(ProfilePlatform.Components.ProfileContextualMenu)
local EditProfileLandingModule = require(Parent.EditProfile.EditProfileLanding)
local EditDisplayNameErrorModalModule = require(Parent.EditProfile.EditDisplayNameErrorModal)
local UsernameInsufficientFundsModalModule = require(Parent.EditProfile.UsernameInsufficientFundsModal)
local EnumsModule1 = require(Parent.EditProfile.Enums)
local ProfilePlatformViewAdaptorModule = require(ProfilePlatform.Components.ProfilePlatformViewAdaptor)
local SetAliasModal = SetAliasModule.SetAliasModal
local EditProfileScreenViewAdapterModule = require(Parent.EditProfile.EditProfileScreenViewAdapter)
local EditProfileToastScreenModule = require(Parent.EditProfile.EditProfileToastScreen)
local EditProfileBackgroundContainerModule = require(ProfilePlatform.Components.EditProfileBackgroundContainer)
local CommunityVerificationModalModule = require(ProfilePlatform.Components.CommunityVerificationModal)
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local CommunityVerificationModalRouteModule = if FFlagEnableGroupHeader then require(ProfilePlatform.Components.CommunityVerificationModal.CommunityVerificationModalRoute) else nil
local InspectAvatarSheetContainerModule = require(ProfilePlatform.Components.InspectAvatar.InspectAvatarSheetContainer)
local PurchaseConfirmationModalModule = require(ProfilePlatform.Components.InspectAvatar.PurchaseConfirmationModal)
local InsufficientRobuxDialogModule = require(ProfilePlatform.Components.InspectAvatar.InsufficientRobuxDialog)
local MomentsGridPageModule = require(ProfilePlatform.Components.Moments.MomentsGridPage)
local MomentsFeedPageModule = require(ProfilePlatform.Components.Moments.MomentsFeedPage)
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy
local FFlagProfilePlatformEnableMomentsModule = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableMoments)
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local FFlagEditProfileBackgroundEnabled = require(Parent.SharedFlags).FFlagEditProfileBackgroundEnabled
local FFlagEnableCommunityVerificationModalModule = require(ProfilePlatform.Flags.FFlagEnableCommunityVerificationModal)
local FFlagEditProfileImageV2Enabled = require(Parent.SharedFlags).FFlagEditProfileImageV2Enabled
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagAXHideBottomNavForEditProfileImage = require(Parent.SharedFlags).FFlagAXHideBottomNavForEditProfileImage
local FFlagEnableBottomNavOnMarketplace = require(Parent.SharedFlags).FFlagEnableBottomNavOnMarketplace
local FFlagAXSaveManagerOutsideAX = require(Parent.SharedFlags).FFlagAXSaveManagerOutsideAX
local NavigationOptions = {
	overlayEnabled = true,
	overlayTransparency = 0.5,
	absorbInput = true
}
local Flags = {
	overlayEnabled = false,
	absorbInput = true,
	renderUnderlyingPage = true
}

local function makeFullBleedNavigationOptions(p1, p2)
	-- upvalues: Flags (copy)
	local p3 = p2 or Flags
	
	return function(p4)
		-- upvalues: p3 (copy), p1 (copy)
		return if p4.navigation.getParam("fullBleed") then p3 else p1
	end
end

local function LazyEditProfileImageContainer(p1)
	-- upvalues: ProfilePlatform (copy), ReactModule (copy)
	return ReactModule.createElement(require(ProfilePlatform.Components.EditProfileImage.EditProfileImageContainer), p1)
end

local List = {
	{
		[EnumsModule.Screens.ProfileMain] = ProfilePlatformViewAdaptorModule
	},
	{
		[EnumsModule.Screens.EditProfilePage] = {
			screen = EditProfileLandingModule,
			navigationOptions = if FFlagAXEnableProfileTab then function(p1)
				-- upvalues: Flags (copy), NavigationOptions (copy)
				return if p1.navigation.getParam("fullBleed") then Flags else NavigationOptions
			end else NavigationOptions
		}
	},
	{
		[EnumsModule.Screens.EditDisplayNameErrorModal] = {
			screen = EditDisplayNameErrorModalModule,
			navigationOptions = NavigationOptions
		}
	},
	{
		[EnumsModule.Screens.UsernameInsufficientFundsModal] = {
			screen = UsernameInsufficientFundsModalModule,
			navigationOptions = NavigationOptions
		}
	},
	{
		[EnumsModule.Screens.SetAliasModal] = {
			screen = SetAliasModal,
			navigationOptions = NavigationOptions
		}
	},
	{
		[EnumsModule.Screens.ContextualMenu] = {
			screen = ProfileContextualMenuModule,
			navigationOptions = {
				overlayEnabled = true,
				overlayTransparency = 1,
				absorbInput = false
			}
		}
	}
}

if FFlagEnableCommunityVerificationModalModule then
	table.insert(List, {
		[EnumsModule.Screens.CommunityVerificationModal] = {
			screen = if FFlagEnableGroupHeader then CommunityVerificationModalRouteModule else CommunityVerificationModalModule,
			navigationOptions = NavigationOptions
		}
	})
end
if FFlagEditProfileBackgroundEnabled then
	table.insert(List, {
		[EnumsModule.Screens.EditProfileBackground] = {
			screen = EditProfileBackgroundContainerModule,
			navigationOptions = {
				overlayEnabled = false,
				absorbInput = true,
				renderUnderlyingPage = true
			}
		}
	})
end
local T = {}
local EditProfileSubScreen = EnumsModule1.Screens.EditProfileSubScreen
local Data = { screen = EditProfileScreenViewAdapterModule }
local NavigationOptions1 = nil

if FFlagAXEnableProfileTab then
	local Config = {
		overlayEnabled = true,
		overlayTransparency = 0.5,
		absorbInput = false
	}
	
	NavigationOptions1 = function(p1)
		-- upvalues: Flags (copy), Config (copy)
		return if p1.navigation.getParam("fullBleed") then Flags else Config
	end
else
	NavigationOptions1 = {
		overlayEnabled = true,
		overlayTransparency = 0.5,
		absorbInput = false
	}
end
Data.navigationOptions = NavigationOptions1
T[EditProfileSubScreen] = Data
table.insert(List, T)
table.insert(List, {
	[EnumsModule1.Screens.EditProfileToast] = {
		screen = EditProfileToastScreenModule,
		navigationOptions = {
			overlayEnabled = true,
			overlayTransparency = 1,
			absorbInput = false
		}
	}
})

if FFlagEditProfileImageV2Enabled then
	local TabBarVisible = (not FFlagAXHideBottomNavForEditProfileImage or not FFlagEnableBottomNavOnMarketplace) and nil
	local Data1 = {
		overlayEnabled = true,
		overlayTransparency = 1,
		absorbInput = true,
		tabBarVisible = TabBarVisible
	}
	local Data11 = {
		overlayEnabled = false,
		absorbInput = true,
		renderUnderlyingPage = true,
		tabBarVisible = TabBarVisible
	}
	local T1 = {}
	local EditProfileImageProfilePlatform = EnumsModule1.Screens.EditProfileImageProfilePlatform
	local Data2 = {
		screen = LazyEditProfileImageContainer,
		params = if FFlagAXSaveManagerOutsideAX then { runAvatarSaveManager = true } else nil
	}
	local NavigationOptions2 = nil
	
	if FFlagAXEnableProfileTab then
		local Data1_1 = Data11 or Flags
		
		NavigationOptions2 = function(p1)
			-- upvalues: Data1_1 (copy), Data1 (copy)
			return if p1.navigation.getParam("fullBleed") then Data1_1 else Data1
		end
	else
		NavigationOptions2 = Data1
	end
	Data2.navigationOptions = NavigationOptions2
	T1[EditProfileImageProfilePlatform] = Data2
	table.insert(List, T1)
end
if FFlagSocialEnableProfileInspectAndBuy then
	table.insert(List, {
		[EnumsModule.Screens.InspectAvatarSheet] = {
			screen = InspectAvatarSheetContainerModule,
			navigationOptions = {
				overlayEnabled = true,
				overlayTransparency = 1,
				absorbInput = true
			}
		}
	})
	table.insert(List, {
		[EnumsModule.Screens.PurchaseConfirmationModal] = {
			screen = PurchaseConfirmationModalModule,
			navigationOptions = NavigationOptions
		}
	})
	table.insert(List, {
		[EnumsModule.Screens.InsufficientRobuxDialog] = {
			screen = InsufficientRobuxDialogModule,
			navigationOptions = NavigationOptions
		}
	})
end
if FFlagProfilePlatformEnableMomentsModule then
	table.insert(List, {
		[EnumsModule.Screens.MomentsAll] = {
			screen = MomentsGridPageModule,
			navigationOptions = {
				overlayEnabled = false,
				absorbInput = true,
				renderUnderlyingPage = true
			}
		}
	})
	table.insert(List, {
		[EnumsModule.Screens.MomentsFeed] = {
			screen = MomentsFeedPageModule,
			navigationOptions = { overlayEnabled = false, absorbInput = true }
		}
	})
end
return (RoactNavigationModule.createRobloxStackNavigator(List, {
	defaultNavigationOptions = {
		overlayEnabled = true,
		absorbInput = true,
		overlayTransparency = 1,
		disableBackButton = true
	},
	mode = RoactNavigationModule.StackPresentationStyle.Overlay
}))