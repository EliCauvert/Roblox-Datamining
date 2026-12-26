-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.networkingPresenceTypes)
local PresenceUrlModule = require(Parent.PRESENCE_URL)

return function(p1)
	-- upvalues: PresenceUrlModule (copy)
	return p1.roduxNetworking.POST({ Name = "SetInvisibilityStatus" }, function(Callback, IsInvisible)
		-- upvalues: PresenceUrlModule (upval)
		return Callback(PresenceUrlModule):path("v1"):path("presence"):path("set-invisibility-status"):body({ isInvisible = IsInvisible })
	end)
end