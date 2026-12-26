-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ByUserIdModule = require(script.Presence.byUserId)
local ByGameIdModule = require(script.Presence.byGameId)
local ByGameInstanceIdModule = require(script.Presence.byGameInstanceId)
local ByPlaceIdModule = require(script.Presence.byPlaceId)

return function(p1)
	-- upvalues: ByUserIdModule (copy), ByGameInstanceIdModule (copy), ByGameIdModule (copy), ByPlaceIdModule (copy)
	return function(p2, p3)
		-- upvalues: ByUserIdModule (upval), p1 (copy), ByGameInstanceIdModule (upval), ByGameIdModule (upval), ByPlaceIdModule (upval)
		local p4 = p2 or {
			byUserId = {},
			byGameInstanceId = {},
			byGameId = {},
			byPlaceId = {}
		}
		
		return {
			byUserId = ByUserIdModule(p1)(p4.byUserId, p3),
			byGameInstanceId = ByGameInstanceIdModule(p1)(p4, p3),
			byGameId = ByGameIdModule(p1)(p4, p3),
			byPlaceId = ByPlaceIdModule(p1)(p4, p3)
		}
	end
end