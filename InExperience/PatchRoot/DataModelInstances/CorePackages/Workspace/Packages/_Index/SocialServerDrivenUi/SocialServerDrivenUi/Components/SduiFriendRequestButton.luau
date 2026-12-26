-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local FoundationModule = require(Parent.Foundation)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SignalsReactModule = require(Parent.SignalsReact)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local FirePlayerFriendAddTelemetryModule = require(SocialServerDrivenUi.Analytics.firePlayerFriendAddTelemetry)
local SduiRequestFriendshipActionModule = require(SocialServerDrivenUi.Actions.SduiRequestFriendshipAction)
local GetCurrentUserIdModule = require(SocialServerDrivenUi.Common.getCurrentUserId)
local FriendsStore = require(Parent.DataHydration).Friends.FriendsStore
local FriendsStoreChallengeNetworkModule = require(SocialServerDrivenUi.Networking.friendsStoreChallengeNetwork)
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local Enums = require(Parent.FriendsNetworking).Enums
local SduiActionType = SduiCoreSystemModule.SduiActionType
local IconButton = FoundationModule.IconButton
local Enums1 = FoundationModule.Enums
local FFlagSduiSearchPeoplePlayerTileTelemetry = SharedFlagsModule.FFlagSduiSearchPeoplePlayerTileTelemetry
local FFlagSduiFriendRequestButtonHideForSelfModule = require(SocialServerDrivenUi.Flags.FFlagSduiFriendRequestButtonHideForSelf)
local Small = Enums1.InputSize.Small
local RawValueResult = Enums.FriendshipOriginSourceType.PlayerSearch.rawValue()

return ReactModule.memo(function(p1)
	-- upvalues: UseDispatchFunction (copy), SignalsReactModule (copy), FriendsStore (copy), ReactModule (copy), SduiRequestFriendshipActionModule (copy), SduiActionType (copy), RawValueResult (copy), FriendsStoreChallengeNetworkModule (copy), SetCurrentToastMessageFunction (copy), FFlagSduiSearchPeoplePlayerTileTelemetry (copy), FirePlayerFriendAddTelemetryModule (copy), FFlagSduiFriendRequestButtonHideForSelfModule (copy), GetCurrentUserIdModule (copy), IconButton (copy), Enums1 (copy), Small (copy)
	local UserId = p1.userId
	local UseDispatchResult = UseDispatchFunction()
	local UseSignalStateResult = SignalsReactModule.useSignalState(FriendsStore.get().GetFriendshipStatus(UserId or "").data)
	local IsUseSignalStateResultMatch: boolean = UseSignalStateResult == Enum.FriendStatus.FriendRequestSent or UseSignalStateResult == Enum.FriendStatus.FriendRequestReceived
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: IsUseSignalStateResultMatch (copy), UserId (copy), p1 (copy), SduiRequestFriendshipActionModule (upval), SduiActionType (upval), RawValueResult (upval), FriendsStore (upval), FriendsStoreChallengeNetworkModule (upval), UseDispatchResult (copy), SetCurrentToastMessageFunction (upval), FFlagSduiSearchPeoplePlayerTileTelemetry (upval), FirePlayerFriendAddTelemetryModule (upval)
		if IsUseSignalStateResultMatch or UserId == nil then return end
		if p1.sduiContext then
			SduiRequestFriendshipActionModule({
				actionType = SduiActionType.RequestFriendship,
				actionParams = { targetUserId = UserId, source = p1.source }
			}, p1.analyticsContext, p1.sduiContext)
			
			return
		end
		FriendsStore.get().RequestFriendship(UserId, if typeof(p1.source) == "string" and p1.source ~= "" then p1.source else RawValueResult, nil, FriendsStoreChallengeNetworkModule):andThen(function()
			-- upvalues: UseDispatchResult (upval), SetCurrentToastMessageFunction (upval)
			UseDispatchResult(SetCurrentToastMessageFunction({
				toastMessage = "Feature.Friends.Action.FriendRequestSent",
				isLocalized = false
			}))
		end):catch(function(_)
			-- upvalues: UseDispatchResult (upval), SetCurrentToastMessageFunction (upval)
			UseDispatchResult(SetCurrentToastMessageFunction({
				toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong",
				isLocalized = false
			}))
		end)
		
		if FFlagSduiSearchPeoplePlayerTileTelemetry then
			FirePlayerFriendAddTelemetryModule(UserId, p1.analyticsContext, p1.sduiContext)
		end
	end, {
		IsUseSignalStateResultMatch, UserId, p1.source, UseDispatchResult,
		p1.analyticsContext, p1.sduiContext
	})
	
	if UseSignalStateResult == nil or UseSignalStateResult == Enum.FriendStatus.Friend then
		return nil
	elseif FFlagSduiFriendRequestButtonHideForSelfModule and UserId ~= nil and UserId == GetCurrentUserIdModule() then
		return nil
	else
		return ReactModule.createElement("TextButton", {
			BackgroundTransparency = 1,
			Text = "",
			AutomaticSize = Enum.AutomaticSize.XY,
			LayoutOrder = p1.layoutOrder,
			Visible = p1.visible == nil or p1.visible
		}, {
			Button = ReactModule.createElement(IconButton, {
				icon = "icons/common/plus_small",
				isCircular = true,
				variant = Enums1.ButtonVariant.OverMedia,
				isDisabled = IsUseSignalStateResultMatch,
				size = p1.size or Small,
				onActivated = UseResult
			})
		})
	end
end)