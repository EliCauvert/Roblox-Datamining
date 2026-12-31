local CorePackages = game:GetService("CorePackages")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local SocialContextToastContainerFunction: (any, any, any) -> () = require(CorePackages.Workspace.Packages.SocialContextToasts).SocialContextToastContainer
local FFlagEnablePartyNudgeAfterJoin = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnablePartyNudgeAfterJoin
local GetFFlagEnableReferredPlayerJoinRemoteEventFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableReferredPlayerJoinRemoteEvent
local GetFIntReferredPlayerJoinRemoteEventTimeoutFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFIntReferredPlayerJoinRemoteEventTimeout
local HttpRequestModule = require(CorePackages.Packages.HttpRequest)
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
	end,
	maxRetryCount = if require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("SocialContextToastHttpRetryCount", 4) else nil
})
local Analytics = require(CorePackages.Workspace.Packages.Analytics).Analytics
local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local ReferredPlayerJoin = if GetFFlagEnableReferredPlayerJoinRemoteEventFunction() then RobloxReplicatedStorage:WaitForChild("ReferredPlayerJoin", GetFIntReferredPlayerJoinRemoteEventTimeoutFunction()) else nil
local FriendPlayerJoinedRemoteEventTimeout = game:DefineFastInt("FriendPlayerJoinedRemoteEventTimeout", 5)
SocialContextToastContainerFunction({
	networking = ConfigResult,
	playersService = game:GetService("Players"),
	apolloClient = require(game:GetService("CoreGui").RobloxGui.Modules.ApolloClient),
	analytics = Analytics.new(),
	ixpService = IXPServiceWrapper,
	eventIngest = EventIngest.new((game:GetService("EventIngestService"))),
	referredPlayerJoinRemoteEvent = ReferredPlayerJoin,
	showFriendJoinedPlayerToastRemoteEvent = RobloxReplicatedStorage:WaitForChild("ShowFriendJoinedPlayerToast", FriendPlayerJoinedRemoteEventTimeout),
	showPlayerJoinedFriendsToastRemoteEvent = if FFlagEnablePartyNudgeAfterJoin then RobloxReplicatedStorage:WaitForChild("ShowPlayerJoinedFriendsToast", FriendPlayerJoinedRemoteEventTimeout) else nil
}, tostring(game.GameId), (tostring(game.PlaceId)))