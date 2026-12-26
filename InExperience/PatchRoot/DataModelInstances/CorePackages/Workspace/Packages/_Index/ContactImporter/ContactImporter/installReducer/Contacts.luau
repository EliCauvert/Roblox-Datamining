-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DependenciesModule = require(script.Parent.Parent.dependencies)
local Llama = DependenciesModule.llama
local InstallReducerResult = DependenciesModule.RoduxContacts.installReducer()

return function(p1, p2)
	-- upvalues: Llama (copy), InstallReducerResult (copy)
	return Llama.List.reduce({ p2 }, InstallReducerResult, p1)
end