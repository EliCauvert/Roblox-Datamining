local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(AppChat.types)
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local PresenceType = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType
local config = {
	InGame = "Active",
	Online = "Active",
	InStudio = "Active",
	Offline = "None"
}
local config1 = {
	InGame = "ingameStatusLabel",
	Online = "onlinePresenceText",
	InStudio = "studioStatusLabel",
	Offline = "offlinePresenceText"
}
local config2 = {
	offlinePresenceText = "Common.Presence.Label.Offline",
	onlinePresenceText = "Common.Presence.Label.Online",
	studioStatusLabel = "Common.Presence.Label.RobloxStudio",
	ingameStatusLabel = "Common.Presence.Label.InExperience"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), config2 (copy), ReactModule (copy), UseGetPresenceByUserIdFunction (copy), PresenceType (copy), config1 (copy), config (copy)
	local UseLocalizationResult = UseLocalizationFunction(config2)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UseLocalizationResult.offlinePresenceText)
	local None, None2 = ReactModule.useState("None")
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(p1)
	ReactModule.useEffect(function()
		-- upvalues: UseLocalizationResult (copy), PresenceType (upval), UseGetPresenceByUserIdResult (copy), config1 (upval), None2 (copy), config (upval), UseBindingResult2 (copy)
		local OfflinePresenceText = UseLocalizationResult.offlinePresenceText
		local Offline = PresenceType.Offline
		
		if UseGetPresenceByUserIdResult then
			Offline = UseGetPresenceByUserIdResult.userPresenceType
			local LastLocation = UseGetPresenceByUserIdResult.lastLocation
			OfflinePresenceText = if Offline == PresenceType.InGame and LastLocation and LastLocation ~= "" then LastLocation else UseLocalizationResult[config1[Offline]]
		end
		None2(config[Offline] or "None")
		UseBindingResult2(OfflinePresenceText)
	end, { UseGetPresenceByUserIdResult, UseLocalizationResult })
	
	return ReactModule.useMemo(function()
		-- upvalues: None (copy), UseBindingResult (copy)
		return { presence = None, presenceText = UseBindingResult }
	end, { None, UseBindingResult })
end