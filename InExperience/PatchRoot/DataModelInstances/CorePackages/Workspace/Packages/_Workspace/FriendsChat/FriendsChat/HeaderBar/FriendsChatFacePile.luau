-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local EscapeRichTextFunction = require(Parent.ChatUIPrimitives).Utils.escapeRichText
local GetFacePileParticipantIdsModule = require(script.Parent.getFacePileParticipantIds)
local UseFacePilePresenceModule = require(script.Parent.useFacePilePresence)

return function(p1)
	-- upvalues: GetFacePileParticipantIdsModule (copy), UseFacePilePresenceModule (copy), ReactModule (copy), UserTile (copy), LayoutMode (copy), EscapeRichTextFunction (copy)
	local Enabled: boolean = p1.participantUserIds ~= nil and #p1.participantUserIds > 0
	local FacePileParticipantIdsModule = GetFacePileParticipantIdsModule(p1.participantUserIds or {}, p1.localUserId)
	local UseFacePilePresenceModuleResult = UseFacePilePresenceModule(FacePileParticipantIdsModule)
	
	if Enabled then
		return ReactModule.createElement(UserTile, {
			userId = tostring(FacePileParticipantIdsModule[1]),
			facePileSecondUserId = if FacePileParticipantIdsModule[2] then tostring(FacePileParticipantIdsModule[2]) else nil,
			layoutMode = LayoutMode.wide,
			title = if p1.titleText then EscapeRichTextFunction(p1.titleText) else p1.titleText,
			titleStyle = p1.titleStyle,
			userPresenceType = UseFacePilePresenceModuleResult,
			onActivated = p1.onActivated,
			selectable = p1.selectable,
			customTextTruncation = Enum.TextTruncate.SplitWord
		})
	else
		return nil
	end
end