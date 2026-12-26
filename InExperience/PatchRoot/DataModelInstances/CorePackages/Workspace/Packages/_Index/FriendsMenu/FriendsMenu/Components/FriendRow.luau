-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Components = FriendsMenu.Components
local Parent = FriendsMenu.Parent
local Context = FriendsMenu.Context
local Enums = FriendsMenu.Enums
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local CryoModule = require(Parent.Cryo)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFFlagEnableCommonFriendsMenuFunction = SharedFlagsModule.GetFFlagEnableCommonFriendsMenu
local GetFFlagFriendsMenuDummyLoadingFriendsFixFunction = SharedFlagsModule.GetFFlagFriendsMenuDummyLoadingFriendsFix
local FFlagGameInviteLegacyListJoin = SharedFlagsModule.FFlagGameInviteLegacyListJoin
local FoundationModule = require(Parent.Foundation)
local UseCursorFunction = FoundationModule.Hooks.useCursor
local FriendThumbnailModule = require(Components.FriendThumbnail)
local FriendsMenuButtonModule = require(Components.FriendsMenuButton)
local FriendInfoModule = require(Components.FriendInfo)
local FriendsMenuCheckboxModule = require(Components.FriendsMenuCheckbox)
local InviteCallbackContextModule = if GetFFlagEnableCommonFriendsMenuFunction() then require(Context.InviteCallbackContext) else require(Context.InviteFriendContext)
local SelectedUsersContextModule = require(Context.SelectedUsersContext)
local FriendMenuTypeModule = require(Enums.FriendMenuType)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local _ = require(FriendsMenu.friendsMenuModalType)
local _UDim2 = UDim2.new(1, 0, 0.5, 0)
local _Vector2 = Vector2.new(1, 0.5)

local function v21() end

local Config = {
	sidePadding = 24,
	isFullRowActivatable = false,
	backgroundTransparency = nil
}

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), ReactModule (copy), UseStyleFunction (copy), InviteCallbackContextModule (copy), SelectedUsersContextModule (copy), UseCursorFunction (copy), FoundationModule (copy), GetFFlagFriendsMenuDummyLoadingFriendsFixFunction (copy), FriendMenuTypeModule (copy), v21 (copy), FriendThumbnailModule (copy), FFlagGameInviteLegacyListJoin (copy), FriendInfoModule (copy), FriendsMenuCheckboxModule (copy), _UDim2 (copy), _Vector2 (copy), FriendsMenuButtonModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local Theme = UseStyleFunction().Theme
	local Friend = JoinResult.friend
	assert(Friend, "friend should be non-nil. Silence type checker.")
	local UseContextResult = ReactModule.useContext(InviteCallbackContextModule)
	local UseContextResult1 = ReactModule.useContext(SelectedUsersContextModule)
	local SidePadding = JoinResult.sidePadding
	local UseCursorResult = UseCursorFunction(FoundationModule.Enums.CursorType.RoundedSlot)
	local NoIsFetchingFriends: boolean = JoinResult.isFullRowActivatable and not JoinResult.isFetchingFriends
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseContextResult (copy), Friend (copy), JoinResult (copy)
		if UseContextResult and UseContextResult.inviteSingleFriend and not Friend.isLoadingPlaceholder then
			UseContextResult.inviteSingleFriend(Friend.id, JoinResult.layoutOrder)
		end
	end, {
		UseContextResult,
		UseContextResult.inviteSingleFriend,
		Friend.id,
		Friend.isLoadingPlaceholder,
		JoinResult.layoutOrder
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseContextResult1 (copy), JoinResult (copy)
		if UseContextResult1.isFriendSelected(JoinResult.friend.id) then
			UseContextResult1.removeFriend(JoinResult.friend.id, JoinResult.friend.displayName)
		else
			UseContextResult1.addFriend(JoinResult.friend.id, JoinResult.friend.displayName)
		end
	end, {
		UseContextResult1.isFriendSelected,
		UseContextResult1.removeFriend,
		UseContextResult1.addFriend,
		JoinResult.friend.id
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: NoIsFetchingFriends (copy), GetFFlagFriendsMenuDummyLoadingFriendsFixFunction (upval), Friend (copy), JoinResult (copy), FriendMenuTypeModule (upval), UseResult (copy), UseResult1 (copy)
		if not NoIsFetchingFriends or GetFFlagFriendsMenuDummyLoadingFriendsFixFunction() and Friend.isLoadingPlaceholder then return end
		if JoinResult.menuType == FriendMenuTypeModule.MultiSelect then
			UseResult1()
		else
			UseResult()
		end
	end, {
		NoIsFetchingFriends,
		JoinResult.menuType,
		UseResult,
		UseResult1,
		Friend.isLoadingPlaceholder
	})
	
	return ReactModule.createElement("ImageButton", {
		Size = UDim2.new(1, 0, 0, 72),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = UseStateResult and Theme.BackgroundOnHover.Color or Theme.BackgroundDefault.Color,
		BackgroundTransparency = if UseStateResult then Theme.BackgroundOnHover.Transparency elseif JoinResult.backgroundTransparency then JoinResult.backgroundTransparency else Theme.BackgroundDefault.Transparency,
		BorderSizePixel = 0,
		LayoutOrder = JoinResult.layoutOrder,
		SelectionImageObject = if JoinResult.isFullRowActivatable then UseCursorResult else nil,
		[ReactModule.Event.MouseEnter] = function()
			-- upvalues: JoinResult (copy), UseStateResult2 (copy)
			if not JoinResult.isFetchingFriends then
				UseStateResult2(true)
			end
		end,
		[ReactModule.Event.MouseLeave] = function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end,
		[ReactModule.Event.Activated] = if GetFFlagFriendsMenuDummyLoadingFriendsFixFunction() and Friend.isLoadingPlaceholder then v21 elseif NoIsFetchingFriends then UseResult2 else v21,
		AutoButtonColor = NoIsFetchingFriends
	}, {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 12)
		}),
		Padding = ReactModule.createElement("UIPadding", {
			PaddingRight = UDim.new(0, SidePadding),
			PaddingLeft = UDim.new(0, SidePadding),
			PaddingBottom = UDim.new(0, 8),
			PaddingTop = UDim.new(0, 8)
		}),
		ThumbnailAndPresenceWrapper = ReactModule.createElement(FriendThumbnailModule, {
			LayoutOrder = 1,
			friend = Friend,
			isHoverRow = UseStateResult,
			size = UDim2.new(0, 56, 0, 56),
			position = UDim2.new(0, 0, 0.5, 0),
			anchorPoint = Vector2.new(0, 0.5),
			isFetchingFriends = JoinResult.isFetchingFriends
		}),
		UserInfo = if FFlagGameInviteLegacyListJoin and JoinResult.renderJoinButton then ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			Size = UDim2.new(1, -134, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			UIListLayout = ReactModule.createElement("UIListLayout", {
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 12)
			}),
			FriendInfo = ReactModule.createElement(FriendInfoModule, {
				LayoutOrder = 1,
				position = UDim2.new(0, 0, 0, 0),
				size = UDim2.fromScale(1, 0),
				friend = Friend,
				isFetchingFriendsNames = JoinResult.isFetchingFriendsNames
			}),
			JoinButton = JoinResult.renderJoinButton(Friend, 2)
		}) else ReactModule.createElement(FriendInfoModule, {
			LayoutOrder = 2,
			position = UDim2.new(0, 56, 0, 0),
			size = UDim2.new(1, -134, 0, 0),
			friend = Friend,
			isFetchingFriendsNames = JoinResult.isFetchingFriendsNames
		}),
		InviteButton = if JoinResult.menuType == FriendMenuTypeModule.MultiSelect then ReactModule.createElement(FriendsMenuCheckboxModule, {
			layoutOrder = 3,
			size = UDim2.new(0, 66, 0, 36),
			position = _UDim2,
			anchorPoint = _Vector2,
			friend = Friend,
			isDisabled = JoinResult.isFetchingFriends,
			selectable = not JoinResult.isFullRowActivatable and nil
		}) else ReactModule.createElement(FriendsMenuButtonModule, {
			layoutOrder = 3,
			size = UDim2.new(0, 66, 0, 36),
			position = _UDim2,
			anchorPoint = _Vector2,
			friend = Friend,
			onInvite = UseResult,
			isFullRowActivatable = JoinResult.isFullRowActivatable
		})
	})
end