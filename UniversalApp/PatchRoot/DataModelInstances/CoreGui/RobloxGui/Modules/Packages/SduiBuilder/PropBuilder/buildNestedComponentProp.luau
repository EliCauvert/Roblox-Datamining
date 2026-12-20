local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local SignalsModule = require(SduiBuilder.Parent.Signals)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local BuildInputsForNestedComponentModule = require(SduiBuilder.PropBuilder.buildInputsForNestedComponent)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local GetCompiledTemplateModule = require(SduiBuilder.getCompiledTemplate)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local BuildConfigForComponentFunction = SduiClientBindingBuilderModule.buildConfigForComponent
local Frozen = table.freeze({})

local function noInputData(_)
	-- upvalues: Frozen (copy)
	return Frozen
end

local function buildNestedComponentProp(p1, p2, p3, p4, p5, p6, p7, _, p8, p9)
	-- upvalues: SduiPropUtilitiesModule (copy), BuildConfigForComponentFunction (copy), GetCompiledTemplateModule (copy), noInputData (copy), SignalsModule (copy), BuildInputsForNestedComponentModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), PropResultCategory (copy), buildNestedComponentProp (copy)
	local CurrentComponentType = p5.currentComponentType
	local CurrentParserName = p5.currentParserName
	
	if p1 == "literal" then
		local ResolveTemplateFromDataResult = SduiPropUtilitiesModule.resolveTemplateFromData(p2, p5)
		
		return if p2.inline_component == nil then if GetCompiledTemplateModule(ResolveTemplateFromDataResult, p5).readsInputData then BuildConfigForComponentFunction(ResolveTemplateFromDataResult, SignalsModule.createComputed(function(p10)
			-- upvalues: BuildInputsForNestedComponentModule (upval), p4 (copy), p2 (copy), p3 (copy), p5 (copy), p8 (copy), SduiParseHelpersModule (upval), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
			local t = {}
			local Success, Result = pcall(function()
				-- upvalues: BuildInputsForNestedComponentModule (upval), p4 (upval), p2 (upval), p3 (upval), p10 (copy), t (copy), p5 (upval), p8 (upval)
				BuildInputsForNestedComponentModule(p4, p2.inputs, p3, p10, t, p5, if p8 then p8.inputs else nil)
			end)
			
			if not Success then
				local config = {
					message = `Failed to build inputs for nested component: {SduiParseHelpersModule.stringifyValue(Result)}`,
					name = p5.debugName,
					componentType = CurrentComponentType,
					parserName = CurrentParserName
				}
				AddSduiErrorContextFieldsModule(config, p5.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p5.appPage)
			end
			return t
		end), p5, p6, nil, nil, nil, p2.roblox_component) else BuildConfigForComponentFunction(ResolveTemplateFromDataResult, noInputData, p5, p6, nil, nil, nil, p2.roblox_component) else BuildConfigForComponentFunction(ResolveTemplateFromDataResult, p4, p5, p6, nil, p3), if p7 then PropResultCategory.Literal else PropResultCategory.NestedComponentConfig
	elseif p1 == "conditional" then
		return SduiPropUtilitiesModule.generateConditionalPropValue(p2, p3, p5, p6, p4, buildNestedComponentProp, nil, not p7, if p8 then p8.optionNested else nil, p9), PropResultCategory.PropSignal
	else
		error(`Could not build prop. Unknown propDefinitionType: {p1}`)
	end
end

return buildNestedComponentProp