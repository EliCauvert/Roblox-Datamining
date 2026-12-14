local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local ConstantsModule = require(AppChat.Constants)
local EnumScreensModule = require(AppChat.EnumScreens)
local ChatTopBarBaseModule = require(script.Parent.ChatTopBarBase)
local GetTopBarStoreModule = require(AppChat.Stores.GetTopBarStore)
local SearchTopBarModule = require(AppChat.Components.ChatLanding.SearchTopBar)
local ChatLandingSearchRowModule = require(script.Parent.ChatLandingSearchRow)
local UseChatLandingSearchFadeModule = require(script.Parent.useChatLandingSearchFade)
local GetScrollAwayHeaderPositionModule = require(script.Parent.getScrollAwayHeaderPosition)
local SnoozeToastNotificationsButtonModule = require(AppChat.Components.ChatLanding.SnoozeToastNotificationsButton)
local UseChatLandingVisibilityModule = require(AppChat.Hooks.useChatLandingVisibility)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryEventsModule = require(AppChat.Components.ChatLanding.ChatLandingTelemetryEvents)
local StreamNotificationsBellIcon = require(Parent.StreamNotifications).StreamNotificationsBellIcon
local UseDisplayOrderAboveFriendsChatModule = require(AppChat.App.useDisplayOrderAboveFriendsChat)
local IconButton = UIBloxModule.App.Button.IconButton
local Images = UIBloxModule.App.ImageSet.Images
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFFlagIsSquadEnabledFunction = SharedFlagsModule.GetFFlagIsSquadEnabled
local FFlagKeepSideSheetOpenBesideMenu = SharedFlagsModule.FFlagKeepSideSheetOpenBesideMenu
local FFlagAppChatFoundationSearchInputModule = require(AppChat.Flags.FFlagAppChatFoundationSearchInput)
local FFlagAppChatWideAlwaysVisibleSearchBoxModule = require(AppChat.Flags.FFlagAppChatWideAlwaysVisibleSearchBox)
local FFlagAppChatSearchFadeMotionModule = require(AppChat.Flags.FFlagAppChatSearchFadeMotion)
local FFlagAppIaScrollAway = SharedFlagsModule.FFlagAppIaScrollAway
local FFlagEnableHeaderBarButtonsUpdate = SharedFlagsModule.FFlagEnableHeaderBarButtonsUpdate
local FFlagStreamNotificationBellEntryPoint = SharedFlagsModule.FFlagStreamNotificationBellEntryPoint
local FFlagDebugAppChatEnableDomLocatorsModule = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatLandingNotifBtnTelemetryModule = require(AppChat.Flags.FFlagAppChatLandingNotifBtnTelemetry)
local ThemeBackgroundModule = require(Parent.ThemeBackground)
local FlyoutLeftHeader = require(Parent.FlyoutSidePanel).Components.FlyoutLeftHeader
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP

local function SearchTopBarWrapper()
	-- upvalues: GetTopBarStoreModule (copy), EnumScreensModule (copy), UseLocalizationFunction (copy), ReactModule (copy), SearchTopBarModule (copy)
	local TopBarStoreModule = GetTopBarStoreModule(false)
	local SetScreenTopBarFunction = TopBarStoreModule.setScreenTopBar
	local v1 = TopBarStoreModule.getScreenTopBar(EnumScreensModule.ChatLanding)(false)
	local UseLocalizationResult = UseLocalizationFunction({
		searchPlaceholderText = "Feature.Chat.Label.SearchWord",
		cancelText = "Feature.Chat.Action.Cancel"
	})
	
	return ReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0) }, {
		filterBox = ReactModule.createElement(SearchTopBarModule, {
			initialInputText = v1.filterText,
			cancelText = UseLocalizationResult.cancelText,
			searchPlaceholderText = UseLocalizationResult.searchPlaceholderText,
			captureFocusOnMount = v1.shouldAutoFocusCenter,
			onSelectCallback = ReactModule.useCallback(function()
				-- upvalues: v1 (copy)
				local CloseInputBarFunction: () -> () = v1.closeInputBar
				
				if CloseInputBarFunction then
					CloseInputBarFunction()
				end
			end, { v1.closeInputBar }),
			resetOnMount = ReactModule.useCallback(function()
				-- upvalues: SetScreenTopBarFunction (copy), EnumScreensModule (upval)
				SetScreenTopBarFunction(EnumScreensModule.ChatLanding, { shouldAutoFocusCenter = false })
			end, { SetScreenTopBarFunction }),
			cancelCallback = ReactModule.useCallback(function()
				-- upvalues: SetScreenTopBarFunction (copy), EnumScreensModule (upval)
				SetScreenTopBarFunction(EnumScreensModule.ChatLanding, { shouldRenderCenter = false, filterText = "" })
			end, { SetScreenTopBarFunction }),
			textChangedCallback = ReactModule.useCallback(function(FilterText)
				-- upvalues: SetScreenTopBarFunction (copy), EnumScreensModule (upval)
				SetScreenTopBarFunction(EnumScreensModule.ChatLanding, { filterText = FilterText })
			end, { SetScreenTopBarFunction })
		})
	})
end

local function v38()
	-- upvalues: ReactModule (copy), SearchTopBarWrapper (copy)
	return ReactModule.createElement(SearchTopBarWrapper)
end

return function(p1)
	-- upvalues: ConstantsModule (copy), GetTopBarStoreModule (copy), UseSignalStateFunction (copy), UseChatLandingVisibilityModule (copy), UseTelemetryModule (copy), ChatLandingTelemetryLayerModule (copy), FFlagKeepSideSheetOpenBesideMenu (copy), UseDisplayOrderAboveFriendsChatModule (copy), FFlagAppChatSearchFadeMotionModule (copy), UseChatLandingSearchFadeModule (copy), ThemeBackgroundModule (copy), UseLocalizationFunction (copy), ReactModule (copy), ChatLandingSearchRowModule (copy), FFlagAppChatFoundationSearchInputModule (copy), v38 (copy), EnumScreensModule (copy), ChatLandingTelemetryEventsModule (copy), FlyoutLeftHeader (copy), FlyoutSidePanelIXP (copy), FFlagAppChatWideAlwaysVisibleSearchBoxModule (copy), FFlagEnableHeaderBarButtonsUpdate (copy), FoundationModule (copy), FFlagDebugAppChatEnableDomLocatorsModule (copy), DomLocatorsModule (copy), StreamNotificationsBellIcon (copy), FFlagStreamNotificationBellEntryPoint (copy), AppPage (copy), FFlagAppChatLandingNotifBtnTelemetryModule (copy), SnoozeToastNotificationsButtonModule (copy), IconButton (copy), Images (copy), GetFFlagIsSquadEnabledFunction (copy), FFlagAppIaScrollAway (copy), GetScrollAwayHeaderPositionModule (copy), ChatTopBarBaseModule (copy)
	local ScreenName = p1.screenName
	local Navigation = p1.navigation
	local IsInExperienceScreenProps = Navigation.getScreenProps("isInExperience", false)
	local WideModeScreenProps = Navigation.getScreenProps("wideMode", false)
	local IconButtonWidth = ConstantsModule:GetIconButtonWidth(WideModeScreenProps)
	local TopBarStoreModule = GetTopBarStoreModule(false)
	local SetScreenTopBarFunction = TopBarStoreModule.setScreenTopBar
	local UseSignalStateResult = UseSignalStateFunction((TopBarStoreModule.getScreenTopBar(ScreenName)))
	local UseChatLandingVisibilityModuleResult = UseChatLandingVisibilityModule()
	local UseTelemetryModuleResult = UseTelemetryModule(ChatLandingTelemetryLayerModule.Context)
	local UseDisplayOrderAboveFriendsChatModuleResult = if FFlagKeepSideSheetOpenBesideMenu then UseDisplayOrderAboveFriendsChatModule() else nil
	local ShouldRenderCenter = UseSignalStateResult.shouldRenderCenter
	local UseChatLandingSearchFadeModuleResult = if FFlagAppChatSearchFadeMotionModule then UseChatLandingSearchFadeModule(ShouldRenderCenter == true) else nil
	local UseThemeBackgroundResult = if FFlagAppChatSearchFadeMotionModule then ThemeBackgroundModule.useThemeBackground() else nil
	local RightHidden = UseSignalStateResult.rightHidden
	local HeaderText = UseSignalStateResult.headerText or { raw = "", shouldLocalize = false }
	local UseLocalizationResult = UseLocalizationFunction({
		headerText = HeaderText.shouldLocalize and HeaderText.raw or nil
	})
	local HeaderText1 = HeaderText.shouldLocalize and UseLocalizationResult.headerText or (HeaderText.raw or "")
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: ReactModule (upval), ChatLandingSearchRowModule (upval), WideModeScreenProps (copy)
		return ReactModule.createElement(ChatLandingSearchRowModule, {
			exitVariant = if WideModeScreenProps then "Cancel" else "Chevron"
		})
	end, { WideModeScreenProps })
	local UseResult1 = if ShouldRenderCenter then if FFlagAppChatFoundationSearchInputModule then UseResult else v38 else nil
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: SetScreenTopBarFunction (copy), EnumScreensModule (upval), UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval)
		SetScreenTopBarFunction(EnumScreensModule.ChatLanding, {
			shouldRenderCenter = true,
			shouldAutoFocusCenter = true,
			isSecondary = true
		})
		UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatLandingSearchBtnClicked, {})
	end, { UseTelemetryModuleResult, SetScreenTopBarFunction })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: Navigation (copy), EnumScreensModule (upval), UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval)
		Navigation.navigate(EnumScreensModule.CreateNewChat)
		UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatLandingComposeBtnClicked, {})
	end, { UseTelemetryModuleResult, Navigation })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval)
		UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatLandingNotifBtnClicked, {})
	end, { UseTelemetryModuleResult })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: ReactModule (upval), FlyoutLeftHeader (upval), HeaderText1 (copy), FlyoutSidePanelIXP (upval)
		return ReactModule.createElement(FlyoutLeftHeader, {
			titleText = HeaderText1,
			isFlyoutEntrypointEnabled = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled(),
			isAlternateEntryPointEnabled = FlyoutSidePanelIXP.isAlternateEntryPointEnabled()
		})
	end, { HeaderText1 })
	local TopBarShowSearch = (not FFlagAppChatWideAlwaysVisibleSearchBoxModule or not WideModeScreenProps) and UseChatLandingVisibilityModuleResult.topBarShowSearch
	local TopBarShowCreateChatGroup = UseChatLandingVisibilityModuleResult.topBarShowCreateChatGroup
	local TopBarShowNotifications = UseChatLandingVisibilityModuleResult.topBarShowNotifications
	local TopBarShowSnoozeNotifications = UseChatLandingVisibilityModuleResult.topBarShowSnoozeNotifications
	local NotificationCount = UseChatLandingVisibilityModuleResult.notificationCount
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: RightHidden (copy), FFlagEnableHeaderBarButtonsUpdate (upval), ReactModule (upval), FoundationModule (upval), TopBarShowSearch (ref), FFlagDebugAppChatEnableDomLocatorsModule (upval), DomLocatorsModule (upval), UseResult2 (copy), TopBarShowCreateChatGroup (copy), UseResult3 (copy), TopBarShowNotifications (copy), StreamNotificationsBellIcon (upval), NotificationCount (copy), FFlagStreamNotificationBellEntryPoint (upval), AppPage (upval), FFlagAppChatLandingNotifBtnTelemetryModule (upval), UseResult4 (copy), UseDisplayOrderAboveFriendsChatModuleResult (copy), TopBarShowSnoozeNotifications (copy), SnoozeToastNotificationsButtonModule (upval), IconButtonWidth (copy), IconButton (upval), Images (upval), GetFFlagIsSquadEnabledFunction (upval), WideModeScreenProps (copy)
		return if RightHidden then nil elseif FFlagEnableHeaderBarButtonsUpdate then ReactModule.createElement(FoundationModule.View, {
			tag = "row align-x-right align-y-center gap-xsmall auto-xy"
		}, {
			filter = if TopBarShowSearch then ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				LayoutOrder = 1,
				size = FoundationModule.Enums.InputSize.Medium,
				icon = FoundationModule.Enums.IconName.MagnifyingGlass,
				testId = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatLandingTopBarIconButton("search") else nil,
				onActivated = UseResult2
			}) else nil,
			createNewChat = if TopBarShowCreateChatGroup then ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				LayoutOrder = 2,
				size = FoundationModule.Enums.InputSize.Medium,
				icon = FoundationModule.Enums.IconName.PencilSquare,
				testId = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatLandingTopBarIconButton("createChat") else nil,
				onActivated = UseResult3
			}) else nil,
			notifications = if TopBarShowNotifications then ReactModule.createElement(StreamNotificationsBellIcon, {
				layoutOrder = 3,
				notificationCount = NotificationCount,
				entryPoint = if FFlagStreamNotificationBellEntryPoint then AppPage.Chat else nil,
				onActivated = if FFlagAppChatLandingNotifBtnTelemetryModule then UseResult4 else nil,
				testId = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatLandingTopBarIconButton("notifications") else nil,
				displayOrder = UseDisplayOrderAboveFriendsChatModuleResult
			}) else nil,
			snoozeChatNotifications = if TopBarShowSnoozeNotifications then ReactModule.createElement(SnoozeToastNotificationsButtonModule, {
				layoutOrder = 4,
				size = UDim2.new(0, IconButtonWidth, 1, 0)
			}) else nil
		}) else ReactModule.createElement(ReactModule.Fragment, nil, {
			filter = TopBarShowSearch and (if FFlagDebugAppChatEnableDomLocatorsModule then ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				LayoutOrder = 1,
				size = FoundationModule.Enums.InputSize.Medium,
				icon = FoundationModule.Enums.IconName.MagnifyingGlass,
				testId = DomLocatorsModule.chatLandingTopBarIconButton("search"),
				onActivated = UseResult2
			}) else ReactModule.createElement(IconButton, {
				layoutOrder = 1,
				size = UDim2.new(0, IconButtonWidth, 1, 0),
				icon = Images["icons/common/search"],
				onActivated = UseResult2
			})),
			createNewChat = TopBarShowCreateChatGroup and (if FFlagDebugAppChatEnableDomLocatorsModule then ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				LayoutOrder = 2,
				size = FoundationModule.Enums.InputSize.Medium,
				icon = FoundationModule.Enums.IconName.PlusLarge,
				testId = DomLocatorsModule.chatLandingTopBarIconButton("createChat"),
				onActivated = UseResult3
			}) else ReactModule.createElement(IconButton, {
				layoutOrder = 2,
				size = UDim2.new(0, IconButtonWidth, 1, 0),
				icon = if GetFFlagIsSquadEnabledFunction() then Images["icons/common/plus"] else Images["icons/actions/compose"],
				onActivated = UseResult3
			})),
			notifications = TopBarShowNotifications and (if FFlagDebugAppChatEnableDomLocatorsModule then ReactModule.createElement(FoundationModule.View, {
				tag = "row align-x-center align-y-center radius-circle",
				Size = UDim2.new(0, IconButtonWidth, 0, IconButtonWidth),
				testId = DomLocatorsModule.chatLandingTopBarIconButton("notifications")
			}, {
				BellIcon = ReactModule.createElement(StreamNotificationsBellIcon, {
					notificationCount = NotificationCount,
					compactWidth = not WideModeScreenProps,
					entryPoint = if FFlagStreamNotificationBellEntryPoint then AppPage.Chat else nil,
					onActivated = if FFlagAppChatLandingNotifBtnTelemetryModule then UseResult4 else nil,
					displayOrder = UseDisplayOrderAboveFriendsChatModuleResult
				})
			}) else ReactModule.createElement(StreamNotificationsBellIcon, {
				layoutOrder = 3,
				notificationCount = NotificationCount,
				compactWidth = not WideModeScreenProps,
				entryPoint = if FFlagStreamNotificationBellEntryPoint then AppPage.Chat else nil,
				onActivated = if FFlagAppChatLandingNotifBtnTelemetryModule then UseResult4 else nil,
				displayOrder = UseDisplayOrderAboveFriendsChatModuleResult
			})),
			snoozeChatNotifications = if TopBarShowSnoozeNotifications then ReactModule.createElement(SnoozeToastNotificationsButtonModule, {
				layoutOrder = 4,
				size = UDim2.new(0, IconButtonWidth, 1, 0)
			}) else nil
		})
	end, {
		IconButtonWidth, NotificationCount, UseResult3, UseResult2,
		if FFlagAppChatLandingNotifBtnTelemetryModule then UseResult4 else false,
		RightHidden, TopBarShowCreateChatGroup, TopBarShowNotifications,
		TopBarShowSearch, TopBarShowSnoozeNotifications, WideModeScreenProps,
		UseDisplayOrderAboveFriendsChatModuleResult
	})
	local NoIsInExperienceScreenProps: boolean = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled() and not IsInExperienceScreenProps
	
	if FFlagAppChatSearchFadeMotionModule and UseChatLandingSearchFadeModuleResult and (FFlagAppChatFoundationSearchInputModule and not WideModeScreenProps) then
		local FadeProgress = UseChatLandingSearchFadeModuleResult.fadeProgress
		local TopBarHeightScreenProps = Navigation.getScreenProps("topBarHeight", 0)
		local NoIsInExperienceScreenProps1: boolean = UseThemeBackgroundResult == nil and (FFlagAppIaScrollAway and not IsInExperienceScreenProps)
		
		return ReactModule.createElement(FoundationModule.View, {
			LayoutOrder = -1,
			Size = UDim2.new(1, 0, 0, TopBarHeightScreenProps),
			ZIndex = if FFlagAppIaScrollAway then 2 else nil
		}, {
			Background = if NoIsInExperienceScreenProps1 then ReactModule.createElement(FoundationModule.View, {
				tag = "size-full bg-surface-0",
				testId = "ChatLandingTopBar.Background",
				ZIndex = 0,
				Position = GetScrollAwayHeaderPositionModule(TopBarHeightScreenProps, IsInExperienceScreenProps)
			}) else nil,
			DefaultBar = ReactModule.createElement(FoundationModule.View, {
				tag = "size-full",
				testId = "ChatLandingTopBar.DefaultBar",
				GroupTransparency = FadeProgress,
				Visible = FadeProgress:map(function(p2: number): boolean
					return p2 < 1
				end)
			}, {
				TopBar = ReactModule.createElement(ChatTopBarBaseModule, {
					screenName = ScreenName,
					navigation = Navigation,
					renderRight = if UseChatLandingSearchFadeModuleResult.isDefaultLayerRendered then UseResult6 else nil,
					renderLeft = if NoIsInExperienceScreenProps then UseResult5 else nil,
					hideTitle = NoIsInExperienceScreenProps
				})
			}),
			SearchBar = if UseChatLandingSearchFadeModuleResult.isSearchLayerRendered then ReactModule.createElement(FoundationModule.View, {
				tag = "size-full",
				testId = "ChatLandingTopBar.SearchBar",
				ZIndex = 2,
				GroupTransparency = FadeProgress:map(function(p2: number): number
					return 1 - p2
				end),
				Visible = if ShouldRenderCenter then true else FadeProgress:map(function(p2: number): boolean
					return p2 > 0
				end),
				ref = UseChatLandingSearchFadeModuleResult.searchLayerRef
			}, {
				TopBar = ReactModule.createElement(ChatTopBarBaseModule, {
					screenName = ScreenName,
					navigation = Navigation,
					renderCenter = UseResult
				})
			}) else nil
		})
	else
		return ReactModule.createElement(ChatTopBarBaseModule, {
			screenName = ScreenName,
			navigation = Navigation,
			renderRight = if ShouldRenderCenter then nil else UseResult6,
			renderCenter = UseResult1,
			renderLeft = if NoIsInExperienceScreenProps then UseResult5 else nil,
			hideTitle = NoIsInExperienceScreenProps
		})
	end
end