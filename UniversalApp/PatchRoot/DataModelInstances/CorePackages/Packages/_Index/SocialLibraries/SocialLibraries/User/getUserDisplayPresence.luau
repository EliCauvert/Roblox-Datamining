-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetPresenceTextFromUserModule = require(script.Parent.getPresenceTextFromUser)
local PresenceImageByPresenceModule = require(script.Parent.presenceImageByPresence)

return function(p1)
	-- upvalues: GetPresenceTextFromUserModule (copy), PresenceImageByPresenceModule (copy)
	return {
		text = GetPresenceTextFromUserModule(p1),
		image = PresenceImageByPresenceModule[p1.presence]
	}
end