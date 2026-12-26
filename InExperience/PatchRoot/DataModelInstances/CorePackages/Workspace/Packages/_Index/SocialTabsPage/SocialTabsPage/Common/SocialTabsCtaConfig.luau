-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local FriendsNetworkingModule = require(Parent.FriendsNetworking)
local SocialCommonModule = require(Parent.SocialCommon)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UserListModule = require(Parent.UserList)
local AppPage = RobloxAppEnumsModule.AppPage
local CtaSurfaces = UserListModule.Enums.CtaSurfaces
local ClientCtaActions = UserListModule.Enums.ClientCtaActions
local FriendshipOriginSourceType = FriendsNetworkingModule.Enums.FriendshipOriginSourceType
local ChatEntryPointNames = SocialCommonModule.Enums.ChatEntryPointNames
local FFlagSocialTabsSelfRowViewCtaModule = require(SocialTabsPage.Flags.FFlagSocialTabsSelfRowViewCta)
local FFlagSocialTabsViewOnlyRowCtaModule = require(SocialTabsPage.Flags.FFlagSocialTabsViewOnlyRowCta)
local Data = {
	primaryCtaMinWidth = 64,
	primaryCtaMaxWidth = 90,
	friendshipOriginSourceType = FriendshipOriginSourceType.SocialTabsPage.rawValue(),
	chatEntryPoint = ChatEntryPointNames.SocialTabsPage,
	clientActions = if FFlagSocialTabsViewOnlyRowCtaModule then { ClientCtaActions.ViewProfile } else nil,
	showSelfProfileCta = if FFlagSocialTabsSelfRowViewCtaModule then true else nil
}

local function forTab(Subpage) --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Data (copy), CtaSurfaces (copy)
	local Copy = table.clone(Data)
	Copy.analytics = { surface = CtaSurfaces.SocialTabsPage, subpage = Subpage }
	
	return Copy
end

return {
	Friends = forTab(AppPage.SocialTabsFriends),
	Mutuals = forTab(AppPage.SocialTabsMutuals),
	RowSelection = {
		friendshipOriginSourceType = Data.friendshipOriginSourceType
	}
}