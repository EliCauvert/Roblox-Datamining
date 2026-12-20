local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local BuildDefaultPropModule = require(SduiBuilder.PropBuilder.buildDefaultProp)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local SduiClientBindingParsersModule = require(SduiBuilder.PropBuilder.SduiClientBindingParsers)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

local function buildStringProp(p1, p2, p3, p4, p5, p6, p7)
	-- upvalues: SduiClientBindingParsersModule (copy), PropResultCategory (copy), SduiPropUtilitiesModule (copy), BuildDefaultPropModule (copy), buildStringProp (copy)
	local Callback = p7 or SduiClientBindingParsersModule.parseToString
	
	if p1 == "translation" then
		local ResolveLocalizedLiteralResult = p5.resolveLocalizedLiteral(p2, p5)
		
		if ResolveLocalizedLiteralResult then
			return if Callback then Callback(ResolveLocalizedLiteralResult) else ResolveLocalizedLiteralResult, PropResultCategory.Literal
		else
			return nil, PropResultCategory.Failed
		end
	elseif p1 == "format" then
		return SduiPropUtilitiesModule.generateFormatStringPropValue(p2, p3, p5, p4, Callback), PropResultCategory.PropSignal
	else
		local DefaultPropModule, DefaultPropModule2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, Callback, buildStringProp)
		
		return DefaultPropModule, DefaultPropModule2
	end
end

return buildStringProp