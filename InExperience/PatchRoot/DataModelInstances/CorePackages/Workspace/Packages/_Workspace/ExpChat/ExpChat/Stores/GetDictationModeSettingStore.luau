-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("ExpChat").Parent.Signals)
local CreateDictationModeSettingStoreModule = require(script.createDictationModeSettingStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateDictationModeSettingStoreModule (copy)
	return CreateDictationModeSettingStoreModule()
end)