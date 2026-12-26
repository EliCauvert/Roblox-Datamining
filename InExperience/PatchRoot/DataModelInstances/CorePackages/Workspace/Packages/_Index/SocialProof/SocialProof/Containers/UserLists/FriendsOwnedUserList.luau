-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local ReactModule = require(Parent.React)
local UseEntityConnectionsPaginationModule = require(SocialProof.Hooks.useEntityConnectionsPagination)
local UserListViewAdaptor = require(Parent.UserList).Components.UserListViewAdaptor
local FFlagUserListUseSheet = require(Parent.SharedFlags).FFlagUserListUseSheet
local UserListSheetModule = require(script.Parent.UserListSheet)
local EnumsModule = require(SocialProof.Common.Enums)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseNavigationPropsFunction = require(Parent.RobloxAppNavigation).useNavigationProps
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local NavigateBackFunction = require(Parent.NavigationRodux).Thunks.NavigateBack
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ConstantsModule = require(SocialProof.Common.Constants)
local Config = {
	position = UDim2.fromScale(0.6, 0),
	size = UDim2.fromScale(0.4, 1),
	anchorPoint = Vector2.new(0, 0)
}
local Config1 = {
	position = UDim2.fromScale(0.5, 0),
	size = UDim2.new(0, 640, 1, 0),
	anchorPoint = Vector2.new(0.5, 0)
}

return function(_)
	-- upvalues: UseDispatchFunction (copy), UseNavigationPropsFunction (copy), UseEntityConnectionsPaginationModule (copy), EnumsModule (copy), ReactModule (copy), Config1 (copy), Config (copy), AppPage (copy), ConstantsModule (copy), FFlagUserListUseSheet (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateBackFunction (copy), NavigateDownFunction (copy), UseLocalizationFunction (copy), UserListSheetModule (copy), UserListViewAdaptor (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationPropsResult = UseNavigationPropsFunction(function(_, p1)
		return {
			entityId = p1.entityId,
			entityType = p1.entityType,
			source = p1.source
		}
	end)
	local UseEntityConnectionsPaginationModuleResult = UseEntityConnectionsPaginationModule({
		initialCursor = nil,
		entityId = UseNavigationPropsResult.entityId,
		entityType = UseNavigationPropsResult.entityType,
		connectionType = EnumsModule.ConnectionType.Friend
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseNavigationPropsResult (copy), Config1 (upval), Config (upval)
		return if UseNavigationPropsResult.source == "profile" then Config1 else Config
	end, { UseNavigationPropsResult.source })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseEntityConnectionsPaginationModuleResult (copy)
		if UseEntityConnectionsPaginationModuleResult.hasMore and not UseEntityConnectionsPaginationModuleResult.isLoading then
			UseEntityConnectionsPaginationModuleResult.fetchPage()
		end
	end, {
		UseEntityConnectionsPaginationModuleResult.hasMore,
		UseEntityConnectionsPaginationModuleResult.isLoading,
		UseEntityConnectionsPaginationModuleResult.fetchPage
	})
	local UseResult1 = ReactModule.useCallback(function(Detail)
		-- upvalues: AppPage (upval), ConstantsModule (upval), FFlagUserListUseSheet (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateBackFunction (upval), NavigateDownFunction (upval)
		local Data = {
			name = AppPage.ProfilePlatform,
			detail = Detail,
			extraProps = {
				profileType = ConstantsModule.PROFILE_TYPE,
				source = ConstantsModule.ITEM_DETAILS_PAGE_SOURCE
			}
		}
		
		if FFlagUserListUseSheet then
			if FFlagSignalsNavP3Dispatch then
				NavigationCommands.back(true)
				NavigationCommands.down(NavigationCommands.fromLegacyPage(Data), true)
			else
				UseDispatchResult(NavigateBackFunction(true))
				UseDispatchResult(NavigateDownFunction(Data, true))
			end
		elseif FFlagSignalsNavP3Dispatch then
			NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
		else
			UseDispatchResult(NavigateDownFunction(Data))
		end
	end, { UseDispatchResult })
	local UseLocalizationResult = UseLocalizationFunction({
		singleConnectionOwns = "Feature.Friends.Label.FriendOwns",
		connectionsOwn = {
			"Feature.Friends.Label.FriendsOwn",
			numberOfConnections = UseEntityConnectionsPaginationModuleResult.totalConnections
		}
	})
	local SingleConnectionOwns = if UseEntityConnectionsPaginationModuleResult.totalConnections == 1 then UseLocalizationResult.singleConnectionOwns else UseLocalizationResult.connectionsOwn
	
	if UseEntityConnectionsPaginationModuleResult.totalConnections == 0 then
		return nil
	elseif FFlagUserListUseSheet then
		return ReactModule.createElement(UserListSheetModule, {
			users = UseEntityConnectionsPaginationModuleResult.userIds,
			title = SingleConnectionOwns,
			onLoadMore = UseResult,
			onUserSelected = UseResult1,
			hasMore = UseEntityConnectionsPaginationModuleResult.hasMore
		})
	else
		return ReactModule.createElement(UserListViewAdaptor, {
			users = UseEntityConnectionsPaginationModuleResult.userIds,
			title = SingleConnectionOwns,
			totalCount = UseEntityConnectionsPaginationModuleResult.totalConnections,
			onLoadMore = UseResult,
			onUserSelected = UseResult1,
			hasMore = UseEntityConnectionsPaginationModuleResult.hasMore,
			wideModePeekViewLayout = UseMemoResult
		})
	end
end