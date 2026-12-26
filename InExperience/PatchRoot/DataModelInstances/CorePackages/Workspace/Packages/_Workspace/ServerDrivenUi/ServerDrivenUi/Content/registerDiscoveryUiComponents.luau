-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local GetSduiComponentRegistryFunction = require(ServerDrivenUi.Parent.SduiCoreSystem).getSduiComponentRegistry
local SduiComponentDefinitionsModule = require(ServerDrivenUi.System.SduiComponentDefinitions)

return function()
	-- upvalues: SduiComponentDefinitionsModule (copy), GetSduiComponentRegistryFunction (copy)
	local RegisteredComponents = SduiComponentDefinitionsModule.new()._registeredComponents
	GetSduiComponentRegistryFunction().registerComponentDefinitions(RegisteredComponents)
end