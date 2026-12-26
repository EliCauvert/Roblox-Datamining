-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local BuildLazyNestedComponentListPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildLazyNestedComponentListProp)
local PropResultCategory = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes).PropResultCategory

return function(...)
	-- upvalues: BuildLazyNestedComponentListPropModule (copy), PropResultCategory (copy)
	return BuildLazyNestedComponentListPropModule(...), PropResultCategory.NestedComponentConfigListPropSignal
end