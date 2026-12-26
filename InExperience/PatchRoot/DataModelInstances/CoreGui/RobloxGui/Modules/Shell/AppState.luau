-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = game:GetService("CoreGui")
local RoduxModule = require(game:GetService("CorePackages").Packages.Rodux)

return {
	Destruct = function(p1)
		p1.store:destruct()
	end,
	store = RoduxModule.Store.new(require(script.Parent.Reducers.AppShellReducer), {}, { RoduxModule.thunkMiddleware }, nil)
}