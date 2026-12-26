-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local EventIngestService = game:GetService("EventIngestService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local SocialContextToastContainerFunction: (any, any, any) -> () = require(CorePackages.Workspace.Packages.SocialContextToasts).SocialContextToastContainer
local FFlagEnablePartyNudgeAfterJoin = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnablePartyNudgeAfterJoin
local FFlagShowFriendJoinedYouToastForNonReferredJoins = require(CorePackages.Workspace.Packages.SharedFlags).FFlagShowFriendJoinedYouToastForNonReferredJoins
local GetFFlagEnableReferredPlayerJoinRemoteEventFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableReferredPlayerJoinRemoteEvent
local GetFIntReferredPlayerJoinRemoteEventTimeoutFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFIntReferredPlayerJoinRemoteEventTimeout
local FFlagLuaAppDefaultHttpRetry = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaAppDefaultHttpRetry
local HttpRequestModule = require(CorePackages.Packages.HttpRequest)
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
	end,
	maxRetryCount = if FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("SocialContextToastHttpRetryCount", 4) else nil
})
local ApolloClientModule = require(game:GetService("CoreGui").RobloxGui.Modules.ApolloClient)
local Analytics = require(CorePackages.Workspace.Packages.Analytics).Analytics
local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local ReferredPlayerJoin = if GetFFlagEnableReferredPlayerJoinRemoteEventFunction() then RobloxReplicatedStorage:WaitForChild("ReferredPlayerJoin", GetFIntReferredPlayerJoinRemoteEventTimeoutFunction()) else nil
local ShowFriendJoinedPlayerToast = nil
local ShowPlayerJoinedFriendsToast = nil
local FriendPlayerJoinedRemoteEventTimeout = game:DefineFastInt("FriendPlayerJoinedRemoteEventTimeout", 5)

if FFlagEnablePartyNudgeAfterJoin or FFlagShowFriendJoinedYouToastForNonReferredJoins then
	ShowFriendJoinedPlayerToast = RobloxReplicatedStorage:WaitForChild("ShowFriendJoinedPlayerToast", FriendPlayerJoinedRemoteEventTimeout)
end
if FFlagEnablePartyNudgeAfterJoin then
	ShowPlayerJoinedFriendsToast = RobloxReplicatedStorage:WaitForChild("ShowPlayerJoinedFriendsToast", FriendPlayerJoinedRemoteEventTimeout)
end
SocialContextToastContainerFunction({
	networking = ConfigResult,
	playersService = Players,
	apolloClient = ApolloClientModule,
	analytics = Analytics.new(),
	ixpService = IXPServiceWrapper,
	eventIngest = EventIngest.new(EventIngestService),
	referredPlayerJoinRemoteEvent = ReferredPlayerJoin,
	showFriendJoinedPlayerToastRemoteEvent = ShowFriendJoinedPlayerToast,
	showPlayerJoinedFriendsToastRemoteEvent = ShowPlayerJoinedFriendsToast
}, tostring(game.GameId), (tostring(game.PlaceId)))