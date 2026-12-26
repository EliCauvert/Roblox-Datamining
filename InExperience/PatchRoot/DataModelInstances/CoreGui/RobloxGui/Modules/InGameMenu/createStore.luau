-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Rodux = require(game:GetService("CorePackages").Packages.InGameMenuDependencies).Rodux
local Parent = script.Parent
local GlobalConfigModule = require(Parent.GlobalConfig)
local ReducerModule = require(Parent.reducer)

return function()
	-- upvalues: Rodux (copy), GlobalConfigModule (copy), ReducerModule (copy)
	local LoggerMiddlewares = { Rodux.thunkMiddleware }
	
	if GlobalConfigModule.logStore then
		table.insert(LoggerMiddlewares, Rodux.loggerMiddleware)
	end
	return Rodux.Store.new(ReducerModule, nil, LoggerMiddlewares)
end