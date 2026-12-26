-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local Context = FriendsMenu.Context
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local NormalizeFontFaceFunction = require(Parent.Foundation).Utility.normalizeFontFace
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local FFlagUseSignalsForGameInvitesStatus = require(Parent.SharedFlags).FFlagUseSignalsForGameInvitesStatus
local GetGameInvitesStatusStore = if FFlagUseSignalsForGameInvitesStatus then require(Parent.NotificationsCommon).GetGameInvitesStatusStore else nil
local LocalizationHelper = require(Parent.NotificationsCommon).LocalizationHelper
local ConstantsModule = require(FriendsMenu.Constants)
local FriendsListContextModule = require(Context.FriendsListContext)
local _ = require(FriendsMenu.friendsMenuModalType)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local Button = UIBloxModule.App.Button.Button
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local StandardButtonSize = UIBloxModule.App.Button.Enum.StandardButtonSize
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local InviteStatus = ConstantsModule.InviteStatus
local GetLocalizedStringsFunction = LocalizationHelper.getLocalizedStrings
local Map = {
	inviteFriend = "Feature.SettingsHub.Action.InviteFriend",
	[InviteStatus.Success] = "Feature.SettingsHub.Label.Invited",
	[InviteStatus.Moderated] = "Feature.SettingsHub.Label.Moderated",
	[InviteStatus.Pending] = "Feature.SettingsHub.Label.Sending"
}

return function(p1)
	-- upvalues: FFlagUseSignalsForGameInvitesStatus (copy), ReactModule (copy), SignalsModule (copy), GetGameInvitesStatusStore (copy), UseSignalStateFunction (copy), UseSelectorFunction (copy), GetLocalizedStringsFunction (copy), Map (copy), FriendsListContextModule (copy), UseStyleFunction (copy), InviteStatus (copy), Button (copy), ButtonType (copy), StandardButtonSize (copy), NormalizeFontFaceFunction (copy)
	local UseSignalStateResult = nil
	if FFlagUseSignalsForGameInvitesStatus then
		local Id = p1.friend and p1.friend.id
		UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), GetGameInvitesStatusStore (upval), Id (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: GetGameInvitesStatusStore (upval), Id (upval)
				return GetGameInvitesStatusStore(false).getGameInvitesStatus(p2)[Id]
			end)
		end, { Id })))
	else
		UseSignalStateResult = UseSelectorFunction(function(p2)
			-- upvalues: p1 (copy)
			local Friend = p1.friend
			assert(Friend, "friend should be non-nil. Silence type checker.")
			
			return p2.GameInvitesStatus[Friend.id]
		end)
	end
	local LocalizedStrings = GetLocalizedStringsFunction(Map)
	local UseContextResult = ReactModule.useContext(FriendsListContextModule)
	local UseStyleResult = UseStyleFunction()
	local Theme = UseStyleResult and UseStyleResult.Theme
	local _Font = UseStyleResult and UseStyleResult.Font
	local IsFetchingFriends = UseContextResult.isFetchingFriends
	local ScaledBaseSize = _Font.BaseSize * _Font.CaptionHeader.RelativeSize
	
	if if UseSignalStateResult then UseSignalStateResult == InviteStatus.Failed and not p1.isFullRowActivatable else not p1.isFullRowActivatable then
		return ReactModule.createElement(Button, {
			isLoading = false,
			fitContent = true,
			buttonType = ButtonType.Secondary,
			isDisabled = IsFetchingFriends,
			onActivated = p1.onInvite,
			standardSize = StandardButtonSize.XSmall,
			anchorPoint = p1.anchorPoint,
			position = p1.position,
			text = LocalizedStrings.inviteFriend,
			layoutOrder = p1.layoutOrder
		})
	else
		return ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			TextWrapped = true,
			Text = LocalizedStrings[UseSignalStateResult] or LocalizedStrings.inviteFriend,
			TextSize = ScaledBaseSize,
			Size = p1.size,
			AnchorPoint = p1.anchorPoint,
			Position = p1.position,
			TextColor3 = Theme.TextDefault.Color,
			FontFace = NormalizeFontFaceFunction(UseStyleResult.Tokens.Typography.CaptionLarge.Font),
			LayoutOrder = p1.layoutOrder
		})
	end
end