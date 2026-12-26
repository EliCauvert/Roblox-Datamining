-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(AppChat.types)
local DataHydrationModule = require(Parent.DataHydration)
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local Config = {
	InGame = "Active",
	Online = "Active",
	InStudio = "Active",
	Offline = "None"
}
local Config1 = {
	InGame = "ingameStatusLabel",
	Online = "onlinePresenceText",
	InStudio = "studioStatusLabel",
	Offline = "offlinePresenceText"
}
local Config2 = {
	offlinePresenceText = "Common.Presence.Label.Offline",
	onlinePresenceText = "Common.Presence.Label.Online",
	studioStatusLabel = "Common.Presence.Label.RobloxStudio",
	ingameStatusLabel = "Common.Presence.Label.InExperience"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config2 (copy), ReactModule (copy), UseGetPresenceByUserIdFunction (copy), PresenceType (copy), Config1 (copy), Config (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config2)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UseLocalizationResult.offlinePresenceText)
	local None, None2 = ReactModule.useState("None")
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(p1)
	ReactModule.useEffect(function()
		-- upvalues: UseLocalizationResult (copy), PresenceType (upval), UseGetPresenceByUserIdResult (copy), Config1 (upval), None2 (copy), Config (upval), UseBindingResult2 (copy)
		local OfflinePresenceText = UseLocalizationResult.offlinePresenceText
		local Offline = PresenceType.Offline
		
		if UseGetPresenceByUserIdResult then
			Offline = UseGetPresenceByUserIdResult.userPresenceType
			local LastLocation = UseGetPresenceByUserIdResult.lastLocation
			OfflinePresenceText = if Offline == PresenceType.InGame and LastLocation and LastLocation ~= "" then LastLocation else UseLocalizationResult[Config1[Offline]]
		end
		None2(Config[Offline] or "None")
		UseBindingResult2(OfflinePresenceText)
	end, { UseGetPresenceByUserIdResult, UseLocalizationResult })
	
	return ReactModule.useMemo(function()
		-- upvalues: None (copy), UseBindingResult (copy)
		return { presence = None, presenceText = UseBindingResult }
	end, { None, UseBindingResult })
end