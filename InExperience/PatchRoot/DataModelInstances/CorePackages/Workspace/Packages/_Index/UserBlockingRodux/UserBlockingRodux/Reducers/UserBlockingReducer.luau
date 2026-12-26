-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local IsBlockedByMeModule = require(script:FindFirstAncestor("UserBlockingRodux").Reducers.UserBlocking.isBlockedByMe)
local Config = { isBlockedByMe = {} }

return function(p1)
	-- upvalues: IsBlockedByMeModule (copy), Config (copy)
	local IsBlockedByMeModule1 = IsBlockedByMeModule(p1)
	
	return function(p2, p3)
		-- upvalues: Config (upval), IsBlockedByMeModule1 (copy)
		return {
			isBlockedByMe = IsBlockedByMeModule1((p2 or Config).isBlockedByMe, p3)
		}
	end
end