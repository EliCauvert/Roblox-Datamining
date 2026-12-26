-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local _ = require(SduiCoreSystem.Parent.Signals)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local PropResultCategoryModule = require(SduiCoreSystem.ClientBinding.PropResultCategory)

return function(p1, p2, p3)
	-- upvalues: PropResultCategoryModule (copy)
	local PropSignal = if p1.propSignals then p1.propSignals[p2] else nil
	
	if PropSignal == nil then
		local NestedComponentConfig = if p1.nestedComponentConfigs then p1.nestedComponentConfigs[p2] else nil
		
		if NestedComponentConfig ~= nil then
			return NestedComponentConfig, PropResultCategoryModule.NestedComponentConfig
		end
		local Props = p1.props
		
		if Props == nil or Props[p2] == nil then
			return nil, nil
		else
			return Props[p2], PropResultCategoryModule.Literal
		end
	else
		local PropSignalResult = PropSignal(p3)
		local Data = if PropSignalResult == nil then nil else PropSignalResult.data
		local NestedComponentConfigListPropSignalNames = p1.nestedComponentConfigListPropSignalNames
		
		if NestedComponentConfigListPropSignalNames == nil or not NestedComponentConfigListPropSignalNames[p2] then
			return Data, PropResultCategoryModule.PropSignal
		else
			return Data, PropResultCategoryModule.NestedComponentConfigListPropSignal
		end
	end
end