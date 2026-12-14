local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Loading = FoundationModule.Loading
local UserListModule = require(Parent.UserList)
local UserListLayoutAdaptor = UserListModule.UserListLayoutAdaptor
local LayoutMode = UserListModule.Enums.LayoutMode
local EntityType = UserListModule.Enums.EntityType
local UseSocialTabsContextModule = require(SocialTabsPage.Contexts.useSocialTabsContext)
local UseMutualsListModule = require(SocialTabsPage.Hooks.useMutualsList)
local UseSortedEntitiesByPresenceModule = require(SocialTabsPage.Hooks.useSortedEntitiesByPresence)
local SocialTabsCtaConfigModule = require(SocialTabsPage.Common.SocialTabsCtaConfig)

return function()
	-- upvalues: UseSocialTabsContextModule (copy), UseMutualsListModule (copy), ReactModule (copy), DashModule (copy), EntityType (copy), UseSortedEntitiesByPresenceModule (copy), View (copy), Loading (copy), UserListLayoutAdaptor (copy), LayoutMode (copy), SocialTabsCtaConfigModule (copy)
	local UseMutualsListModuleResult = UseMutualsListModule(UseSocialTabsContextModule().profileId)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: DashModule (upval), UseMutualsListModuleResult (copy), EntityType (upval)
		return DashModule.map(UseMutualsListModuleResult.mutualFriends, function(p1)
			-- upvalues: EntityType (upval)
			return { id = p1.id, type = EntityType.User }
		end)
	end, { UseMutualsListModuleResult.mutualFriends })
	local UseSortedEntitiesByPresenceModuleResult = UseSortedEntitiesByPresenceModule(UseMemoResult)
	
	return if UseMutualsListModuleResult.isLoading and #UseMemoResult == 0 then ReactModule.createElement(View, { tag = "col align-x-center align-y-center size-full" }, { LoadingIndicator = ReactModule.createElement(Loading) }) else ReactModule.createElement(View, { tag = "col size-full padding-x-xlarge" }, {
		MutualsList = ReactModule.createElement(UserListLayoutAdaptor, {
			isScrollEnabled = true,
			entities = UseSortedEntitiesByPresenceModuleResult,
			layoutMode = LayoutMode.Vertical,
			hasMore = UseMutualsListModuleResult.hasMore,
			onLoadMore = if UseMutualsListModuleResult.hasMore then UseMutualsListModuleResult.loadMore else nil,
			ctaConfig = SocialTabsCtaConfigModule.Mutuals,
			rowSelectionConfig = SocialTabsCtaConfigModule.RowSelection
		})
	})
end