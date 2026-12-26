-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local FriendsMenuModule = require(Parent.FriendsMenu)
local UserListModule = require(Parent.UserList)
local DataHydrationModule = require(Parent.DataHydration)
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local GameInviteConstantsModule = require(GameInvite.GameInviteConstants)
local _ = require(GameInvite.gameInviteModalType)
local GameDetailsContextModule = require(GameInvite.Context.GameDetailsContext)
local GameInviteFriendRowModule = require(script.Parent.GameInviteFriendRow)
local _ = require(script.Parent.GameInviteFriendsListView)
local CanShareGameInviteLinkModule = require(script.Parent.canShareGameInviteLink)
local UseGameInviteJoinCardModule = require(script.Parent.useGameInviteJoinCard)
local IsJoinExpectedModule = require(GameInvite.utils.isJoinExpected)
local IsInThisServerModule = require(GameInvite.utils.isInThisServer)
local IsJoinVisibleModule = require(GameInvite.utils.isJoinVisible)
local ShouldShowJoinCtaModule = require(GameInvite.utils.shouldShowJoinCta)
local FFlagGameInviteHidePresenceInOtherExperienceModule = require(GameInvite.Flags.FFlagGameInviteHidePresenceInOtherExperience)
local FFlagGameInviteInExpJoinCtaModule = require(GameInvite.Flags.FFlagGameInviteInExpJoinCta)
local FFlagGameInviteInExpLivePresenceModule = require(GameInvite.Flags.FFlagGameInviteInExpLivePresence)
local FFlagGameInviteInExpRefetchOnPresenceEventModule = require(GameInvite.Flags.FFlagGameInviteInExpRefetchOnPresenceEvent)
local FFlagGameInviteEnableJoinForPioneer = require(Parent.SharedFlags).FFlagGameInviteEnableJoinForPioneer
local FFlagInviteFriendsListAddEmptyState = require(Parent.SharedFlags).FFlagInviteFriendsListAddEmptyState
local NotificationsCommonModule = require(Parent.NotificationsCommon)
local UseRefetchOnlineFriendsOnPresenceEventModule = if FFlagGameInviteInExpRefetchOnPresenceEventModule or FFlagGameInviteEnableJoinForPioneer then require(script.Parent.useRefetchOnlineFriendsOnPresenceEvent) else nil
local FFlagUserListHideNotJoinableJoin = require(Parent.SharedFlags).FFlagUserListHideNotJoinableJoin
local IsPioneerLaunch = if FFlagUserListHideNotJoinableJoin then require(Parent.PioneerUtils).isPioneerLaunch else nil
local User = UserListModule.Enums.EntityType.User

local function ignoreRowSelection() end

local function getEmptyState(IsFriendsListFetchFailed, IsFetchingFriends, HasFriends, Count) --[[ Line: 62 | Recovered 1 call inlined by the compiler ]]
	return if IsFriendsListFetchFailed then "LoadFailed" elseif IsFetchingFriends then nil elseif HasFriends then if Count == 0 then "NoSearchResults" else nil else "NoFriends"
end

local function createJoinCtaConfig(p1, OnActivated)
	-- upvalues: NotificationsCommonModule (copy), GameInviteConstantsModule (copy), FFlagUserListHideNotJoinableJoin (copy), IsPioneerLaunch (copy), FFlagGameInviteHidePresenceInOtherExperienceModule (copy), IsJoinVisibleModule (copy), IsInThisServerModule (copy), IsJoinExpectedModule (copy)
	local IsGameInviteJoinForPioneerEnabled = NotificationsCommonModule.isGameInviteJoinForPioneerEnabled
	
	return {
		supportedActions = { "JoinExperience" },
		primaryCtaMinWidth = GameInviteConstantsModule.Layout.JoinCtaMinWidth,
		primaryCtaMaxWidth = GameInviteConstantsModule.Layout.JoinCtaMaxWidth,
		enableJoinabilityCheck = if FFlagUserListHideNotJoinableJoin and IsPioneerLaunch() then true else nil,
		join = {
			onActivated = OnActivated,
			isVisible = function(p2)
				-- upvalues: FFlagGameInviteHidePresenceInOtherExperienceModule (upval), IsGameInviteJoinForPioneerEnabled (copy), IsJoinVisibleModule (upval), IsInThisServerModule (upval)
				if FFlagGameInviteHidePresenceInOtherExperienceModule and IsGameInviteJoinForPioneerEnabled then
					return IsJoinVisibleModule(p2, game.JobId)
				else
					return not IsInThisServerModule(p2, game.JobId)
				end
			end,
			isJoinExpected = function(p2, p3)
				-- upvalues: FFlagGameInviteHidePresenceInOtherExperienceModule (upval), IsGameInviteJoinForPioneerEnabled (copy), IsJoinVisibleModule (upval), IsJoinExpectedModule (upval), p1 (copy)
				return if FFlagGameInviteHidePresenceInOtherExperienceModule and IsGameInviteJoinForPioneerEnabled then IsJoinVisibleModule(p3, game.JobId) else IsJoinExpectedModule(p3, p1[p2], game.JobId)
			end
		}
	}
end

local function useJoinCtaConfig(FriendsById, UseContextResult, OnActivated)
	-- upvalues: ShouldShowJoinCtaModule (copy), ReactModule (copy), createJoinCtaConfig (copy)
	local ShouldShowJoinCtaModule1 = ShouldShowJoinCtaModule(UseContextResult)
	
	return ReactModule.useMemo(function()
		-- upvalues: ShouldShowJoinCtaModule1 (copy), createJoinCtaConfig (upval), FriendsById (copy), OnActivated (copy)
		return if ShouldShowJoinCtaModule1 then createJoinCtaConfig(FriendsById, OnActivated) else nil
	end, { ShouldShowJoinCtaModule1, FriendsById, OnActivated })
end

return function(p1)
	-- upvalues: NotificationsCommonModule (copy), ReactModule (copy), FriendsMenuModule (copy), GameDetailsContextModule (copy), UseAppPolicyFunction (copy), FFlagGameInviteInExpLivePresenceModule (copy), DataHydrationModule (copy), User (copy), FFlagGameInviteInExpRefetchOnPresenceEventModule (copy), UseRefetchOnlineFriendsOnPresenceEventModule (copy), FFlagGameInviteInExpJoinCtaModule (copy), UseGameInviteJoinCardModule (copy), useJoinCtaConfig (copy), GameInviteFriendRowModule (copy), ignoreRowSelection (copy), CanShareGameInviteLinkModule (copy), FFlagInviteFriendsListAddEmptyState (copy), getEmptyState (copy)
	local IsGameInviteJoinForPioneerEnabled = NotificationsCommonModule.isGameInviteJoinForPioneerEnabled
	local UseContextResult = ReactModule.useContext(FriendsMenuModule.FriendsListContext)
	local Friends = UseContextResult.friends
	local UseContextResult1 = ReactModule.useContext(GameDetailsContextModule)
	local UseAppPolicyResult = UseAppPolicyFunction(function(p2)
		return p2.getExperienceInviteShareLinkEnabled()
	end)
	
	if FFlagGameInviteInExpLivePresenceModule or IsGameInviteJoinForPioneerEnabled then
		ReactModule.useEffect(function()
			-- upvalues: DataHydrationModule (upval)
			DataHydrationModule.Friends.FriendsStore.get().RefetchOnlineFriends()
		end, {})
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Friends (copy), User (upval)
		local Entities = {}
		local FriendsById = {}
		
		for _, Friend in Friends do
			if not Friend.isLoadingPlaceholder and FriendsById[Friend.id] == nil then
				table.insert(Entities, { id = Friend.id, type = User })
				FriendsById[Friend.id] = Friend
			end
		end
		return { entities = Entities, friendsById = FriendsById }
	end, { Friends })
	local FriendsById = UseMemoResult.friendsById
	
	if FFlagGameInviteInExpRefetchOnPresenceEventModule or IsGameInviteJoinForPioneerEnabled then
		UseRefetchOnlineFriendsOnPresenceEventModule(FriendsById)
	end
	local UseGameInviteJoinCardModuleResult = if FFlagGameInviteInExpJoinCtaModule or IsGameInviteJoinForPioneerEnabled then UseGameInviteJoinCardModule(tostring(game.GameId), game.JobId) else nil
	local UseJoinCtaConfigResult = if FFlagGameInviteInExpJoinCtaModule or IsGameInviteJoinForPioneerEnabled then useJoinCtaConfig(FriendsById, UseContextResult1, UseGameInviteJoinCardModuleResult.open) else nil
	local UseResult = ReactModule.useCallback(function(CreateRow, p2, RowNumber)
		-- upvalues: FriendsById (copy), ReactModule (upval), GameInviteFriendRowModule (upval)
		local FriendsByIdEntry = FriendsById[p2.id]
		
		if FriendsByIdEntry == nil then
			return nil
		else
			return ReactModule.createElement(GameInviteFriendRowModule, {
				createRow = CreateRow,
				friend = FriendsByIdEntry,
				rowNumber = RowNumber
			})
		end
	end, { FriendsById })
	local FetchMoreFriendsFunction = UseContextResult.fetchMoreFriends
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: FetchMoreFriendsFunction (copy)
		FetchMoreFriendsFunction()
	end, { FetchMoreFriendsFunction })
	local Data = {
		layoutOrder = p1.layoutOrder,
		size = p1.size,
		entities = UseMemoResult.entities,
		renderRow = UseResult,
		onRowSelected = ignoreRowSelection,
		onEndReached = if FetchMoreFriendsFunction and UseContextResult.searchFriendsString == "" then UseResult1 else nil,
		showShareGameInviteLink = CanShareGameInviteLinkModule(game.GameId, UseContextResult1, UseAppPolicyResult),
		ctaConfig = if FFlagGameInviteInExpJoinCtaModule or IsGameInviteJoinForPioneerEnabled then UseJoinCtaConfigResult else nil,
		joinCard = if FFlagGameInviteInExpJoinCtaModule or IsGameInviteJoinForPioneerEnabled then if UseJoinCtaConfigResult == nil then nil else UseGameInviteJoinCardModuleResult else nil
	}
	local EmptyState = nil
	
	if FFlagInviteFriendsListAddEmptyState then
		local IsFetchingFriends = UseContextResult.isFetchingFriends
		local HasFriends = UseContextResult.hasFriends
		local CountFriends = #Friends
		EmptyState = getEmptyState(UseContextResult.isFriendsListFetchFailed, IsFetchingFriends, HasFriends, CountFriends)
	else
		EmptyState = nil
	end
	Data.emptyState = EmptyState
	
	return Data
end