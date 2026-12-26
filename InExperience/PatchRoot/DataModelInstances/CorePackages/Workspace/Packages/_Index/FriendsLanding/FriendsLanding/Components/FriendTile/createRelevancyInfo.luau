-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local DependenciesModule = require(FriendsLanding.dependencies)
local UIBlox = DependenciesModule.UIBlox
local IsUserInGameModule = require(FriendsLanding.Friends.isUserInGame)
local GetCorrectUserPresenceModule = require(FriendsLanding.Friends.getCorrectUserPresence)
local NotLocalizedStringsModule = require(FriendsLanding.Enums.NotLocalizedStrings)
local Images = UIBlox.App.ImageSet.Images
local PresenceType = DependenciesModule.RoduxPresence.Enums.PresenceType
local _UDim2 = UDim2.fromOffset(12, 12)

return function(p1, Text, p2, _, p3, _, p4, p5, Text1, p6)
	-- upvalues: GetCorrectUserPresenceModule (copy), Images (copy), PresenceType (copy), _UDim2 (copy), IsUserInGameModule (copy), NotLocalizedStringsModule (copy)
	local Data = { icon = p2 and Images[p2] or nil }
	
	if GetCorrectUserPresenceModule(p1) == PresenceType.Online then
		if not p6 then
			Data.iconSize = _UDim2
		end
		Data.iconColor = p3.OnlineStatus.Color
		Data.iconTransparency = p3.OnlineStatus.Transparency
	end
	if p1.isDeleted then
		Data.text = Text1
	elseif IsUserInGameModule(p1) then
		Data.text = p1.lastLocation
	elseif p1.userPresenceType == PresenceType.InStudio then
		if p1.lastLocation and p1.lastLocation ~= "" then
			Data.text = p1.lastLocation
		else
			Data.text = p4 and NotLocalizedStringsModule.StudioPresenceTextLuobu.rawValue() or NotLocalizedStringsModule.StudioPresenceTextGlobal.rawValue()
		end
	else
		Data.text = Text
	end
	if not p6 and p5 then
		Data.fontStyle = IsUserInGameModule(p1) and p5.CaptionHeader or p5.CaptionBody
	end
	return Data
end