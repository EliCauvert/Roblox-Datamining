local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local FoundationModule = require(Parent.Foundation)
local FriendsMenuModule = require(Parent.FriendsMenu)
local UserListModule = require(Parent.UserList)
local FFlagGameInviteInExpJoinCtaModule = require(GameInvite.Flags.FFlagGameInviteInExpJoinCta)
local FFlagGameInviteInExpGamepadNavigationModule = require(GameInvite.Flags.FFlagGameInviteInExpGamepadNavigation)
local UseSuspendGameInviteModalFocusModule = if FFlagGameInviteInExpGamepadNavigationModule then require(GameInvite.utils.useSuspendGameInviteModalFocus) else nil
local IsGameInviteJoinForPioneerEnabled = require(Parent.NotificationsCommon).isGameInviteJoinForPioneerEnabled
local FFlagUserListFixedRowHeightConfig = require(Parent.SharedFlags).FFlagUserListFixedRowHeightConfig
local FFlagInviteFriendsListAddEmptyState = require(Parent.SharedFlags).FFlagInviteFriendsListAddEmptyState
local _ = require(script.Parent.useGameInviteJoinCard)
local VerticalUserList = UserListModule.VerticalUserList.VerticalUserList
local FriendsMenuShareGameInviteLink = FriendsMenuModule.FriendsMenuShareGameInviteLink
local EmptyFriendsList = FriendsMenuModule.EmptyFriendsList
local FriendsListMsg = FriendsMenuModule.FriendsListMsg
local Configs = {
	disableRowActivation = true,
	showTrustedFriendIndicator = false,
	disableVirtualization = true,
	fixedRowHeight = if FFlagUserListFixedRowHeightConfig then true else nil
}

local function GameInviteJoinCardPortal(p1)
	-- upvalues: FoundationModule (copy), FFlagGameInviteInExpGamepadNavigationModule (copy), UseSuspendGameInviteModalFocusModule (copy), ReactRobloxModule (copy), ReactModule (copy)
	local UseOverlayResult = FoundationModule.Hooks.useOverlay()
	local JoinCard = p1.joinCard
	local CardComponent = JoinCard.cardComponent
	
	if FFlagGameInviteInExpGamepadNavigationModule then
		UseSuspendGameInviteModalFocusModule(UseOverlayResult ~= nil and CardComponent ~= nil)
	end
	return if UseOverlayResult == nil or CardComponent == nil then nil else ReactRobloxModule.createPortal({
		GameInviteJoinCard = ReactModule.createElement(CardComponent, {
			userId = JoinCard.userId,
			onJoin = JoinCard.join,
			onClose = JoinCard.close
		})
	}, UseOverlayResult)
end

local function _(p1)
	-- upvalues: ReactModule (copy), EmptyFriendsList (copy), FriendsListMsg (copy)
	return if p1 == "NoFriends" then ReactModule.createElement(EmptyFriendsList) else ReactModule.createElement(FriendsListMsg, {
		msgType = if p1 == "LoadFailed" then "errorFriendsList" else "noResultFriendsList"
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy), FriendsMenuShareGameInviteLink (copy), FFlagInviteFriendsListAddEmptyState (copy), EmptyFriendsList (copy), FriendsListMsg (copy), VerticalUserList (copy), Configs (copy), FFlagGameInviteInExpJoinCtaModule (copy), IsGameInviteJoinForPioneerEnabled (copy), GameInviteJoinCardPortal (copy)
	local CreateElementFunction1 = ReactModule.createElement
	local View = FoundationModule.View
	local config = {
		tag = "col",
		testId = "GameInviteFriendsListView",
		Size = p1.size,
		LayoutOrder = p1.layoutOrder
	}
	local config1 = {
		ShareGameInviteLink = if p1.showShareGameInviteLink then ReactModule.createElement(FriendsMenuShareGameInviteLink, { layoutOrder = 1 }) else nil
	}
	local CreateElementFunction = ReactModule.createElement
	local View1 = FoundationModule.View
	local config2 = {
		tag = "col fill size-full-0 padding-x-xxlarge",
		testId = "GameInviteFriendsListRows",
		LayoutOrder = 2
	}
	local t = {}
	local Element = nil
	
	if FFlagInviteFriendsListAddEmptyState and p1.emptyState then
		local EmptyState = p1.emptyState
		Element = if EmptyState == "NoFriends" then ReactModule.createElement(EmptyFriendsList) else ReactModule.createElement(FriendsListMsg, {
			msgType = if EmptyState == "LoadFailed" then "errorFriendsList" else "noResultFriendsList"
		})
	else
		Element = ReactModule.createElement(VerticalUserList, {
			isScrollEnabled = true,
			entities = p1.entities,
			renderRow = p1.renderRow,
			onRowSelected = p1.onRowSelected,
			onEndReached = p1.onEndReached,
			configs = Configs,
			ctaConfig = if FFlagGameInviteInExpJoinCtaModule or IsGameInviteJoinForPioneerEnabled then p1.ctaConfig else nil
		})
	end
	t.List = Element
	config1.Rows = CreateElementFunction(View1, config2, t)
	config1.JoinCard = if (FFlagGameInviteInExpJoinCtaModule or IsGameInviteJoinForPioneerEnabled) and (p1.joinCard and p1.joinCard.userId) then ReactModule.createElement(GameInviteJoinCardPortal, { joinCard = p1.joinCard }) else nil
	
	return CreateElementFunction1(View, config, config1)
end