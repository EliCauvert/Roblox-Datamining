-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("DictationCore").Parent.Signals)
local CreateMicStoreModule = require(script.createMicStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateMicStoreModule (copy)
	return CreateMicStoreModule()
end)