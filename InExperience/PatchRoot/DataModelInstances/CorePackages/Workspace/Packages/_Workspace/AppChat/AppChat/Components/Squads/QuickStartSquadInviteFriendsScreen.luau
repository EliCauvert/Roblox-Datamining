-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ResetForSquadLobbyForCompactModeModule = require(AppChat.Utils.resetForSquadLobbyForCompactMode)
local ResetForSquadLobbyForWideModeModule = require(AppChat.Utils.resetForSquadLobbyForWideMode)
local ArgCheckModule = require(Parent.ArgCheck)
local ReactModule = require(Parent.React)
local GetTopBarStoreModule = require(AppChat.Stores.GetTopBarStore)
local EnumScreensModule = require(AppChat.EnumScreens)
local NavProps = require(AppChat.Constants).NavProps
local QuickStartSquadInviteFriendsContainerModule = require(Parent.Squads.QuickStartSquadInviteFriendsContainer)
local QuickStartSquadInviteFriendsScreen = ReactModule.PureComponent:extend("QuickStartSquadInviteFriendsScreen")

function QuickStartSquadInviteFriendsScreen:navigationOptions()
	return { backButtonEnabled = true }
end

function QuickStartSquadInviteFriendsScreen.init(p1)
	-- upvalues: NavProps (copy), GetTopBarStoreModule (copy), EnumScreensModule (copy), ResetForSquadLobbyForWideModeModule (copy), ResetForSquadLobbyForCompactModeModule (copy)
	p1.wideMode = p1.props.navigation.getScreenProps(NavProps.WIDE_MODE, false)
	GetTopBarStoreModule(false).setScreenTopBar(EnumScreensModule.QuickStartSquadInviteFriends, {
		backButtonEnabled = true,
		systemButtonText = "Feature.Squads.Action.Start",
		headerText = {
			raw = "Feature.Squads.Action.Party",
			shouldLocalize = true
		}
	})
	
	function p1.navigateIntoSquadLobby(p2)
		-- upvalues: p1 (copy), NavProps (upval), ResetForSquadLobbyForWideModeModule (upval), ResetForSquadLobbyForCompactModeModule (upval)
		local ScreenProps = p1.props.navigation.getScreenProps(NavProps.WIDE_MODE, false)
		local PartyAttemptIdParam = p1.props.navigation.getParam("partyAttemptId", nil)
		
		if ScreenProps then
			ResetForSquadLobbyForWideModeModule(p1.props.navigation, p2, { squadCreateOrJoinAttemptId = PartyAttemptIdParam })
		else
			ResetForSquadLobbyForCompactModeModule(p1.props.navigation, p2, { squadCreateOrJoinAttemptId = PartyAttemptIdParam })
		end
	end
	
	function p1.onSelectedFriendsChanged(SystemButtonEnabled, SystemButtonActivated)
		-- upvalues: p1 (copy), GetTopBarStoreModule (upval), EnumScreensModule (upval)
		if p1.wideMode then
			GetTopBarStoreModule(false).setScreenTopBar(EnumScreensModule.QuickStartSquadInviteFriends, {
				systemButtonEnabled = SystemButtonEnabled,
				systemButtonActivated = SystemButtonActivated
			})
		end
	end
end

function QuickStartSquadInviteFriendsScreen.render(p1)
	-- upvalues: ArgCheckModule (copy), ReactModule (copy), QuickStartSquadInviteFriendsContainerModule (copy)
	local NavigationInCreateNewChatScreen = ArgCheckModule.isNotNil(p1.props.navigation, "navigation in CreateNewChatScreen")
	local TopBarHeightScreenProps = NavigationInCreateNewChatScreen.getScreenProps("topBarHeight", 0)
	local WideModeScreenProps = NavigationInCreateNewChatScreen.getScreenProps("wideMode", false)
	local PartyAttemptIdParam = p1.props.navigation.getParam("partyAttemptId", nil)
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, if WideModeScreenProps then -TopBarHeightScreenProps else 0)
	}, {
		ReactModule.createElement(QuickStartSquadInviteFriendsContainerModule, {
			navigateIntoSquadLobby = p1.navigateIntoSquadLobby,
			partyAttemptId = PartyAttemptIdParam,
			onSelectedFriendsChanged = p1.onSelectedFriendsChanged,
			shouldHideFooterButton = p1.wideMode
		})
	})
end

function QuickStartSquadInviteFriendsScreen.didMount(p1)
	if p1.wideMode then
		p1.onSelectedFriendsChanged(false, nil)
	end
end

return QuickStartSquadInviteFriendsScreen