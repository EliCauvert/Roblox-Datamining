local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

local function buildDefaultProp(p1, p2, p3, p4, p5, p6, p7, p8)
	-- upvalues: SduiPropUtilitiesModule (copy), PropResultCategory (copy), buildDefaultProp (copy)
	if p1 == "literal" then
		return SduiPropUtilitiesModule.generateStaticPropValue(p2, p7), PropResultCategory.Literal
	elseif p1 == "token" then
		return SduiPropUtilitiesModule.generateTokenBindingPropValue(p2, p5, p7), PropResultCategory.PropSignal
	elseif p1 == "binding_path" then
		return SduiPropUtilitiesModule.generateDynamicBindingPropValue(p2, p3, p5, p4, p7), PropResultCategory.PropSignal
	elseif p1 == "conditional" then
		return SduiPropUtilitiesModule.generateConditionalPropValue(p2, p3, p5, p6, p4, p8 or buildDefaultProp, p7), PropResultCategory.PropSignal
	else
		return nil, PropResultCategory.Failed
	end
end

return buildDefaultProp