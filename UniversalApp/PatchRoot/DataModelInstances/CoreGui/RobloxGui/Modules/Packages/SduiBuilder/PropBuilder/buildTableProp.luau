local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

local function buildTableProp(p1, p2, p3, p4, p5, p6, p7, _, p8, p9)
	-- upvalues: SduiClientBindingBuilderModule (copy), SduiPropUtilitiesModule (copy), PropResultCategory (copy), buildTableProp (copy)
	if p1 == "literal" and p8 ~= nil and p8.table ~= nil and p9 ~= nil then
		local InstantiatePropTableResult, InstantiatePropTableResult2, InstantiatePropTableResult3 = SduiClientBindingBuilderModule.instantiatePropTable(p8.table, p9, p3, p4, p5, p6)
		
		return SduiPropUtilitiesModule.createTablePropSignal(InstantiatePropTableResult, InstantiatePropTableResult2, InstantiatePropTableResult3, p3, p5, p6, p4, SduiClientBindingBuilderModule.buildPropTable, p7), PropResultCategory.PropSignal
	elseif p1 == "literal" then
		return SduiPropUtilitiesModule.generateTablePropSignalValue(p2, p3, p5, p6, p4, SduiClientBindingBuilderModule.buildPropTable, p7), PropResultCategory.PropSignal
	elseif p1 == "binding_path" then
		return SduiPropUtilitiesModule.generateDynamicBindingPropValue(p2, p3, p5, p4, function(p10, p11)
			-- upvalues: SduiClientBindingBuilderModule (upval), p3 (copy), p4 (copy), p5 (copy), p6 (copy), SduiPropUtilitiesModule (upval)
			local PropTable, PropTable2, PropTable3 = SduiClientBindingBuilderModule.buildPropTable(p10, p3, p4, p5, p6)
			local ResolveTablePropValueResult, ResolveTablePropValueResult2 = SduiPropUtilitiesModule.resolveTablePropValue(p11, PropTable, PropTable2, PropTable3, p3, p5, p6, p4, SduiClientBindingBuilderModule.buildPropTable)
			
			return ResolveTablePropValueResult, ResolveTablePropValueResult2
		end), PropResultCategory.PropSignal
	elseif p1 == "conditional" then
		return SduiPropUtilitiesModule.generateConditionalPropValue(p2, p3, p5, p6, p4, buildTableProp, p7, nil, if p8 then p8.optionNested else nil, p9), PropResultCategory.PropSignal
	else
		return nil, PropResultCategory.Failed
	end
end

return buildTableProp