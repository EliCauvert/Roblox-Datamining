local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local ActiveFriendsTextModule = require(Parent1.activeFriendsText)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

return {
	build = function(p1, p2)
		-- upvalues: Parent (copy), HostFlagsModule (copy), ActiveFriendsTextModule (copy)
		local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
		local GetResult = require(Parent.Friends.Generated.StateStores.FriendshipsStateStore).get()
		local HostFlagsModuleResult = HostFlagsModule()
		local FriendsInGame = GetResult.getFriendsInGame(p1.universeId or "", p2)
		local CombinedNames = {}
		
		for i, value in require(Parent.Users.Generated.DataStores.UserProfilesDataStore).get().getNamesByUserIds(FriendsInGame, p2) do
			if value.combinedName ~= nil then
				CombinedNames[i] = value.combinedName
			end
		end
		local SortFriendsResult = ActiveFriendsTextModule.sortFriends(FriendsInGame, CombinedNames)
		local Smallest = math.min(p1.maxAvatars or 3, #SortFriendsResult)
		local FormattedText = (if HostFlagsModuleResult.FFlagSduiActiveFriendsFooterTreatment then ActiveFriendsTextModule.getFormattedText(SortFriendsResult, #FriendsInGame, p1) else nil) or ActiveFriendsTextModule.getDisplayText(SortFriendsResult, GetLocalizationStoreFunction().getText("Feature.GameDetails.Label.FriendsSeparator")(p2), Smallest)
		local Avatars = {}
		
		for i1 = 1, Smallest do
			table.insert(Avatars, {
				userId = tonumber(SortFriendsResult[i1].userId),
				userPresence = if HostFlagsModuleResult.FFlagSduiActiveFriendsFooterTreatment and p1.shouldShowPresenceDot then "InExperience" else nil
			})
		end
		return {
			footer = {
				anchorPoint = p1.anchorPoint,
				automaticSize = p1.automaticSize,
				layoutOrder = p1.layoutOrder,
				position = p1.position,
				size = p1.size,
				textIconGap = if HostFlagsModuleResult.FFlagSduiActiveFriendsFooterTreatment then p1.textIconGap else nil,
				zIndex = p1.zIndex,
				testId = p1.testId
			},
			text = FormattedText,
			avatars = Avatars
		}
	end,
	isSame = function(p3, p4): boolean
		-- upvalues: TypedTutilsModule (copy)
		if p3.text ~= p4.text or not TypedTutilsModule.shallowEqual(p3.footer, p4.footer) or #p3.avatars ~= #p4.avatars then
			return false
		end
		for i, avatar in p3.avatars do
			if not TypedTutilsModule.shallowEqual(avatar, p4.avatars[i]) then
				return false
			end
		end
		return true
	end
}