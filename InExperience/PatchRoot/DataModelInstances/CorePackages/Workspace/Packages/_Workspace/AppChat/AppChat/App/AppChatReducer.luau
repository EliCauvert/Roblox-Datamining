-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local GameDetailRoduxModule = require(Parent.GameDetailRodux)
local HttpModule = require(Parent.Http)
local PlayabilityRoduxModule = require(Parent.PlayabilityRodux)
local RoduxModule = require(Parent.Rodux)
local ConstantsModule = require(Parent.SquadsCore.Constants)
local InstallReducerModule = require(Parent.SquadsCore.installReducer)
local GetFFlagIsSquadEnabledFunction = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagRemoveUnusedFriendCountRoduxSlice = require(Parent.SharedFlags).FFlagRemoveUnusedFriendCountRoduxSlice
local FormFactorReducer = require(Parent.FormFactor).FormFactorReducer
local UserLibModule = require(Parent.UserLib)
local GameDetailReducer = GameDetailRoduxModule.GameDetails.GameDetailReducer
local FetchingStatus = HttpModule.Reducers.FetchingStatus
local UserReducer = UserLibModule.Reducers.UserReducer
local LocalUserIdReducer = UserLibModule.Reducers.LocalUserIdReducer
local PlayabilityStatusReducer = PlayabilityRoduxModule.PlayabilityStatus.PlayabilityStatusReducer
local SocialBlockingModalModule = require(Parent.SocialBlockingModal)
local InstallReducerModule1 = require(AppChat.installReducer)
local ScreenSizeModule = require(AppChat.installReducer.ScreenSize)
local FriendCount = require(Parent.LegacyFriendsRodux).Reducers.FriendCount
local PlayerContextualMenuModule = require(Parent.PlayerContextualMenu)
local SquadLocation = require(Parent.SquadsCore.Enums).SquadLocation
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation

return (RoduxModule.combineReducers({
	PlayerContextualMenu = PlayerContextualMenuModule.installReducer(),
	EventReceievers = RoduxModule.combineReducers({
		NetworkStatus = require(AppChat.Http.RoduxNetworking).installReducer()
	}),
	ChatAppReducer = InstallReducerModule1(),
	FetchingStatus = FetchingStatus,
	GameDetails = GameDetailReducer,
	LocalUserId = LocalUserIdReducer,
	FriendCount = if FFlagRemoveUnusedFriendCountRoduxSlice then nil else FriendCount,
	PlayabilityStatus = PlayabilityStatusReducer,
	ScreenSize = if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then ScreenSizeModule else nil,
	FormFactor = FormFactorReducer,
	Users = UserReducer,
	[ConstantsModule.RODUX_KEY] = if GetFFlagIsSquadEnabledFunction() then InstallReducerModule(SquadLocation.InExperience) else nil,
	[SocialBlockingModalModule.RoduxKey] = SocialBlockingModalModule.installReducer()
}))