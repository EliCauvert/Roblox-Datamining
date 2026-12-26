-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.VoiceChatServiceManager)
local MethodsOfAbuse = { voice = "voice", text = "text", other = "other" }

function GetDefaultMethodOfAbuse(Player, p1)
	-- upvalues: MethodsOfAbuse (copy)
	return if Player then if p1:getRecentUsersInteractionData()[tostring(Player.UserId)] then MethodsOfAbuse.voice else MethodsOfAbuse.text elseif p1:GetMutedAnyone() then MethodsOfAbuse.voice else MethodsOfAbuse.text
end

return {
	MethodsOfAbuse = MethodsOfAbuse,
	GetDefaultMethodOfAbuse = GetDefaultMethodOfAbuse
}