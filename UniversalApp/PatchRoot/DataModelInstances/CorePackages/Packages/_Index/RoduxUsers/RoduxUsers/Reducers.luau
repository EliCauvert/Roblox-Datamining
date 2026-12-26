-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RoduxModule = require(script:FindFirstAncestor("RoduxUsers").Parent.Rodux)
local ByUserIdModule = require(script.Users.byUserId)
local ByUsernameModule = require(script.Users.byUsername)

return function(p1)
	-- upvalues: RoduxModule (copy), ByUserIdModule (copy), ByUsernameModule (copy)
	return RoduxModule.combineReducers({
		byUserId = ByUserIdModule(p1),
		byUsername = ByUsernameModule(p1)
	})
end