-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.9ms ]]

local UserInputService = game:GetService("UserInputService")
local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local _ = require(AppShortcutBar.Components.AppShortcutBar)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local ResponsiveModule = require(Parent.Responsive)
local UseHeldProgressByEventFunction = require(AppShortcutBar.Hooks.AppShortcutBarContext).useHeldProgressByEvent
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseLastInputMethodFunction = require(Parent.FocusNavigationUtils).useLastInputMethod
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseIsTvRemoteDeviceFunction = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local UseIsRealGamepadConnectedFunction = require(Parent.RoactUtils).Hooks.useIsRealGamepadConnected
local UseExternalEventFunction = require(Parent.RoactUtils).Hooks.useExternalEvent
local DisplayModule = require(Parent.Display)
local NoShortcutBarWithTvRemote = game:DefineFastFlag("NoShortcutBarWithTvRemote", false)
local FFlagStickyShortcutBarTvRemoteWithGamepad = require(AppShortcutBar.Flags).FFlagStickyShortcutBarTvRemoteWithGamepad
local FFlagShortcutBarPlatformGamepadIcons = require(AppShortcutBar.Flags).FFlagShortcutBarPlatformGamepadIcons
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad = SharedFlagsModule.FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad
local FFlagAXMigrateEmoteMenuFromRoactGamepad = SharedFlagsModule.FFlagAXMigrateEmoteMenuFromRoactGamepad
local FFlagAXMigrateAdjustAccessoryViewToFocusNavigation = SharedFlagsModule.FFlagAXMigrateAdjustAccessoryViewToFocusNavigation
local FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation = SharedFlagsModule.FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation
local FFlagLuaAppResponsiveEnginePreferredInput = SharedFlagsModule.FFlagLuaAppResponsiveEnginePreferredInput
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlagsModule.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagEnableStickyShortcutBarOnAllPlatforms = SharedFlagsModule.FFlagEnableStickyShortcutBarOnAllPlatforms
local FFlagEnableSplitPane = SharedFlagsModule.FFlagEnableSplitPane
local Map = {
	[Enum.KeyCode.Thumbstick1] = {
		vertical = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick1Vertical.png",
		horizontal = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick1Horizontal.png"
	},
	[Enum.KeyCode.Thumbstick2] = {
		vertical = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick2Vertical.png",
		horizontal = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick2Horizontal.png"
	}
}
local List = {
	Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonY,
	Enum.KeyCode.ButtonL3, Enum.KeyCode.ButtonR3, Enum.KeyCode.Thumbstick1,
	Enum.KeyCode.Thumbstick2, Enum.KeyCode.ButtonStart, Enum.KeyCode.Slash,
	Enum.KeyCode.Escape, Enum.KeyCode.LeftBracket, Enum.KeyCode.PageUp,
	Enum.KeyCode.RightBracket, Enum.KeyCode.PageDown
}
local List1 = {
	FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest,
	FocusNavigationEventNameEnum.HoldToAcceptFriendRequest,
	FocusNavigationEventNameEnum.HoldToAddFriend,
	FocusNavigationEventNameEnum.HoldToJoinEvent,
	FocusNavigationEventNameEnum.HoldToUnfollowEvent,
	FocusNavigationEventNameEnum.HoldToNotifyMe,
	FocusNavigationEventNameEnum.HoldToPlay,
	FocusNavigationEventNameEnum.HoldToJoinFriend,
	FocusNavigationEventNameEnum.Play, FocusNavigationEventNameEnum.Search,
	FocusNavigationEventNameEnum.SeeAll,
	FocusNavigationEventNameEnum.DisplayStatsAndInfo,
	FocusNavigationEventNameEnum.AcceptFriendRequest,
	FocusNavigationEventNameEnum.AddFriend,
	FocusNavigationEventNameEnum.IgnoreTrustedFriendRequest,
	FocusNavigationEventNameEnum.IgnoreFriendRequest,
	FocusNavigationEventNameEnum.ViewProfile,
	FocusNavigationEventNameEnum.OpenQuickMenu,
	FocusNavigationEventNameEnum.NavigateBack,
	FocusNavigationEventNameEnum.ScrollUp, FocusNavigationEventNameEnum.ScrollDown
}
table.insert(List1, FocusNavigationEventNameEnum.Confirm)
table.insert(List1, FocusNavigationEventNameEnum.SelectItem)
table.insert(List1, FocusNavigationEventNameEnum.OpenItemDetailsPage)
table.insert(List1, FocusNavigationEventNameEnum.ToggleTryOnManager)

if FFlagEnableSplitPane then
	table.insert(List1, FocusNavigationEventNameEnum.CollapseAvatar)
	table.insert(List1, FocusNavigationEventNameEnum.ExpandAvatar)
end
local Set = {
	[Enum.KeyCode.ButtonA] = true,
	[Enum.KeyCode.ButtonB] = true,
	[Enum.KeyCode.ButtonX] = true,
	[Enum.KeyCode.ButtonY] = true,
	[Enum.KeyCode.ButtonL1] = true,
	[Enum.KeyCode.ButtonL2] = true,
	[Enum.KeyCode.ButtonL3] = true,
	[Enum.KeyCode.ButtonR1] = true,
	[Enum.KeyCode.ButtonR2] = true,
	[Enum.KeyCode.ButtonR3] = true,
	[Enum.KeyCode.ButtonSelect] = true,
	[Enum.KeyCode.ButtonStart] = true,
	[Enum.KeyCode.DPadDown] = true,
	[Enum.KeyCode.DPadLeft] = true,
	[Enum.KeyCode.DPadRight] = true,
	[Enum.KeyCode.DPadUp] = true,
	[Enum.KeyCode.Thumbstick1] = true,
	[Enum.KeyCode.Thumbstick2] = true
}
local Set1 = {
	[Enum.KeyCode.ButtonB] = true,
	[Enum.KeyCode.ButtonL1] = true,
	[Enum.KeyCode.ButtonR1] = true
}
local Map1 = {
	[Enum.KeyCode.ButtonA] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
	[Enum.KeyCode.ButtonB] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png",
	[Enum.KeyCode.ButtonY] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonY.png",
	[Enum.KeyCode.ButtonX] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonX.png",
	[Enum.KeyCode.ButtonL3] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonL3.png",
	[Enum.KeyCode.ButtonR3] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonR3.png",
	[Enum.KeyCode.Thumbstick1] = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick1Directional.png",
	[Enum.KeyCode.Thumbstick2] = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick2Directional.png",
	[Enum.KeyCode.ButtonStart] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonStart.png"
}
local Map2 = {
	[Enum.KeyCode.ButtonA] = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonA)
}
local Map3 = {
	[Enum.KeyCode.ButtonY] = {
		[FocusNavigationEventNameEnum.Search] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.DisplayStatsAndInfo] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.OpenLayeredClothingSortResetPrompt] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.OpenLayeredMakeupSortResetPrompt] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.SortAndFiltersReset] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.WearAfterPurchase] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.FormPeekViewReset] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.AdjustAccessoryViewReset] = if FFlagAXMigrateAdjustAccessoryViewToFocusNavigation then Map1[Enum.KeyCode.ButtonY] else nil,
		[FocusNavigationEventNameEnum.ManageOutfitsRename] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then Map1[Enum.KeyCode.ButtonY] else nil,
		[FocusNavigationEventNameEnum.OpenItemDetailsPeekView] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.CloseItemDetailsPeekView] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.ToggleTryOn] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.ToggleTryOnManager] = Map1[Enum.KeyCode.ButtonY],
		[FocusNavigationEventNameEnum.RemoveClothingTile] = Map1[Enum.KeyCode.ButtonY]
	},
	[Enum.KeyCode.ButtonX] = {
		[FocusNavigationEventNameEnum.Play] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.SeeAll] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.AcceptFriendRequest] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.AddFriend] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.OpenBuyCatalogItemPrompt] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.OpenItemDetailsPage] = if FFlagAXMigrateEmoteMenuFromRoactGamepad then Map1[Enum.KeyCode.ButtonX] else nil,
		[FocusNavigationEventNameEnum.SortAndFiltersApply] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.SaveAsCharacter] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.FormPeekViewApply] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.ManageOutfitsDelete] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then Map1[Enum.KeyCode.ButtonX] else nil,
		[FocusNavigationEventNameEnum.OpenItemDetailsPrompt] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.UpdateOutfit] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.IgnoreTrustedFriendRequest] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.IgnoreFriendRequest] = Map1[Enum.KeyCode.ButtonX],
		[FocusNavigationEventNameEnum.ViewProfile] = Map1[Enum.KeyCode.ButtonX]
	},
	[Enum.KeyCode.ButtonA] = {
		[FocusNavigationEventNameEnum.PlayVideo] = if FFlagLuaAppMediaGalleryGamepadSupport then Map1[Enum.KeyCode.ButtonA] else nil,
		[FocusNavigationEventNameEnum.PauseVideo] = if FFlagLuaAppMediaGalleryGamepadSupport then Map1[Enum.KeyCode.ButtonA] else nil,
		[FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToAcceptFriendRequest] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToAddFriend] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToJoinEvent] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToUnfollowEvent] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToNotifyMe] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToPlay] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToJoinFriend] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.SelectItem] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.SlotEmote] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.UnslotEmote] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.EquipSlotsSelectSlot] = if FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad then Map1[Enum.KeyCode.ButtonA] else nil,
		[FocusNavigationEventNameEnum.Confirm] = Map1[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.SelectOutfit] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then Map1[Enum.KeyCode.ButtonA] else nil,
		[FocusNavigationEventNameEnum.UnselectOutfit] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then Map1[Enum.KeyCode.ButtonA] else nil,
		[FocusNavigationEventNameEnum.SelectClothingTile] = Map1[Enum.KeyCode.ButtonA]
	},
	[Enum.KeyCode.ButtonB] = {
		[FocusNavigationEventNameEnum.CancelAndReset] = Map1[Enum.KeyCode.ButtonB]
	},
	[Enum.KeyCode.ButtonR3] = {
		[FocusNavigationEventNameEnum.ExitAvatarFullView] = Map1[Enum.KeyCode.ButtonR3],
		[FocusNavigationEventNameEnum.Fullscreen] = Map1[Enum.KeyCode.ButtonR3],
		[FocusNavigationEventNameEnum.ExitFullscreen] = Map1[Enum.KeyCode.ButtonR3],
		[FocusNavigationEventNameEnum.CollapseAvatar] = if FFlagEnableSplitPane then Map1[Enum.KeyCode.ButtonR3] else nil,
		[FocusNavigationEventNameEnum.ExpandAvatar] = if FFlagEnableSplitPane then Map1[Enum.KeyCode.ButtonR3] else nil
	},
	[Enum.KeyCode.ButtonL3] = {
		[FocusNavigationEventNameEnum.OpenCatalogContextMenu] = Map1[Enum.KeyCode.ButtonL3],
		[FocusNavigationEventNameEnum.OpenItemDetailsPage] = Map1[Enum.KeyCode.ButtonL3],
		[FocusNavigationEventNameEnum.ManageOutfitsToggleMultiSelect] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then Map1[Enum.KeyCode.ButtonL3] else nil,
		[FocusNavigationEventNameEnum.ManageOutfitsCancelMultiSelect] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then Map1[Enum.KeyCode.ButtonL3] else nil,
		[FocusNavigationEventNameEnum.OpenEditorDetailsPage] = Map1[Enum.KeyCode.ButtonL3],
		[FocusNavigationEventNameEnum.Mute] = Map1[Enum.KeyCode.ButtonL3],
		[FocusNavigationEventNameEnum.Unmute] = Map1[Enum.KeyCode.ButtonL3]
	},
	[Enum.KeyCode.ButtonStart] = {
		[FocusNavigationEventNameEnum.OpenQuickMenu] = Map1[Enum.KeyCode.ButtonStart]
	},
	[Enum.KeyCode.Thumbstick1] = {
		[FocusNavigationEventNameEnum.PanAvatar] = Map1[Enum.KeyCode.Thumbstick1],
		[FocusNavigationEventNameEnum.MoveClothingTile] = Map1[Enum.KeyCode.Thumbstick1]
	},
	[Enum.KeyCode.Thumbstick2] = {
		[FocusNavigationEventNameEnum.RotateAndZoomAvatar] = Map1[Enum.KeyCode.Thumbstick2]
	}
}
local Map4 = {
	[Enum.KeyCode.ButtonA] = {
		[FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest] = Map2[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToAcceptFriendRequest] = Map2[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToAddFriend] = Map2[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToJoinEvent] = Map2[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToUnfollowEvent] = Map2[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToNotifyMe] = Map2[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToPlay] = Map2[Enum.KeyCode.ButtonA],
		[FocusNavigationEventNameEnum.HoldToJoinFriend] = Map2[Enum.KeyCode.ButtonA]
	}
}
local Map5 = {
	[FocusNavigationEventNameEnum.Fullscreen] = "Feature.ExperienceDetails.Action.FullScreen",
	[FocusNavigationEventNameEnum.ExitFullscreen] = "Feature.ExperienceDetails.Action.ExitFullScreen",
	[FocusNavigationEventNameEnum.Mute] = "Feature.ExperienceDetails.Action.Mute",
	[FocusNavigationEventNameEnum.Unmute] = "Feature.ExperienceDetails.Action.Unmute",
	[FocusNavigationEventNameEnum.PlayVideo] = if FFlagLuaAppMediaGalleryGamepadSupport then "Feature.GameDetails.Action.PlayVideo" else nil,
	[FocusNavigationEventNameEnum.PauseVideo] = if FFlagLuaAppMediaGalleryGamepadSupport then "Feature.GameDetails.Action.PauseVideo" else nil,
	[FocusNavigationEventNameEnum.Search] = "CommonUI.Features.Label.ControllerBar.Search",
	[FocusNavigationEventNameEnum.SeeAll] = "Feature.Home.ActionSeeAll",
	[FocusNavigationEventNameEnum.Play] = "Common.VisitGame.Label.Play",
	[FocusNavigationEventNameEnum.DisplayStatsAndInfo] = "Feature.GameDetails.Label.LearnMore",
	[FocusNavigationEventNameEnum.HoldToPlay] = "CommonUI.Features.Label.ControllerBar.ToPlaySuffix",
	[FocusNavigationEventNameEnum.HoldToJoinFriend] = "Feature.Profile.Action.JoinGame",
	[FocusNavigationEventNameEnum.IgnoreTrustedFriendRequest] = "Feature.AddFriends.Action.IgnoreTrustedFriendRequest",
	[FocusNavigationEventNameEnum.IgnoreFriendRequest] = "Feature.AddFriends.Action.IgnoreFriendRequest",
	[FocusNavigationEventNameEnum.AcceptFriendRequest] = "CommonUI.Features.Label.AcceptFriend",
	[FocusNavigationEventNameEnum.AddFriend] = "CommonUI.Features.Label.AddFriend",
	[FocusNavigationEventNameEnum.HoldToAddFriend] = "CommonUI.Features.Label.AddFriend",
	[FocusNavigationEventNameEnum.HoldToAcceptFriendRequest] = "CommonUI.Features.Label.AcceptFriend",
	[FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest] = "Feature.Friends.TrustedFriend.AcceptTrustedRequest",
	[FocusNavigationEventNameEnum.HoldToJoinEvent] = "Feature.VirtualEvents.JoinEvent",
	[FocusNavigationEventNameEnum.HoldToUnfollowEvent] = "Feature.VirtualEvents.UnfollowEvent",
	[FocusNavigationEventNameEnum.HoldToNotifyMe] = "Feature.VirtualEvents.NotifyMe",
	[FocusNavigationEventNameEnum.OpenQuickMenu] = "Feature.Catalog.Heading.QuickMenu",
	[FocusNavigationEventNameEnum.ScrollUp] = "Feature.Accessibility.Action.ScrollUp",
	[FocusNavigationEventNameEnum.ScrollDown] = "Feature.Accessibility.Action.ScrollDown",
	[FocusNavigationEventNameEnum.NavigateBack] = "CommonUI.Controls.Action.Back",
	[FocusNavigationEventNameEnum.OpenBuyCatalogItemPrompt] = "Feature.Catalog.Action.Buy",
	[FocusNavigationEventNameEnum.OpenCatalogContextMenu] = "Feature.Catalog.Action.ItemOptions",
	[FocusNavigationEventNameEnum.OpenItemDetailsPage] = "Feature.Catalog.Action.OpenDetails",
	[FocusNavigationEventNameEnum.SelectItem] = "Feature.Avatar.Action.Select",
	[FocusNavigationEventNameEnum.EquipSlotsSelectSlot] = if FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad then "Feature.Avatar.Action.SelectSlot" else nil,
	[FocusNavigationEventNameEnum.SlotEmote] = "Feature.Avatar.Action.SlotEmote",
	[FocusNavigationEventNameEnum.UnslotEmote] = "Feature.Avatar.Action.UnslotEmote",
	[FocusNavigationEventNameEnum.OpenEditorDetailsPage] = "Feature.Catalog.Action.OpenDetails",
	[FocusNavigationEventNameEnum.PanAvatar] = "Feature.Avatar.Action.Pan",
	[FocusNavigationEventNameEnum.RotateAndZoomAvatar] = "Feature.Avatar.Action.Rotate",
	[FocusNavigationEventNameEnum.ExitAvatarFullView] = "Feature.Avatar.Action.DefaultView",
	[FocusNavigationEventNameEnum.OpenLayeredClothingSortResetPrompt] = "CommonUI.Messages.Action.Reset",
	[FocusNavigationEventNameEnum.OpenLayeredMakeupSortResetPrompt] = "CommonUI.Messages.Action.Reset",
	[FocusNavigationEventNameEnum.SortAndFiltersApply] = "CommonUI.Messages.Action.Apply",
	[FocusNavigationEventNameEnum.SortAndFiltersReset] = "CommonUI.Messages.Action.Reset",
	[FocusNavigationEventNameEnum.SaveAsCharacter] = "Feature.Avatar.Heading.SaveCostume",
	[FocusNavigationEventNameEnum.WearAfterPurchase] = "Feature.Avatar.Heading.WearConfirmation",
	[FocusNavigationEventNameEnum.Confirm] = "CommonUI.Controls.Action.Confirm",
	[FocusNavigationEventNameEnum.FormPeekViewApply] = "CommonUI.Messages.Action.Apply",
	[FocusNavigationEventNameEnum.FormPeekViewReset] = "CommonUI.Messages.Action.Reset",
	[FocusNavigationEventNameEnum.AdjustAccessoryViewReset] = if FFlagAXMigrateAdjustAccessoryViewToFocusNavigation then "CommonUI.Messages.Action.Reset" else nil,
	[FocusNavigationEventNameEnum.ManageOutfitsToggleMultiSelect] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then "Feature.Avatar.Action.SelectMultipleItems" else nil,
	[FocusNavigationEventNameEnum.ManageOutfitsCancelMultiSelect] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then "Feature.Avatar.Action.CancelSelection" else nil,
	[FocusNavigationEventNameEnum.ManageOutfitsDelete] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then "Feature.Avatar.Action.Delete" else nil,
	[FocusNavigationEventNameEnum.ManageOutfitsRename] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then "Feature.Avatar.Action.Rename" else nil,
	[FocusNavigationEventNameEnum.SelectOutfit] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then "Feature.Avatar.Action.Select" else nil,
	[FocusNavigationEventNameEnum.UnselectOutfit] = if FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then "Feature.Avatar.Action.Unselect" else nil,
	[FocusNavigationEventNameEnum.OpenItemDetailsPeekView] = "Feature.Catalog.Action.OpenDetails",
	[FocusNavigationEventNameEnum.CloseItemDetailsPeekView] = "Feature.Catalog.Action.CloseDetails",
	[FocusNavigationEventNameEnum.OpenItemDetailsPrompt] = "Feature.Catalog.Action.Buy",
	[FocusNavigationEventNameEnum.ToggleTryOn] = "Feature.Catalog.Label.TryOns",
	[FocusNavigationEventNameEnum.UpdateOutfit] = "Feature.Avatar.Action.Update",
	[FocusNavigationEventNameEnum.ToggleTryOnManager] = "Feature.Catalog.Label.TryOns",
	[FocusNavigationEventNameEnum.SelectClothingTile] = "Feature.Avatar.Action.Select",
	[FocusNavigationEventNameEnum.MoveClothingTile] = "Feature.Avatar.Title.Move",
	[FocusNavigationEventNameEnum.RemoveClothingTile] = "Feature.Catalog.Action.Remove",
	[FocusNavigationEventNameEnum.CancelAndReset] = "Feature.Catalog.Action.Cancel",
	[FocusNavigationEventNameEnum.ViewProfile] = "Feature.Profile.Action.ViewProfile",
	[FocusNavigationEventNameEnum.CollapseAvatar] = if FFlagEnableSplitPane then "Feature.SplitPane.Label.CollapseAvatar" else nil,
	[FocusNavigationEventNameEnum.ExpandAvatar] = if FFlagEnableSplitPane then "Feature.SplitPane.Label.ExpandAvatar" else nil
}
local Map6 = {
	[FocusNavigationEventNameEnum.HoldToPlay] = "Common.VisitGame.Label.Play",
	[FocusNavigationEventNameEnum.HoldToJoinFriend] = "Feature.Profile.Action.JoinGame"
}
local Map7 = {
	[FocusNavigationEventNameEnum.HoldToPlay] = "CommonUI.Features.Label.ControllerBar.HoldPrefix"
}
local Set2 = {
	[FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest] = true,
	[FocusNavigationEventNameEnum.HoldToAcceptFriendRequest] = true,
	[FocusNavigationEventNameEnum.HoldToAddFriend] = true,
	[FocusNavigationEventNameEnum.HoldToJoinEvent] = true,
	[FocusNavigationEventNameEnum.HoldToUnfollowEvent] = true,
	[FocusNavigationEventNameEnum.HoldToNotifyMe] = true,
	[FocusNavigationEventNameEnum.HoldToPlay] = true,
	[FocusNavigationEventNameEnum.HoldToJoinFriend] = true
}

local function applyPlatformGamepadIcon(p1, ButtonB, p2) --[[ Line: 396 | Recovered 3 calls inlined by the compiler ]]
	local Icon = p2[ButtonB]
	
	if Icon then
		p1.icon = Icon
		p1.isPlatformIcon = true
	end
end

local function getLegacyInputBindings(p1, p2, p3, p4)
	-- upvalues: Map (copy), Map1 (copy), FFlagShortcutBarPlatformGamepadIcons (copy), applyPlatformGamepadIcon (copy)
	if p2.axes then
		local Vertical = p2.axes.vertical
		local Horizontal = p2.axes.horizontal
		local Entry = Map[p1]
		local List = {}
		
		if Vertical then
			table.insert(List, { icon = Entry.vertical, text = p3:Format(Vertical.key) })
		end
		if Horizontal then
			table.insert(List, {
				icon = Entry.horizontal,
				text = p3:Format(Horizontal.key)
			})
		end
		return List
	else
		if not p2.key then
			return {}
		end
		local Data = { icon = Map1[p1], text = p3:Format(p2.key) }
		
		if FFlagShortcutBarPlatformGamepadIcons and p4 then
			applyPlatformGamepadIcon(Data, p1, p4)
		end
		return { Data }
	end
end

local function selectRoactGamepadBindings(p1)
	return if p1.GamepadBottomBar then p1.GamepadBottomBar.boundInputs else nil
end

local function getPlatformGamepadImages()
	-- upvalues: Map1 (copy), UserInputService (copy)
	local ImageForKeyCodes = {}
	
	for KeyCode in Map1 do
		if KeyCode ~= Enum.KeyCode.Thumbstick1 and KeyCode ~= Enum.KeyCode.Thumbstick2 then
			local ImageForKeyCode = UserInputService:GetImageForKeyCode(KeyCode)
			
			if ImageForKeyCode ~= "" then
				ImageForKeyCodes[KeyCode] = ImageForKeyCode
			end
		end
	end
	return ImageForKeyCodes
end

local function usePlatformGamepadImages()
	-- upvalues: ReactModule (copy), getPlatformGamepadImages (copy), UseExternalEventFunction (copy), UserInputService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(getPlatformGamepadImages)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), getPlatformGamepadImages (upval)
		UseStateResult2((getPlatformGamepadImages()))
	end, {})
	UseExternalEventFunction(UserInputService.GamepadConnected, UseResult)
	UseExternalEventFunction(UserInputService.GamepadDisconnected, UseResult)
	
	return UseStateResult
end

local function getGamepadItems(UseActiveEventMapResult, p1, UseContextResult, p2, p3, p4)
	-- upvalues: List (copy), Set (copy), Set1 (copy), getLegacyInputBindings (copy), Map3 (copy), Map4 (copy), Map6 (copy), Map5 (copy), Map7 (copy), Set2 (copy), FFlagShortcutBarPlatformGamepadIcons (copy), FocusNavigationEventNameEnum (copy), Map1 (copy), applyPlatformGamepadIcon (copy)
	local List1 = {}
	
	for _, Value in List do
		if Set[Value] and (not p2 or not Set1[Value]) then
			if p2 then
				if not Set1[Value] then
					local v1 = p2[Value]
					
					if v1 then
						for _, Value1 in getLegacyInputBindings(Value, v1, UseContextResult, p4) do
							table.insert(List1, Value1)
						end
					end
				else
					continue
				end
			end
			local UseActiveEventMapResultEntry = UseActiveEventMapResult[Value]
			
			if UseActiveEventMapResultEntry then
				local Entry = Map3[Value]
				local Entry1 = if p3 then Map4[Value] else nil
				local Entry2 = if p3 and Entry then Entry[UseActiveEventMapResultEntry] else nil
				local Entry3 = if p3 and Entry1 then Entry1[UseActiveEventMapResultEntry] else nil
				local Entry3_1 = if p3 then Entry3 or Entry2 elseif Entry then Entry[UseActiveEventMapResultEntry] else nil
				local Entry4 = if p3 then Map6[UseActiveEventMapResultEntry] else nil
				local Entry41 = Map5[UseActiveEventMapResultEntry]
				local Entry5 = if p3 then Entry4 or Entry41 else Map5[UseActiveEventMapResultEntry]
				local FormatResult = if Entry5 then UseContextResult:Format(Entry5) else nil
				local Entry6 = Map7[UseActiveEventMapResultEntry]
				local FormatResult1 = if Entry6 then UseContextResult:Format(Entry6) else nil
				local Progress = p1[UseActiveEventMapResultEntry]
				local Entry7 = Set2[UseActiveEventMapResultEntry]
				
				if Entry3_1 and FormatResult then
					local Data = {
						icon = Entry3_1,
						text = FormatResult,
						actionText = if p3 then nil else FormatResult1,
						progress = Progress,
						hasProgress = Entry7,
						inputKeyCode = if p3 then Value else nil,
						eventName = if p3 then UseActiveEventMapResultEntry else nil
					}
					
					if FFlagShortcutBarPlatformGamepadIcons and p4 then
						applyPlatformGamepadIcon(Data, Value, p4)
					end
					table.insert(List1, Data)
				end
			end
		end
	end
	if p3 then
		local UseActiveEventMapResultEntry = UseActiveEventMapResult[Enum.KeyCode.ButtonB]
		
		if UseActiveEventMapResultEntry == FocusNavigationEventNameEnum.NavigateBack then
			local Data = {
				icon = Map1[Enum.KeyCode.ButtonB],
				text = UseContextResult:Format(Map5[UseActiveEventMapResultEntry]),
				inputKeyCode = Enum.KeyCode.ButtonB,
				eventName = UseActiveEventMapResultEntry
			}
			
			if FFlagShortcutBarPlatformGamepadIcons and p4 then
				applyPlatformGamepadIcon(Data, Enum.KeyCode.ButtonB, p4)
			end
			table.insert(List1, Data)
		end
	end
	return List1
end

local function getKeyboardItems(UseActiveEventMapResult, p5, UseContextResult, p6)
	-- upvalues: Set (copy), List1 (copy), Map5 (copy), Map7 (copy), Set2 (copy)
	local List = {}
	local T = {}
	
	for i, Value in UseActiveEventMapResult do
		if not Set[i] then
			if typeof(T[Value]) == "table" then
				table.insert(T[Value], i)
			else
				T[Value] = { i }
			end
		end
	end
	for _, Value in List1 do
		local Entry = T[Value]
		
		if Entry then
			local Entry1 = Map5[Value]
			local FormatResult = if Entry1 then UseContextResult:Format(Entry1) else nil
			local Entry2 = Map7[Value]
			local FormatResult1 = if Entry2 then UseContextResult:Format(Entry2) else nil
			local Progress = p5[Value]
			local Entry3 = Set2[Value]
			
			if FormatResult then
				table.insert(List, {
					icon = Entry,
					text = FormatResult,
					actionText = if p6 then nil else FormatResult1,
					progress = Progress,
					hasProgress = Entry3,
					inputKeyCode = if p6 then Entry[1] else nil,
					eventName = if p6 then Value else nil
				})
			end
		end
	end
	return List
end

local function useShortcutBarFrameProps()
	-- upvalues: UseDesignTokensFunction (copy), UseSignalStateFunction (copy), DisplayModule (copy)
	local UseDesignTokensResult = UseDesignTokensFunction()
	local UseSignalStateResult = UseSignalStateFunction(DisplayModule.GetDisplayStore().getDeviceSafePadding)
	
	return {
		Position = UDim2.new(0.5, 0, 1, if UseDesignTokensResult then -UseDesignTokensResult.Size.Size_200 + UseSignalStateResult.bottom else 0),
		AnchorPoint = Vector2.new(0.5, 1)
	}
end

local function useShortcutBarItems()
	-- upvalues: ReactFocusNavigationModule (copy), ReactModule (copy), LocalizationRoactContext (copy), UseHeldProgressByEventFunction (copy), UseLastInputMethodFunction (copy), FFlagLuaAppResponsiveEnginePreferredInput (copy), ResponsiveModule (copy), NoShortcutBarWithTvRemote (copy), UseIsTvRemoteDeviceFunction (copy), FFlagStickyShortcutBarTvRemoteWithGamepad (copy), UseIsRealGamepadConnectedFunction (copy), FFlagShortcutBarPlatformGamepadIcons (copy), usePlatformGamepadImages (copy), UseSelectorFunction (copy), selectRoactGamepadBindings (copy), UseAppPolicyFunction (copy), FFlagEnableStickyShortcutBarOnAllPlatforms (copy), getGamepadItems (copy), getKeyboardItems (copy)
	local UseActiveEventMapResult = ReactFocusNavigationModule.useActiveEventMap()
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	local UseHeldProgressByEventResult = UseHeldProgressByEventFunction()
	local UseLastInputMethodResult = UseLastInputMethodFunction()
	local UsePreferredInputResult = if FFlagLuaAppResponsiveEnginePreferredInput then ResponsiveModule.usePreferredInput() else nil
	local UseIsTvRemoteDeviceResult = if NoShortcutBarWithTvRemote then UseIsTvRemoteDeviceFunction() else nil
	local UseIsRealGamepadConnectedResult = if FFlagStickyShortcutBarTvRemoteWithGamepad then UseIsRealGamepadConnectedFunction() else false
	local UsePlatformGamepadImagesResult = if FFlagShortcutBarPlatformGamepadIcons then usePlatformGamepadImages() else nil
	local UseSelectorResult = UseSelectorFunction(selectRoactGamepadBindings)
	local UseAppPolicyResult = UseAppPolicyFunction(function(p7)
		return p7.getStickyShortcutBarEnabled()
	end) or FFlagEnableStickyShortcutBarOnAllPlatforms
	
	if FFlagShortcutBarPlatformGamepadIcons and not UseAppPolicyResult then
		UsePlatformGamepadImagesResult = nil
	end
	local IsUsePreferredInputResultMatch: boolean = if FFlagLuaAppResponsiveEnginePreferredInput then UsePreferredInputResult == ResponsiveModule.Input.Directional else UseLastInputMethodResult == "Gamepad"
	
	return if IsUsePreferredInputResultMatch then if UseIsTvRemoteDeviceResult and not UseIsRealGamepadConnectedResult then {} else getGamepadItems(UseActiveEventMapResult, UseHeldProgressByEventResult, UseContextResult, UseSelectorResult, UseAppPolicyResult, UsePlatformGamepadImagesResult) else getKeyboardItems(UseActiveEventMapResult, UseHeldProgressByEventResult, UseContextResult, UseAppPolicyResult)
end

function useAppShortcutBarProps()
	-- upvalues: useShortcutBarFrameProps (copy), useShortcutBarItems (copy), CryoModule (copy)
	return CryoModule.Dictionary.union(useShortcutBarFrameProps(), { items = useShortcutBarItems() })
end

return useAppShortcutBarProps