-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local UIBloxModule = require(Parent.UIBlox)
local Images = UIBloxModule.App.ImageSet.Images
local PlayerContext = UIBloxModule.App.Indicator.PlayerContext
local UserProfilesModule = require(Parent.UserProfiles)

local function truncateSomeNames(Text: string, p1): string
	if p1.shouldTruncateLongNames and #Text >= 13 then
		return string.format("%s%s", string.sub(Text, 1, 12), "…")
	else
		return Text
	end
end

local function getNamesListText(p1, p2): string
	-- upvalues: CryoModule (copy), truncateSomeNames (copy)
	local List = {}
	
	for i = 1, math.min(#p1, 3) do
		table.insert(List, p1[i])
	end
	return table.concat(CryoModule.List.map(List, function(p3)
		-- upvalues: truncateSomeNames (upval), p2 (copy)
		return truncateSomeNames(p3, p2)
	end), ", ")
end

local function getOthersText(p3: number, Smallest: number, p4) --[[ Line: 51 | Recovered 2 calls inlined by the compiler ]]
	local OneMutualFriendText = p4.oneMutualFriendText
	local PluralMutualFriendsText = p4.pluralMutualFriendsText
	local OneOtherMutualFriendText = p4.oneOtherMutualFriendText
	local PluralOtherMutualFriendsText = p4.pluralOtherMutualFriendsText
	
	if p3 == 1 then
		return OneMutualFriendText
	elseif p3 <= 3 then
		return PluralMutualFriendsText
	else
		local A = p3 - Smallest
		
		return `+ {A} {if A == 1 then OneOtherMutualFriendText else PluralOtherMutualFriendsText}`
	end
end

local function getText(MutualFriendsCount: number, CombinedNameFromIds, p5, p6): string --[[ Line: 74 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: getNamesListText (copy), getOthersText (copy)
	local NamesListText = getNamesListText(CombinedNameFromIds, p5)
	local Smallest = math.min(#CombinedNameFromIds, 3)
	local OthersText: string = getOthersText(MutualFriendsCount, Smallest, p6)
	return `{NamesListText} {OthersText}`
end

return function(p5)
	-- upvalues: UseLocalizationFunction (copy), TextKeysModule (copy), CryoModule (copy), UserProfilesModule (copy), getNamesListText (copy), ReactModule (copy), PlayerContext (copy), Images (copy), getOthersText (copy), getText (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		oneMutualFriendText = TextKeysModule.OneMutualFriend,
		pluralMutualFriendsText = TextKeysModule.PluralMutualFriends,
		oneOtherMutualFriendText = TextKeysModule.OneOtherMutualFriend,
		pluralOtherMutualFriendsText = TextKeysModule.PluralOtherMutualFriends
	})
	local MutualFriendsCount: number = p5.mutualFriendsCount
	local MapResult = CryoModule.List.map(p5.mutualFriends, function(p6): string
		return (tostring(p6))
	end)
	local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = MapResult,
		query = UserProfilesModule.Queries.userProfilesCombinedNameByUserIds
	})
	local CombinedNameFromIds = {}
	local Text = ""
	local CountMutualFriends = #p5.mutualFriends
	
	if UseUserProfilesFetchResult.data then
		for i, Value in ipairs(MapResult) do
			local CombinedNameFromId = UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, Value)
			Text ..= CombinedNameFromId
			
			if i ~= CountMutualFriends then
				Text ..= ", "
			end
			CombinedNameFromIds[i] = CombinedNameFromId
		end
	end
	return ReactModule.createElement(PlayerContext, {
		textHeight = 30,
		icon = Images["icons/status/player/friend"],
		text = getText(MutualFriendsCount, CombinedNameFromIds, { shouldTruncateLongNames = MutualFriendsCount > 1 }, UseLocalizationResult)
	})
end