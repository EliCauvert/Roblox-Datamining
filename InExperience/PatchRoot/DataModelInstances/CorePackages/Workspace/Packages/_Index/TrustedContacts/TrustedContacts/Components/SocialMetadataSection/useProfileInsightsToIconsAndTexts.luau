-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local FriendRequestOriginSource = require(Parent.ProfileInsights).Enums.FriendRequestOriginSource
local LocalizationService = game:GetService("LocalizationService")
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Icon = require(Parent.BuilderIcons).Icon
local FFlagTFNonFriendsPermittedModule = require(TrustedContacts.Flags.FFlagTFNonFriendsPermitted)
local FFlagTFClassmatesProfileInsight = require(Parent.SharedFlags).FFlagTFClassmatesProfileInsight
local Data = {
	mutualFriends = Icon.TwoPeople,
	friendshipAgeUnixSeconds = Icon.Calendar,
	qrCode = Icon.SquaresGridQr,
	search = Icon.MagnifyingGlass,
	contacts = Icon.SmartphonePortrait,
	accountCreationDateUnixSeconds = Icon.CircleI,
	localizedCountryName = Icon.GlobeDetailed,
	isClassmate = if FFlagTFClassmatesProfileInsight then Icon.PersonGraduate else nil,
	notAFriend = if FFlagTFNonFriendsPermittedModule then Icon.TriangleExclamation else nil,
	noMutualFriends = if FFlagTFNonFriendsPermittedModule then Icon.TriangleExclamation else nil
}

local function v9(p1, PhoneContactImporter) --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FriendRequestOriginSource (copy), Data (copy)
	return if p1 == "friendRequestOriginSource" then Data[if PhoneContactImporter == FriendRequestOriginSource.QrCode then "qrCode" elseif PhoneContactImporter == FriendRequestOriginSource.PhoneContactImporter then "contacts" elseif PhoneContactImporter == FriendRequestOriginSource.PlayerSearch then "search" else nil] else Data[p1]
end

local function v10(p2, PhoneContactImporter, p3)
	-- upvalues: FriendRequestOriginSource (copy), FFlagTFClassmatesProfileInsight (copy)
	local FromContacts = nil
	
	if p2 == "friendshipAgeUnixSeconds" then
		return p3.connectedDuration
	end
	if p2 ~= "friendRequestOriginSource" then
		if p2 ~= "mutualFriends" then
			if p2 == "localizedCountryName" then
				FromContacts = PhoneContactImporter
				
				return FromContacts
			end
			if p2 == "accountCreationDateUnixSeconds" then
				FromContacts = p3.joinedInYear
				
				return FromContacts
			end
			if FFlagTFClassmatesProfileInsight and p2 == "isClassmate" then
				if PhoneContactImporter then
					return p3.classmates
				end
				FromContacts = nil
			end
		elseif #PhoneContactImporter > 1 then
			FromContacts = p3.mutualConnections
			
			return FromContacts
		elseif #PhoneContactImporter == 1 then
			FromContacts = p3.singularMutualConnection
			
			return FromContacts
		end
	elseif PhoneContactImporter == FriendRequestOriginSource.QrCode then
		FromContacts = p3.fromQrCode
		
		return FromContacts
	elseif PhoneContactImporter == FriendRequestOriginSource.PhoneContactImporter then
		FromContacts = p3.fromContacts
		
		return FromContacts
	elseif PhoneContactImporter == FriendRequestOriginSource.PlayerSearch then
		FromContacts = p3.fromSearch
		
		return FromContacts
	end
	return FromContacts
end

return function(p2)
	-- upvalues: ReactModule (copy), LocalizationService (copy), UseLocalizationFunction (copy), FFlagTFClassmatesProfileInsight (copy), FFlagTFNonFriendsPermittedModule (copy), FriendRequestOriginSource (copy), Data (copy), v10 (copy), v9 (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
		fromQrCode = "Feature.Friends.Description.FromQrCode",
		fromContacts = "Feature.Friends.Description.FromContacts",
		fromSearch = "Feature.PlayerSearchResults.Label.FromSearch",
		mutualConnections = {
			"Feature.Friends.Label.MutualFriendsTitle",
			numConnections = p2.mutualFriends and #p2.mutualFriends or 0
		},
		joinedInYear = {
			"Feature.Friends.Label.JoinedInYear",
			year = DateTime.fromUnixTimestamp(p2.accountCreationDateUnixSeconds or 0):FormatLocalTime("YYYY", LocalizationService.RobloxLocaleId)
		},
		connectedDuration = ReactModule.useMemo(function()
			-- upvalues: p2 (copy)
			if p2.friendshipAgeUnixSeconds then
				local UnixTimestampDelta = DateTime.now().UnixTimestamp - p2.friendshipAgeUnixSeconds or 0
				local FlooredUnixTimestampDelta = math.floor(UnixTimestampDelta / 31536000)
				local FlooredUnixTimestampDelta1 = math.floor(UnixTimestampDelta / 2592000)
				local FlooredUnixTimestampDelta2 = math.floor(UnixTimestampDelta / 86400)
				
				return if FlooredUnixTimestampDelta > 1 then {
					"Feature.Friends.Label.ConnectedNumYears",
					num = FlooredUnixTimestampDelta
				} elseif FlooredUnixTimestampDelta == 1 then "Feature.Friends.Label.ConnectedOneYear" elseif FlooredUnixTimestampDelta1 > 1 then {
					"Feature.Friends.Label.ConnectedNumMonths",
					num = FlooredUnixTimestampDelta1
				} elseif FlooredUnixTimestampDelta1 == 1 then "Feature.Friends.Label.ConnectedOneMonth" elseif FlooredUnixTimestampDelta2 > 1 then {
					"Feature.Friends.Label.ConnectedNumDays",
					num = FlooredUnixTimestampDelta2
				} elseif FlooredUnixTimestampDelta2 == 1 then "Feature.Friends.Label.ConnectedOneDay" else "Feature.Friends.Label.NewFriend"
			else
				return nil
			end
		end, { p2.friendshipAgeUnixSeconds }),
		classmates = if FFlagTFClassmatesProfileInsight then "Feature.Schools.Label.Classmates" else nil,
		notAFriend = if FFlagTFNonFriendsPermittedModule then "Feature.Friends.Description.NotAFriend" else nil,
		noMutualFriends = if FFlagTFNonFriendsPermittedModule then "Feature.Friends.Description.NoMutualFriends" else nil
	})
	local List = {}
	
	return ReactModule.useMemo(function()
		-- upvalues: p2 (copy), FriendRequestOriginSource (upval), Data (upval), v10 (upval), UseLocalizationResult (copy), List (copy), FFlagTFNonFriendsPermittedModule (upval), v9 (upval)
		for i, Value in p2 do
			local Icon = v9(i, Value)
			local Text = v10(i, Value, UseLocalizationResult)
			
			if Icon and Text then
				table.insert(List, { icon = Icon, text = Text })
			end
		end
		if FFlagTFNonFriendsPermittedModule then
			if p2.friendshipAgeUnixSeconds == nil then
				table.insert(List, {
					icon = Data.notAFriend,
					text = UseLocalizationResult.notAFriend
				})
			end
			if p2.mutualFriends == nil or next(p2.mutualFriends) == nil then
				table.insert(List, {
					icon = Data.noMutualFriends,
					text = UseLocalizationResult.noMutualFriends
				})
			end
		end
		return List
	end, { UseLocalizationResult, p2 })
end