-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local PresenceTypes = require(GameJoinCard.Parent.SocialCommon).Enums.PresenceTypes
local UniverseSourceModule = require(GameJoinCard.Enums.UniverseSource)

return function(Enabled, UniverseId, InGame, p1)
	-- upvalues: PresenceTypes (copy), UniverseSourceModule (copy)
	local Text: string = if p1 == nil then "" else tostring(p1)
	
	return if InGame == PresenceTypes.InGame and Text ~= "" then {
		universeId = Text,
		source = UniverseSourceModule.Presence
	} elseif Enabled == true and UniverseId ~= nil and UniverseId ~= "" then {
		universeId = UniverseId,
		source = UniverseSourceModule.Coplay
	} else {
		universeId = Text,
		source = UniverseSourceModule.Presence
	}
end