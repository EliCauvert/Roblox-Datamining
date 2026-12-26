-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SduiFoundation = script:FindFirstAncestor("SduiFoundation")
local GetSduiComponentRegistryFunction = require(SduiFoundation.Parent.SduiCoreSystem).getSduiComponentRegistry
local GetComponentDefinitionsModule = require(SduiFoundation.Components.getComponentDefinitions)

return function()
	-- upvalues: GetSduiComponentRegistryFunction (copy), GetComponentDefinitionsModule (copy)
	GetSduiComponentRegistryFunction().registerComponentDefinitions(GetComponentDefinitionsModule())
end