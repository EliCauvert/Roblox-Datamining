-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local ReactModule = require(Parent.React)
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local Colors = require(Parent.Style).Colors
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Array = require(Parent.LuauPolyfill).Array
local UIBloxModule = require(Parent.UIBlox)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local UseTextSizeOffsetFunction = UIBloxModule.Core.Style.useTextSizeOffset
local CoPlayFooter = UIBloxModule.App.Tile.ExperienceTileMetadata.CoPlayFooter
local UserProfilesModule = require(Parent.UserProfiles)
local UseUserProfilesFetchFunction = UserProfilesModule.Hooks.useUserProfilesFetch
local DataHydrationModule = require(Parent.DataHydration)
local GetAndFetchUserNamesByUserIdsFunction = DataHydrationModule.UserProfile.getAndFetchUserNamesByUserIds
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local SortFriendsByPresenceAndRecencyFactoryModule = require(GameTile.sortFriendsByPresenceAndRecencyFactory)
local FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix = require(Parent.SharedFlags).FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix
local FFlagHomeFriendNamesUseUserProfileHydration = require(Parent.SharedFlags).FFlagHomeFriendNamesUseUserProfileHydration

local function useFetchSortedDisplayNames(List)
	-- upvalues: FFlagHomeFriendNamesUseUserProfileHydration (copy), ReactModule (copy), GetAndFetchUserNamesByUserIdsFunction (copy), UseSignalStateFunction (copy), DataHydrationModule (copy), SortFriendsByPresenceAndRecencyFactoryModule (copy), UseUserProfilesFetchFunction (copy), UserProfilesModule (copy)
	local List1 = {}
	
	if FFlagHomeFriendNamesUseUserProfileHydration then
		local Joined = table.concat(List, ",")
		local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
			-- upvalues: GetAndFetchUserNamesByUserIdsFunction (upval), Joined (copy)
			return GetAndFetchUserNamesByUserIdsFunction(string.split(Joined, ","))
		end, { Joined })))
		
		if UseSignalStateResult.status ~= DataHydrationModule.DataStatus.NotReady then
			for _, UserId in List do
				local NamesByUserIdEntry = UseSignalStateResult.namesByUserId[UserId]
				
				if NamesByUserIdEntry then
					table.insert(List1, {
						userId = UserId,
						displayName = NamesByUserIdEntry.combinedName
					})
				end
			end
		end
		table.sort(List1, SortFriendsByPresenceAndRecencyFactoryModule("displayName"))
		
		return List1
	else
		local UseUserProfilesFetchResult = UseUserProfilesFetchFunction({
			userIds = List,
			query = UserProfilesModule.Queries.userProfilesCombinedNameByUserIds,
			skip = not List or #List == 0
		})
		
		if UseUserProfilesFetchResult and UseUserProfilesFetchResult.data and List then
			for _, UserId in List do
				table.insert(List1, {
					userId = UserId,
					displayName = UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, UserId)
				})
			end
		end
		table.sort(List1, SortFriendsByPresenceAndRecencyFactoryModule("displayName"))
		
		return List1
	end
end

return {
	GridTileFriendFooter = function(p1)
		-- upvalues: UseStyleFunction (copy), UseDesignTokensFunction (copy), UseTextSizeOffsetFunction (copy), UseLocalizationFunction (copy), FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix (copy), useFetchSortedDisplayNames (copy), ReactModule (copy), CoPlayFooter (copy), Array (copy), Colors (copy)
		local Body = if p1.useLargerFont then UseStyleFunction().Font.Body else UseStyleFunction().Font.CaptionHeader
		local Size = UseDesignTokensFunction().Size
		local UseTextSizeOffsetResult = UseTextSizeOffsetFunction()
		local UseLocalizationResult = UseLocalizationFunction({
			friendsSeparator = "Feature.GameDetails.Label.FriendsSeparator"
		})
		local Size100 = Size.Size_100
		
		if not p1.showOnlineBorder then
			Size100 -= 3
		end
		if FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then
			local UseFetchSortedDisplayNamesResult = useFetchSortedDisplayNames(p1.friendUserIds or {})
			local CreateElementFunction2 = ReactModule.createElement
			local Str = "TextButton"
			local Map = {
				Size = UDim2.new(1, 0, 0, Size.Size_500 + UseTextSizeOffsetResult),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				[ReactModule.Event.Activated] = p1.onFriendFooterActivated,
				Selectable = false
			}
			local T = {}
			local CreateElementFunction1 = ReactModule.createElement
			local Config = { faceGroupCount = 2 }
			local Users = {}
			
			for i = 1, #UseFetchSortedDisplayNamesResult do
				Users[i] = UseFetchSortedDisplayNamesResult[i].userId
			end
			Config.users = Users
			Config.labelText = Array.join(Array.map(UseFetchSortedDisplayNamesResult, function(p2)
				return p2.displayName
			end), UseLocalizationResult.friendsSeparator)
			Config.showEmphasisBorder = p1.showOnlineBorder
			Config.styleProps = {
				badgeBorderWidth = 3,
				faceWidth = Size.Size_500,
				faceHeight = Size.Size_500,
				faceGroupGap = -Size.Size_150,
				containerGap = Size100,
				badgeHeight = Size.Size_500,
				fontStyle = Body,
				badgeSpacingLeading = Size.Size_100,
				badgeSpacingTrailing = Size.Size_100,
				badgeBackgroundColor = { Transparency = 0, Color = Colors.Smoke },
				badgeContentColor = { Transparency = 0, Color = Colors.White }
			}
			T.OnlineFriends = CreateElementFunction1(CoPlayFooter, Config)
			
			return (CreateElementFunction2(Str, Map, T))
		else
			local CreateElementFunction3 = ReactModule.createElement
			local Str1 = "Frame"
			local Properties = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, Size.Size_500 + UseTextSizeOffsetResult)
			}
			local T1 = {}
			local CreateElementFunction = ReactModule.createElement
			local Config1 = { faceGroupCount = 2 }
			local Friends = p1.friends or {}
			local Users1 = {}
			
			for i1 = 1, #Friends do
				Users1[i1] = Friends[i1].userId
			end
			Config1.users = Users1
			Config1.labelText = Array.join(Array.map(p1.friends or {}, function(p2)
				return p2.displayName
			end), UseLocalizationResult.friendsSeparator)
			Config1.showEmphasisBorder = p1.showOnlineBorder
			Config1.styleProps = {
				badgeBorderWidth = 3,
				faceWidth = Size.Size_500,
				faceHeight = Size.Size_500,
				faceGroupGap = -Size.Size_150,
				containerGap = Size100,
				badgeHeight = Size.Size_500,
				fontStyle = Body,
				badgeSpacingLeading = Size.Size_100,
				badgeSpacingTrailing = Size.Size_100,
				badgeBackgroundColor = { Transparency = 0, Color = Colors.Smoke },
				badgeContentColor = { Transparency = 0, Color = Colors.White }
			}
			T1.OnlineFriends = CreateElementFunction(CoPlayFooter, Config1)
			
			return CreateElementFunction3(Str1, Properties, T1)
		end
	end,
	getUserIdsForFacePile = function(p2)
		local UserIds = {}
		
		for i = 1, #p2 do
			UserIds[i] = p2[i].userId
		end
		return UserIds
	end,
	getDisplayName = function(p3, p4)
		-- upvalues: Array (copy)
		return Array.join(Array.map(p3, function(p5)
			return p5.displayName
		end), p4)
	end
}