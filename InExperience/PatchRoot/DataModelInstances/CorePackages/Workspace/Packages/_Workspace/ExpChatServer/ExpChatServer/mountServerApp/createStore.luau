-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RoduxModule = require(script:FindFirstAncestor("ExpChatServer").Parent.Rodux)
local InstallReducerModule = require(script.Parent.installReducer)

return function()
	-- upvalues: RoduxModule (copy), InstallReducerModule (copy)
	return RoduxModule.Store.new(InstallReducerModule, nil, { RoduxModule.thunkMiddleware })
end