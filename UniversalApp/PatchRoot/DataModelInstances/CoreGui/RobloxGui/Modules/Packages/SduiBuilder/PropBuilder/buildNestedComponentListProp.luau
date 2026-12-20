local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local BuildLazyNestedComponentListPropModule = require(SduiBuilder.PropBuilder.buildLazyNestedComponentListProp)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

return function(...)
	-- upvalues: BuildLazyNestedComponentListPropModule (copy), PropResultCategory (copy)
	return BuildLazyNestedComponentListPropModule(...), PropResultCategory.NestedComponentConfigListPropSignal
end