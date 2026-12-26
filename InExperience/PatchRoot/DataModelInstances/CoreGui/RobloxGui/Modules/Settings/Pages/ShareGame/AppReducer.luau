-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CorePackages = game:GetService("CorePackages")
local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local ReducerDependencies = require(CorePackages.Workspace.Packages.NotificationsCommon).ReducerDependencies
local PlaceInfosReducerFunction = require(CorePackages.Workspace.Packages.PlaceInfoRodux).Reducers.PlaceInfosReducer
local UserReducerFunction = require(CorePackages.Workspace.Packages.UserLib).Reducers.UserReducer
local FriendsFunction = require(CorePackages.Workspace.Packages.LegacyFriendsRodux).Reducers.Friends
local FriendCountFunction = require(CorePackages.Workspace.Packages.LegacyFriendsRodux).Reducers.FriendCount
local FFlagRemoveUnusedFriendCountRoduxSlice = require(CorePackages.Workspace.Packages.SharedFlags).FFlagRemoveUnusedFriendCountRoduxSlice
local ConversationsSearchModule = require(ShareGame.Reducers.ConversationsSearch)
local DeviceInfoModule = require(ShareGame.Reducers.DeviceInfo)
local InvitesModule = require(ShareGame.Reducers.Invites)
local GameInfoModule = require(ShareGame.Reducers.GameInfo)
local PageModule = require(ShareGame.Reducers.Page)
local ToastsModule = require(ShareGame.Reducers.Toasts)
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux
local InstallReducerResult = ReducerDependencies.RoduxNetworking.installReducer()
local InstallReducerResult1 = ShareLinksRodux.installReducer()

return function(p1, p2)
	-- upvalues: ConversationsSearchModule (copy), DeviceInfoModule (copy), InvitesModule (copy), PageModule (copy), PlaceInfosReducerFunction (copy), ToastsModule (copy), UserReducerFunction (copy), FriendsFunction (copy), FFlagRemoveUnusedFriendCountRoduxSlice (copy), FriendCountFunction (copy), InstallReducerResult1 (copy), GameInfoModule (copy), InstallReducerResult (copy)
	local p3 = p1 or {}
	
	return {
		ConversationsSearch = ConversationsSearchModule(p3.ConversationsSearch, p2),
		DeviceInfo = DeviceInfoModule(p3.DeviceInfo, p2),
		Invites = InvitesModule(p3.Invites, p2),
		Page = PageModule(p3.Page, p2),
		PlaceInfos = PlaceInfosReducerFunction(p3.PlaceInfos, p2),
		Toasts = ToastsModule(p3.Toasts, p2),
		Users = UserReducerFunction(p3.Users, p2),
		Friends = FriendsFunction(p3.Friends, p2),
		FriendCount = if FFlagRemoveUnusedFriendCountRoduxSlice then nil else FriendCountFunction(p3.FriendCount, p2),
		ShareLinks = InstallReducerResult1(p3.ShareLinks, p2),
		GameInfo = GameInfoModule(p3.GameInfo, p2),
		NetworkStatus = InstallReducerResult(p3.NetworkStatus, p2)
	}
end