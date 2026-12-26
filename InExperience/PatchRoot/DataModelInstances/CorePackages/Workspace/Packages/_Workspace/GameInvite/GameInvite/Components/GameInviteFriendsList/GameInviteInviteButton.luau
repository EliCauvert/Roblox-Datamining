-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FriendsMenuModule = require(Parent.FriendsMenu)
local NotificationsCommonModule = require(Parent.NotificationsCommon)
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local FFlagGameInviteInExpJoinCtaModule = require(GameInvite.Flags.FFlagGameInviteInExpJoinCta)
local IsGameInviteJoinForPioneerEnabled = NotificationsCommonModule.isGameInviteJoinForPioneerEnabled
local GameInviteConstantsModule = require(GameInvite.GameInviteConstants)
local FFlagUseSignalsForGameInvitesStatus = require(Parent.SharedFlags).FFlagUseSignalsForGameInvitesStatus
local GetGameInvitesStatusStore = if FFlagUseSignalsForGameInvitesStatus then NotificationsCommonModule.GetGameInvitesStatusStore else nil
local GetLocalizedStringsFunction = NotificationsCommonModule.LocalizationHelper.getLocalizedStrings
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local InviteStatus = FriendsMenuModule.InviteStatus
local Button = FoundationModule.Button
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local FillBehavior = FoundationModule.Enums.FillBehavior
local SizeConstraint = {
	MinSize = Vector2.new(GameInviteConstantsModule.Layout.JoinCtaMinWidth, 0),
	MaxSize = Vector2.new(GameInviteConstantsModule.Layout.JoinCtaMaxWidth, math.huge)
}
local Map = {
	inviteFriend = "Feature.SettingsHub.Action.InviteFriend",
	[InviteStatus.Success] = "Feature.SettingsHub.Label.Invited",
	[InviteStatus.Moderated] = "Feature.SettingsHub.Label.Moderated",
	[InviteStatus.Pending] = "Feature.SettingsHub.Label.Sending"
}

return function(p1)
	-- upvalues: ReactModule (copy), FriendsMenuModule (copy), FFlagUseSignalsForGameInvitesStatus (copy), SignalsModule (copy), GetGameInvitesStatusStore (copy), UseSignalStateFunction (copy), UseSelectorFunction (copy), GetLocalizedStringsFunction (copy), Map (copy), FFlagGameInviteInExpJoinCtaModule (copy), IsGameInviteJoinForPioneerEnabled (copy), InviteStatus (copy), Button (copy), ButtonVariant (copy), InputSize (copy), FillBehavior (copy), Text (copy), View (copy), SizeConstraint (copy)
	local UserId = p1.userId
	local RowNumber = p1.rowNumber
	local IsFetchingFriends = ReactModule.useContext(FriendsMenuModule.FriendsListContext).isFetchingFriends
	local InviteSingleFriendFunction = ReactModule.useContext(FriendsMenuModule.InviteFriendContext).inviteSingleFriend
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: InviteSingleFriendFunction (copy), UserId (copy), RowNumber (copy)
		InviteSingleFriendFunction(UserId, RowNumber)
	end, { InviteSingleFriendFunction, UserId, RowNumber })
	local UseMemoResult = if FFlagUseSignalsForGameInvitesStatus then ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), GetGameInvitesStatusStore (upval), UserId (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: GetGameInvitesStatusStore (upval), UserId (upval)
			return GetGameInvitesStatusStore(false).getGameInvitesStatus(p2)[UserId]
		end)
	end, { UserId }) else nil
	local UseSignalStateResult = if FFlagUseSignalsForGameInvitesStatus then UseSignalStateFunction(UseMemoResult) else UseSelectorFunction(function(p2)
		-- upvalues: UserId (copy)
		return p2.GameInvitesStatus[UserId]
	end)
	local LocalizedStrings = GetLocalizedStringsFunction(Map)
	
	if FFlagGameInviteInExpJoinCtaModule or IsGameInviteJoinForPioneerEnabled then
		local Element = if UseSignalStateResult == nil or UseSignalStateResult == InviteStatus.Failed then ReactModule.createElement(Button, {
			text = LocalizedStrings.inviteFriend,
			variant = ButtonVariant.Standard,
			size = InputSize.Small,
			fillBehavior = FillBehavior.Fill,
			isDisabled = IsFetchingFriends,
			onActivated = UseResult
		}) else ReactModule.createElement(Text, {
			tag = "fill auto-xy text-caption-large text-wrap text-align-x-center content-default",
			Text = LocalizedStrings[UseSignalStateResult] or LocalizedStrings.inviteFriend
		})
		
		return ReactModule.createElement(View, {
			tag = "row align-x-center align-y-center auto-xy",
			sizeConstraint = SizeConstraint,
			LayoutOrder = p1.layoutOrder
		}, { Content = Element })
	elseif UseSignalStateResult == nil or UseSignalStateResult == InviteStatus.Failed then
		return ReactModule.createElement(Button, {
			text = LocalizedStrings.inviteFriend,
			variant = ButtonVariant.Standard,
			size = InputSize.Small,
			isDisabled = IsFetchingFriends,
			onActivated = UseResult,
			LayoutOrder = p1.layoutOrder
		})
	else
		return ReactModule.createElement(Text, {
			tag = "auto-xy text-caption-large content-default",
			Text = LocalizedStrings[UseSignalStateResult] or LocalizedStrings.inviteFriend,
			LayoutOrder = p1.layoutOrder
		})
	end
end