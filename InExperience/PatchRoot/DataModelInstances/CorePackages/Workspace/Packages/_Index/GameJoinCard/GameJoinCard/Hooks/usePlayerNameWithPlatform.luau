local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserProfilesModule = require(Parent.UserProfiles)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSocialCarouselUseProfileStore = SharedFlagsModule.FFlagSocialCarouselUseProfileStore
local FFlagUserProfilePlatformProfile = SharedFlagsModule.FFlagUserProfilePlatformProfile

return function(p1)
	-- upvalues: FFlagSocialCarouselUseProfileStore (copy), ReactModule (copy), UserProfilesModule (copy), FFlagUserProfilePlatformProfile (copy), SignalsModule (copy), SignalsReactModule (copy)
	local UseSignalStateResult = nil
	local UseSignalStateResult1 = nil
	local UseSignalStateResult2 = nil
	if FFlagSocialCarouselUseProfileStore then
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: UserProfilesModule (upval), p1 (copy), FFlagUserProfilePlatformProfile (upval)
			return UserProfilesModule.Stores.UserProfileStore.get().fetchNamesByUserIds({ p1 }, nil, FFlagUserProfilePlatformProfile)
		end, { p1 })
		UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), UseMemoResult (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: UseMemoResult (upval)
				local UseMemoResultResult = UseMemoResult(p2)
				local Entry = UseMemoResultResult and (UseMemoResultResult.data and UseMemoResultResult.data[1])
				
				return if Entry and Entry.names then Entry.names.getCombinedName(p2) else nil
			end)
		end, { UseMemoResult })))
		UseSignalStateResult1 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), UseMemoResult (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: UseMemoResult (upval)
				local UseMemoResultResult = UseMemoResult(p2)
				local Entry = UseMemoResultResult and (UseMemoResultResult.data and UseMemoResultResult.data[1])
				
				return if Entry and Entry.names then Entry.names.getPlatformName(p2) else nil
			end)
		end, { UseMemoResult })))
		UseSignalStateResult2 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), UseMemoResult (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: UseMemoResult (upval)
				local UseMemoResultResult = UseMemoResult(p2)
				local Entry = UseMemoResultResult and (UseMemoResultResult.data and UseMemoResultResult.data[1])
				
				return if Entry then Entry.getPlatformProfileId(p2) else nil
			end)
		end, { UseMemoResult })))
	else
		local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
			userIds = { p1 },
			query = UserProfilesModule.Queries.userProfilesDisplayUserPlatformNamesByUserIds
		})
		UseSignalStateResult = ReactModule.useMemo(function()
			-- upvalues: UseUserProfilesFetchResult (copy), UserProfilesModule (upval), p1 (copy)
			return if UseUserProfilesFetchResult.data then UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, p1) else nil
		end, { UseUserProfilesFetchResult.data, p1 })
		UseSignalStateResult1 = ReactModule.useMemo(function()
			-- upvalues: UseUserProfilesFetchResult (copy), UserProfilesModule (upval), p1 (copy)
			return if UseUserProfilesFetchResult.data then UserProfilesModule.Selectors.getPlatformNameFromId(UseUserProfilesFetchResult.data, p1) else nil
		end, { UseUserProfilesFetchResult.data, p1 })
		UseSignalStateResult2 = ReactModule.useMemo(function()
			-- upvalues: UseUserProfilesFetchResult (copy), UserProfilesModule (upval), p1 (copy)
			return if UseUserProfilesFetchResult.data then UserProfilesModule.Selectors.getPlatformProfileIdFromId(UseUserProfilesFetchResult.data, p1) else nil
		end, { UseUserProfilesFetchResult.data, p1 })
	end
	if UseSignalStateResult2 == "" then
		UseSignalStateResult2 = nil
	end
	return {
		combinedName = UseSignalStateResult,
		platformName = UseSignalStateResult1,
		platformProfileId = UseSignalStateResult2
	}
end