local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local PresenceType = require(AppChat.Http.RoduxPresence).Enums.PresenceType
local ComponentAssetsCircle25 = require(Parent.UIBlox).App.ImageSet.Images["component_assets/circle_25"]
local PresenceType1 = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType
local UserPresenceText = {
	[PresenceType.Offline] = "Common.Presence.Label.Offline",
	[PresenceType.Online] = "Common.Presence.Label.Online",
	[PresenceType.InGame] = "",
	[PresenceType.InStudio] = ""
}
local UserPresenceImage = {
	[PresenceType.Offline] = "",
	[PresenceType.Online] = ComponentAssetsCircle25,
	[PresenceType.InGame] = ComponentAssetsCircle25,
	[PresenceType.InStudio] = ComponentAssetsCircle25
}
local StorePresenceText = {
	Offline = "Common.Presence.Label.Offline",
	Online = "Common.Presence.Label.Online",
	InGame = "",
	InStudio = ""
}
local StorePresenceImage = {
	Offline = "",
	Online = ComponentAssetsCircle25,
	InGame = ComponentAssetsCircle25,
	InStudio = ComponentAssetsCircle25
}

return {
	getUserDisplayPresence = function(p1, p2)
		-- upvalues: StorePresenceText (copy), PresenceType1 (copy), StorePresenceImage (copy)
		if not p1 then
			return { text = "" }
		elseif p2 then
			return {
				text = StorePresenceText[PresenceType1.Online],
				image = StorePresenceImage[PresenceType1.Online]
			}
		else
			local UserPresenceType = p1.userPresenceType
			local LastLocation = p1.lastLocation
			
			return {
				text = if UserPresenceType == PresenceType1.Offline then StorePresenceText[PresenceType1.Offline] elseif UserPresenceType == PresenceType1.Online then StorePresenceText[PresenceType1.Online] elseif UserPresenceType == PresenceType1.InGame or UserPresenceType == PresenceType1.InStudio then if LastLocation and LastLocation ~= "" then tostring(LastLocation) else StorePresenceText[PresenceType1.Online] else "",
				image = StorePresenceImage[p1.userPresenceType]
			}
		end
	end,
	getUserPresenceText = function(p1)
		-- upvalues: PresenceType1 (copy), StorePresenceText (copy)
		local UserPresenceType = p1.userPresenceType
		local LastLocation = p1.lastLocation
		
		return if UserPresenceType == PresenceType1.Offline then StorePresenceText[PresenceType1.Offline] elseif UserPresenceType == PresenceType1.Online then StorePresenceText[PresenceType1.Online] elseif UserPresenceType == PresenceType1.InGame or UserPresenceType == PresenceType1.InStudio then if LastLocation and LastLocation ~= "" then tostring(LastLocation) else StorePresenceText[PresenceType1.Online] else ""
	end,
	userPresenceImage = UserPresenceImage,
	userPresenceText = UserPresenceText,
	storePresenceImage = StorePresenceImage,
	storePresenceText = StorePresenceText
}