-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local Players = game:GetService("Players")
local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local Utils = Parent1.utils
local FriendsMenuDependenciesModule = require(Parent1.FriendsMenuDependencies)
local ReactModule = require(Parent2.React)
local UserLibModule = require(Parent2.UserLib)
local RoactUtilsModule = require(Parent2.RoactUtils)
local UserProfilesModule = require(Parent2.UserProfiles)
local FriendsCommonModule = require(Parent2.FriendsCommon)
local CryoModule = require(Parent2.Cryo)
local Constants = UserLibModule.Utils.Constants
local ThumbnailRequest = UserLibModule.Utils.ThumbnailRequest
local PreloadUsersThumbnailFunction = UserLibModule.Thunks.PreloadUsersThumbnail
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local SortFriendsByCorrectedPresenceAndRank = FriendsMenuDependenciesModule.sortFriendsByCorrectedPresenceAndRank
local NetworkImpl = FriendsMenuDependenciesModule.networkImpl
local PresenceType = require(Parent2.GraphQLServer).types.PresenceType
local GetFriendsSearchModule = require(Parent1.Requests.GetFriendsSearch)
local ConstantsModule = require(Parent1.Constants)
local SortInvitesByScoreIXPModule = require(Parent1.Experiments.SortInvitesByScoreIXP)
local FriendsListContextModule = require(Parent.FriendsListContext)
local UseFriendsListOrderedByPresenceFunction = FriendsCommonModule.Hooks.useFriendsListOrderedByPresence
local GenerateDummyFriendsModule = require(Utils.generateDummyFriends)
local FFlagFilterOutDeletedAccountsGameInvitesModule = require(Parent1.Flags.FFlagFilterOutDeletedAccountsGameInvites)
local FFlagGameInviteHidePresenceOnLegacyList = require(Parent2.SharedFlags).FFlagGameInviteHidePresenceOnLegacyList
local UserModel = UserLibModule.Models.UserModel
local InviteAvatarInfo = {
	InviteAvatarThumbnailType = Constants.RbxAvatarThumbnailTypesFromEnum.HeadShot,
	InviteAvatarThumbnailSize = Constants.RbxThumbnailSizes.Size150x150,
	InviteAvatarRbxthumbType = Constants.RbxthumbTypes.AvatarHeadShot
}
InviteAvatarInfo.ThumbnailRequest = {
	InviteToGame = {
		ThumbnailRequest.fromData(InviteAvatarInfo.InviteAvatarThumbnailType, InviteAvatarInfo.InviteAvatarThumbnailSize)
	}
}

return function(p1)
	-- upvalues: SortInvitesByScoreIXPModule (copy), NetworkImpl (copy), Players (copy), UseDispatchFunction (copy), ReactModule (copy), GenerateDummyFriendsModule (copy), UseFriendsListOrderedByPresenceFunction (copy), UserProfilesModule (copy), PreloadUsersThumbnailFunction (copy), InviteAvatarInfo (copy), UserModel (copy), PresenceType (copy), FFlagGameInviteHidePresenceOnLegacyList (copy), FFlagFilterOutDeletedAccountsGameInvitesModule (copy), ConstantsModule (copy), SortFriendsByCorrectedPresenceAndRank (copy), CryoModule (copy), GetFriendsSearchModule (copy), FriendsListContextModule (copy)
	local UseSortInvitesByScoreExperimentResult = if SortInvitesByScoreIXPModule.FFlagEnableSortInvitesByScoreExperiment then SortInvitesByScoreIXPModule.useSortInvitesByScoreExperiment() else nil
	local NetworkImplOverride = nil
	NetworkImplOverride = if p1.networkImplOverride then p1.networkImplOverride else NetworkImpl
	local Text: string = if Players.LocalPlayer then tostring(Players.LocalPlayer.UserId) else "0"
	local UseDispatchResult = UseDispatchFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState("")
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(true)
	local UseMemoResult = {}
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState((GenerateDummyFriendsModule(10)))
	local UseFriendsListOrderedByPresenceResult = UseFriendsListOrderedByPresenceFunction({
		pageSize = 50,
		shouldListenToPresenceUpdates = false,
		userId = Text
	})
	local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = {},
		query = UserProfilesModule.Queries.userProfilesCombinedNameAndUsernameByUserIds
	})
	
	local function v40(Ids, p2)
		-- upvalues: UseDispatchResult (copy), PreloadUsersThumbnailFunction (upval), InviteAvatarInfo (upval), UseUserProfilesFetchResult (copy), p1 (copy), UserModel (upval), UseFriendsListOrderedByPresenceResult (copy), PresenceType (upval), FFlagGameInviteHidePresenceOnLegacyList (upval), FFlagFilterOutDeletedAccountsGameInvitesModule (upval), ConstantsModule (upval), UseSortInvitesByScoreExperimentResult (copy), SortInvitesByScoreIXPModule (upval), SortFriendsByCorrectedPresenceAndRank (upval), UseStateResult2_2 (copy), UseStateResult2_1 (copy), UseMemoResult (ref), CryoModule (upval)
		UseDispatchResult(PreloadUsersThumbnailFunction(Ids, InviteAvatarInfo.ThumbnailRequest.InviteToGame, nil))
		UseUserProfilesFetchResult:fetchMore({ variables = { userIds = Ids } }):andThen(function(Result)
			-- upvalues: Ids (copy), p1 (upval), UserModel (upval), UseFriendsListOrderedByPresenceResult (upval), PresenceType (upval), FFlagGameInviteHidePresenceOnLegacyList (upval), FFlagFilterOutDeletedAccountsGameInvitesModule (upval), ConstantsModule (upval), UseSortInvitesByScoreExperimentResult (upval), SortInvitesByScoreIXPModule (upval), p2 (copy), SortFriendsByCorrectedPresenceAndRank (upval), UseStateResult2_2 (upval), UseStateResult2_1 (upval)
			local List = {}
			local LastLocation = nil
			local Offline = nil
			local UniverseId = nil
			
			for _, Id in Ids do
				if not p1.excludedFriendsSet or not p1.excludedFriendsSet[Id] then
					Offline = UserModel.PresenceType.OFFLINE
					LastLocation = nil
					UniverseId = nil
					
					for _, OnlineFriend in UseFriendsListOrderedByPresenceResult.onlineFriends do
						if Id == OnlineFriend.id then
							if not OnlineFriend.presence then break end
							local UserPresenceType = OnlineFriend.presence.userPresenceType
							
							if UserPresenceType == PresenceType.InGame then
								Offline = UserModel.PresenceType.IN_GAME
							elseif UserPresenceType == PresenceType.Online then
								Offline = UserModel.PresenceType.ONLINE
							elseif UserPresenceType == PresenceType.InStudio then
								Offline = UserModel.PresenceType.IN_STUDIO
							end
							LastLocation = OnlineFriend.presence.lastLocation
							
							if not FFlagGameInviteHidePresenceOnLegacyList then break end
							local UniverseId1 = OnlineFriend.presence.universeId
							UniverseId = if UniverseId1 == nil then nil else tostring(UniverseId1)
							break
						end
					end
					for _, UserProfile in Result.data.userProfiles do
						if (not FFlagFilterOutDeletedAccountsGameInvitesModule or UserProfile.names.username ~= ConstantsModule.NameAccountDeleted) and UserProfile.id == Id then
							table.insert(List, {
								id = Id,
								presence = Offline,
								lastLocation = LastLocation,
								universeId = UniverseId,
								displayName = UserProfile.names.combinedName,
								name = UserProfile.names.username,
								friendRank = if UseSortInvitesByScoreExperimentResult or SortInvitesByScoreIXPModule.FFlagSortInvitesByScoreEnabledForAll then p2 and p2[Id] else nil
							})
							break
						end
					end
				end
			end
			table.sort(List, SortFriendsByCorrectedPresenceAndRank)
			UseStateResult2_2(List)
			UseStateResult2_1(false)
		end):catch(function(Err)
			-- upvalues: UseStateResult2_1 (upval)
			print("error", Err)
			UseStateResult2_1(false)
		end)
		
		return if UseMemoResult then CryoModule.List.join(UseMemoResult, Ids) else Ids
	end
	
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), GetFriendsSearchModule (upval), NetworkImplOverride (ref), Text (copy), UseSortInvitesByScoreExperimentResult (copy), SortInvitesByScoreIXPModule (upval), CryoModule (upval), v40 (copy), UseFriendsListOrderedByPresenceResult (copy), UseMemoResult (ref), UseStateResult2_2 (copy), UseStateResult2_1 (copy)
		if UseStateResult == "" then
			if UseFriendsListOrderedByPresenceResult.onlineFriends and UseFriendsListOrderedByPresenceResult.offlineFriends then
				local Ids = {}
				local T = if UseSortInvitesByScoreExperimentResult or SortInvitesByScoreIXPModule.FFlagSortInvitesByScoreEnabledForAll then {} else nil
				
				for i, Value in CryoModule.List.join(UseFriendsListOrderedByPresenceResult.offlineFriends, UseFriendsListOrderedByPresenceResult.onlineFriends) do
					if CryoModule.List.find(UseMemoResult, Value.id) == nil then
						table.insert(Ids, Value.id)
						
						if UseSortInvitesByScoreExperimentResult or SortInvitesByScoreIXPModule.FFlagSortInvitesByScoreEnabledForAll then
							T[Value.id] = i
						end
					end
				end
				if #Ids ~= 0 then
					return (v40(Ids, T))
				elseif UseFriendsListOrderedByPresenceResult.isLoading then
					return {}
				else
					UseStateResult2_2({})
					UseStateResult2_1(false)
					
					return {}
				end
			end
		else
			GetFriendsSearchModule(NetworkImplOverride, Text, UseStateResult, 20):andThen(function(Result)
				-- upvalues: UseSortInvitesByScoreExperimentResult (upval), SortInvitesByScoreIXPModule (upval), CryoModule (upval), v40 (upval)
				local T = if UseSortInvitesByScoreExperimentResult or SortInvitesByScoreIXPModule.FFlagSortInvitesByScoreEnabledForAll then {} else nil
				
				return (v40(CryoModule.List.map(Result.responseBody.PageItems, function(p3, p4): string
					-- upvalues: UseSortInvitesByScoreExperimentResult (upval), SortInvitesByScoreIXPModule (upval), T (copy)
					if UseSortInvitesByScoreExperimentResult or SortInvitesByScoreIXPModule.FFlagSortInvitesByScoreEnabledForAll then
						T[p3.id] = p4
					end
					return (tostring(p3.id))
				end), T))
			end):catch(function(Err)
				print("error", Err)
			end)
		end
		return {}
	end, {
		UseFriendsListOrderedByPresenceResult.onlineFriends,
		UseFriendsListOrderedByPresenceResult.offlineFriends,
		UseStateResult,
		UseFriendsListOrderedByPresenceResult.isLoading
	})
	
	return ReactModule.createElement(FriendsListContextModule.Provider, {
		value = {
			isFriendsListFetchFailed = false,
			friends = UseStateResult3,
			hasFriends = not CryoModule.isEmpty(UseFriendsListOrderedByPresenceResult.onlineFriends) or not CryoModule.isEmpty(UseFriendsListOrderedByPresenceResult.offlineFriends),
			isFetchingFriends = UseUserProfilesFetchResult.loading or (p1.isLoadingCustomParams or (UseStateResult1 or UseFriendsListOrderedByPresenceResult.isLoading)),
			friendsNames = {
				loading = UseUserProfilesFetchResult and UseUserProfilesFetchResult.loading
			},
			fetchMoreFriends = UseFriendsListOrderedByPresenceResult.fetchMoreFriends,
			searchFriends = UseStateResult2,
			searchFriendsString = UseStateResult
		}
	}, p1.children)
end