-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ServerTypeModule = require(Parent.Enums.ServerType)

return require(Parent1.Rodux).createReducer(ServerTypeModule.StandardServer, {
	[require(Parent.Actions.ServerTypeDetected).name] = function(_, p1)
		return p1.serverType
	end
})