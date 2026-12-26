-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local CapturesRetrievedModule = require(Parent.Actions.CapturesRetrieved)
local _ = require(Parent.Types)

return RoduxModule.createReducer({}, {
	[CapturesRetrievedModule.name] = function(_, p1)
		return p1.captures
	end
})