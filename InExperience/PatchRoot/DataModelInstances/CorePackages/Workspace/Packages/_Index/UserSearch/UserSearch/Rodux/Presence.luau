-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local RoduxPresenceModule = require(UserSearch.Rodux.RoduxPresence)
local ConvertActionsFunction = require(Parent.SocialReducerAdaptors).convertActions
local PresenceActionAdaptorFunction = require(Parent.SocialReducerAdaptors).presenceActionAdaptor

return ConvertActionsFunction(RoduxPresenceModule.installReducer(), PresenceActionAdaptorFunction(RoduxPresenceModule), {
	byUserId = {},
	byGameId = {},
	byGameInstanceId = {},
	byPlaceId = {}
})