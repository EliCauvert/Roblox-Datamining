-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local DataHydrationModule = require(Parent.DataHydration)
local _ = require(Parent.UserList)
local UserModel = require(Parent.UserLib).Models.UserModel
local EscapeRichTextModule = require(GameInvite.utils.escapeRichText)
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType

return {
	getContextText = function(p1, p2)
		-- upvalues: UserModel (copy), EscapeRichTextModule (copy)
		local LastLocation = p1.lastLocation
		
		if p1.presence == UserModel.PresenceType.IN_STUDIO then
			return p2.inStudio
		elseif p1.presence == UserModel.PresenceType.IN_GAME and LastLocation ~= nil and LastLocation ~= "" then
			return EscapeRichTextModule(LastLocation)
		else
			return nil
		end
	end,
	getContextTextForPresence = function(InGame, p1, p2)
		-- upvalues: PresenceType (copy), EscapeRichTextModule (copy)
		if InGame == PresenceType.InStudio then
			return p2.inStudio
		elseif InGame == PresenceType.InGame and p1 ~= nil and p1 ~= "" then
			return EscapeRichTextModule(p1)
		else
			return if InGame == PresenceType.Online then p2.online else nil
		end
	end,
	getLivePresenceType = function(p1)
		-- upvalues: PresenceType (copy)
		return if p1.userPresenceType == PresenceType.InGame and p1.universeId == "" then PresenceType.Online else p1.userPresenceType
	end
}