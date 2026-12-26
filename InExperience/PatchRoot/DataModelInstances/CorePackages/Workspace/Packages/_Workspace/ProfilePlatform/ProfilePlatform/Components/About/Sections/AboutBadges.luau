-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UserProfilesModule = require(Parent.UserProfiles)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local UseIsRobloxSubscriberFunction = UserProfilesModule.Hooks.useIsRobloxSubscriber
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local TrustedConnectionsStore = DataHydrationModule.TrustedConnections.TrustedConnectionsStore
local View = FoundationModule.View
local Badge = FoundationModule.Badge
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local BadgeSize = FoundationModule.Enums.BadgeSize
local BadgeShape = FoundationModule.Enums.BadgeShape
local IconVariant = FoundationModule.Enums.IconVariant
local IconPosition = FoundationModule.Enums.IconPosition
local IconName = FoundationModule.Enums.IconName
local List = {
	{
		key = "trusted",
		testIdSuffix = "trusted",
		icon = IconName.CircleStar
	},
	{
		key = "verified",
		testIdSuffix = "verified",
		icon = IconName.VerifiedMono
	},
	{
		key = "robloxPlus",
		testIdSuffix = "roblox-plus",
		icon = IconName.RobloxPlus
	},
	{
		key = "robloxAdmin",
		testIdSuffix = "roblox-admin",
		icon = IconName.Tilt
	}
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), TextKeysModule (copy), ReactModule (copy), TrustedConnectionsStore (copy), SignalsModule (copy), UseSignalStateFunction (copy), FFlagEnableBlackbirdCheck (copy), UseIsRobloxSubscriberFunction (copy), List (copy), Badge (copy), IconVariant (copy), IconPosition (copy), BadgeVariant (copy), BadgeSize (copy), BadgeShape (copy), View (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		trusted = TextKeysModule.InsigniaTrusted,
		verified = TextKeysModule.InsigniaVerified,
		robloxPlus = TextKeysModule.InsigniaPlus,
		robloxAdmin = TextKeysModule.InsigniaRobloxAdmin
	})
	local Data = {
		trusted = UseSignalStateFunction((ReactModule.useMemo(function()
			-- upvalues: TrustedConnectionsStore (upval), SignalsModule (upval), p1 (copy)
			local GetResult = TrustedConnectionsStore.get()
			
			return SignalsModule.createComputed(function(p2)
				-- upvalues: p1 (upval), GetResult (copy)
				return if p1.userId == "" then nil else GetResult.getIsTrustedConnection(p1.userId).data(p2)
			end)
		end, { p1.userId }))) == true,
		verified = p1.isVerified == true,
		robloxPlus = (if FFlagEnableBlackbirdCheck then UseIsRobloxSubscriberFunction(p1.userId) else nil) == true,
		robloxAdmin = p1.isRobloxAdmin == true
	}
	local TestId = p1.testId or "--about-badges"
	local Elements = {}
	
	for LayoutOrder, Value in List do
		if Data[Value.key] then
			Elements[Value.key] = ReactModule.createElement(Badge, {
				LayoutOrder = LayoutOrder,
				text = UseLocalizationResult[Value.key],
				icon = {
					name = Value.icon,
					variant = IconVariant.Regular,
					position = IconPosition.Left
				},
				variant = BadgeVariant.Standard,
				size = BadgeSize.Small,
				shape = BadgeShape.Pill,
				testId = `{TestId}--{Value.testIdSuffix}`
			})
		end
	end
	if next(Elements) == nil then
		return nil
	else
		return ReactModule.createElement(View, {
			tag = "row wrap gap-small size-full-0 auto-y",
			LayoutOrder = p1.layoutOrder,
			testId = TestId
		}, Elements)
	end
end