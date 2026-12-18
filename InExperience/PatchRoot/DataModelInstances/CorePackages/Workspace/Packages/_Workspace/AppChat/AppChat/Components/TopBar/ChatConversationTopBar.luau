local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreensModule = require(AppChat.EnumScreens)
local FFlagDebugAppChatEnableDomLocatorsModule = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local ChatTopBarBaseModule = require(script.Parent.ChatTopBarBase)
local CreateBackFuncModule = require(script.Parent.createBackFunc)
local GetTopBarStoreModule = require(AppChat.Stores.GetTopBarStore)
local HeaderBarTitleLeftAlignedModule = require(AppChat.Components.ChatConversation.HeaderBarTitleLeftAligned)
local UseChatPlacementContextFunction = require(AppChat.Contexts.ChatPlacementContext).useChatPlacementContext
local UsePinConversationModule = require(AppChat.Hooks.usePinConversation)
local FoundationModule = require(Parent.Foundation)
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local SignalsReactModule = require(Parent.SignalsReact)
local AppHeaderBarModule = require(Parent.AppHeaderBar)
local SquadJoinButtonModule = require(Parent.Squads.SquadJoinButton)
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local SquadComponentAccessWrapperModule = require(Parent.Squads.SquadComponentAccessWrapper)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagFriendsCallingClientGateDEV = SharedFlagsModule.FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingAlwaysShowCallButton = SharedFlagsModule.FFlagFriendsCallingAlwaysShowCallButton
local FFlagFriendsCallingDebugTraceLuaModule = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local FFlagFriendsCallingBugBashReportInChatModule = require(Parent.FriendsCalling.FFlagFriendsCallingBugBashReportInChat)
local BugBashReportButtonModule = if FFlagFriendsCallingBugBashReportInChatModule then require(Parent.FriendsCalling.BugBashReportButton) else nil
local FriendsCallingTelemetrySurfaceModule = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local UseIsCallButtonEligibleModule = if FFlagFriendsCallingClientGateDEV then require(AppChat.Hooks.useIsCallButtonEligible) else nil
local UseIsCallButtonDisabledModule = if FFlagFriendsCallingClientGateDEV then require(Parent.FriendsCalling.useIsCallButtonDisabled) else nil
local GetFFlagIsSquadEnabledFunction = SharedFlagsModule.GetFFlagIsSquadEnabled
local StartConversationCallModule = if FFlagFriendsCallingClientGateDEV then require(AppChat.Utils.startConversationCall) else nil
local UseSignalStateFunction = SignalsReactModule.useSignalState

local function noOp()
	return nil
end

return function(p1)
	-- upvalues: GetTopBarStoreModule (copy), UseSignalStateFunction (copy), FFlagFriendsCallingClientGateDEV (copy), UseIsCallButtonEligibleModule (copy), UseIsCallButtonDisabledModule (copy), UseChatPlacementContextFunction (copy), UsePinConversationModule (copy), UseLocalizationFunction (copy), AppHeaderBarModule (copy), CreateBackFuncModule (copy), StartConversationCallModule (copy), ReactModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FFlagFriendsCallingAlwaysShowCallButton (copy), GetFFlagIsSquadEnabledFunction (copy), FoundationModule (copy), FFlagFriendsCallingBugBashReportInChatModule (copy), FFlagDebugAppChatEnableDomLocatorsModule (copy), DomLocatorsModule (copy), BugBashReportButtonModule (copy), SquadComponentAccessWrapperModule (copy), SquadJoinButtonModule (copy), EnumScreensModule (copy), SquadButtonSourceEnum (copy), BuilderIconsModule (copy), HeaderBarTitleLeftAlignedModule (copy), ChatTopBarBaseModule (copy), noOp (copy)
	local ScreenName = p1.screenName
	local Navigation = p1.navigation
	local UseSignalStateResult = UseSignalStateFunction((GetTopBarStoreModule(false).getScreenTopBar(ScreenName)))
	local HeaderText = UseSignalStateResult.headerText or {}
	local BackButtonEnabled = UseSignalStateResult.backButtonEnabled
	local IsRoot = UseSignalStateResult.isRoot
	local ConversationId = UseSignalStateResult.conversationId
	local UseIsCallButtonEligibleModuleResult = if FFlagFriendsCallingClientGateDEV and UseIsCallButtonEligibleModule then UseIsCallButtonEligibleModule(ConversationId) else false
	local UseIsCallButtonDisabledModuleResult = if FFlagFriendsCallingClientGateDEV then UseIsCallButtonDisabledModule() else false
	local NavigateToChatDetails = UseSignalStateResult.navigateToChatDetails
	local RightPaddingOverride = UseSignalStateResult.rightPaddingOverride
	local UseChatPlacementContextResult = UseChatPlacementContextFunction()
	local UsePinConversationModuleResult = UsePinConversationModule(ConversationId)
	local UseLocalizationResult = UseLocalizationFunction({
		headerText = HeaderText.shouldLocalize and HeaderText.raw or nil
	})
	local MakeBackButtonFunction = AppHeaderBarModule.makeBackButton
	local BackFuncModule = CreateBackFuncModule({
		navigation = Navigation,
		navigateToRootStack = Navigation.getScreenProps("navigateToRootStack", nil),
		isRoot = IsRoot
	})
	local BackButton = if BackButtonEnabled then MakeBackButtonFunction(BackFuncModule) else nil
	local UseResult = if StartConversationCallModule == nil then nil else ReactModule.useCallback(function()
		-- upvalues: ConversationId (copy), StartConversationCallModule (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), FriendsCallingTelemetrySurfaceModule (upval)
		if ConversationId ~= nil then
			StartConversationCallModule(ConversationId, if FFlagFriendsCallingDebugTraceLuaModule then FriendsCallingTelemetrySurfaceModule.ChatConversationTopBar else nil)
			
			return
		end
	end, { ConversationId })
	local UseIsCallButtonEligibleModuleResult1 = FFlagFriendsCallingClientGateDEV and (ConversationId ~= nil and (UseIsCallButtonEligibleModuleResult or FFlagFriendsCallingAlwaysShowCallButton))
	local HasConversationId: boolean = not FFlagFriendsCallingClientGateDEV and (GetFFlagIsSquadEnabledFunction() and ConversationId ~= nil)
	local HasUseResult: boolean = UseIsCallButtonEligibleModuleResult1 and UseResult ~= nil
	local RenderRight = if HasUseResult or HasConversationId or UsePinConversationModuleResult.canPin then function()
		-- upvalues: HasUseResult (copy), ReactModule (upval), FoundationModule (upval), FFlagFriendsCallingBugBashReportInChatModule (upval), UseResult (copy), UseIsCallButtonDisabledModuleResult (copy), FFlagFriendsCallingAlwaysShowCallButton (upval), UseIsCallButtonEligibleModuleResult (copy), FFlagDebugAppChatEnableDomLocatorsModule (upval), DomLocatorsModule (upval), BugBashReportButtonModule (upval), HasConversationId (copy), SquadComponentAccessWrapperModule (upval), ConversationId (copy), SquadJoinButtonModule (upval), Navigation (copy), EnumScreensModule (upval), SquadButtonSourceEnum (upval), UseChatPlacementContextResult (copy), UsePinConversationModuleResult (copy), BuilderIconsModule (upval)
		local Element = if HasUseResult then ReactModule.createElement(FoundationModule.View, {
			tag = if FFlagFriendsCallingBugBashReportInChatModule then "row align-x-right align-y-center gap-xsmall auto-xy" else "row align-x-right align-y-center auto-xy"
		}, {
			CallButton = ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				icon = FoundationModule.Enums.IconName.Phone,
				size = FoundationModule.Enums.InputSize.Medium,
				onActivated = UseResult,
				isDisabled = UseIsCallButtonDisabledModuleResult or FFlagFriendsCallingAlwaysShowCallButton and not UseIsCallButtonEligibleModuleResult,
				testId = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatConversationTopBarButton("call") else nil,
				LayoutOrder = if FFlagFriendsCallingBugBashReportInChatModule then 1 else nil
			}),
			BugBashReport = if FFlagFriendsCallingBugBashReportInChatModule and BugBashReportButtonModule then ReactModule.createElement(BugBashReportButtonModule, { LayoutOrder = 2 }) else nil
		}) elseif HasConversationId then ReactModule.createElement(FoundationModule.View, { tag = "row align-x-right auto-xy" }, {
			GroupUpButton = ReactModule.createElement(SquadComponentAccessWrapperModule, { parentChannelId = ConversationId }, ReactModule.createElement(SquadJoinButtonModule, {
				isFullWidth = false,
				isInCard = false,
				layoutOrder = 0,
				shouldAnimate = true,
				shouldShowSignifier = true,
				conversationId = ConversationId,
				onActivated = function()
					-- upvalues: Navigation (upval), EnumScreensModule (upval), ConversationId (upval)
					Navigation.navigate(EnumScreensModule.SquadLobby, { conversationId = ConversationId })
				end,
				squadButtonSource = SquadButtonSourceEnum.ChatConversationScreen,
				squadLocation = UseChatPlacementContextResult.chatPlacement
			}))
		}) else nil
		
		return if UsePinConversationModuleResult.canPin then ReactModule.createElement(FoundationModule.View, {
			tag = "row align-x-right align-y-center auto-xy gap-small"
		}, {
			PinButton = ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				LayoutOrder = 1,
				testId = "chat-conversation-top-bar-pin",
				icon = if UsePinConversationModuleResult.isPinned then BuilderIconsModule.Icon.PinSlash else BuilderIconsModule.Icon.Pin,
				size = FoundationModule.Enums.InputSize.Medium,
				onActivated = UsePinConversationModuleResult.onTogglePin
			}),
			Actions = Element
		}) else Element
	end else nil
	
	return ReactModule.createElement(ChatTopBarBaseModule, {
		screenName = ScreenName,
		navigation = Navigation,
		renderLeft = noOp,
		renderCenter = function()
			-- upvalues: HeaderText (copy), UseLocalizationResult (copy), ReactModule (upval), HeaderBarTitleLeftAlignedModule (upval), BackButton (copy), RenderRight (copy), ConversationId (copy), NavigateToChatDetails (copy), RightPaddingOverride (copy)
			return ReactModule.createElement(HeaderBarTitleLeftAlignedModule, {
				renderLeft = BackButton,
				renderRight = RenderRight,
				titleText = HeaderText.shouldLocalize and UseLocalizationResult.headerText or (HeaderText.raw or ""),
				conversationId = ConversationId or "",
				navigateToChatDetails = NavigateToChatDetails or function() end,
				ignoreRightMargin = RightPaddingOverride ~= nil
			})
		end
	})
end