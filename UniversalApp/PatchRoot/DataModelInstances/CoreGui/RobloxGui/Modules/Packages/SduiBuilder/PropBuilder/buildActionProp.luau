local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local CreateSduiErrorLoggerModule = require(SduiBuilder.createSduiErrorLogger)
local GetSduiActionHandlerRegistryModule = require(SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiServiceDependenciesStoreModule = require(SduiBuilder.getSduiServiceDependenciesStore)
local LogActionTelemetryModule = require(SduiBuilder.Analytics.logActionTelemetry)
local SduiContextRouteInfoModule = require(SduiBuilder.sduiContextRouteInfo)
local ProtoVariableMapperModule = require(SduiBuilder.ProtoVariableMapper)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local SduiRegistrationModule = require(SduiBuilder.SduiRegistration)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local BuildPropTableFunction = SduiClientBindingBuilderModule.buildPropTable

local function mergeTemplateParametersWithOverrides(Tbl, List)
	if typeof(List) ~= "table" then
		return Tbl
	end
	local Copy = if Tbl then table.clone(Tbl) else {}
	for i, value in List do
		Copy[i] = value
	end
	return Copy
end

local function _(Gui)
	return if typeof(Gui) == "Instance" and Gui:IsA("GuiBase2d") then Gui else nil
end

local _ = function(Gui, Gui1)
	local Gui2 = if typeof(Gui1) == "Instance" and Gui1:IsA("GuiBase2d") then Gui1 else nil
	
	if not Gui2 then
		if typeof(Gui) == "Instance" and Gui:IsA("GuiBase2d") then
			return Gui
		end
		Gui2 = nil
	end
	return Gui2
end

local function buildActionProp(p1, p2, p3, p4, p5, p6, _, _, p7, p8)
	-- upvalues: ProtoVariableMapperModule (copy), SduiRegistrationModule (copy), GetSduiActionHandlerRegistryModule (copy), GetSduiServiceDependenciesStoreModule (copy), CreateSduiErrorLoggerModule (copy), SduiContextRouteInfoModule (copy), SduiClientBindingBuilderModule (copy), PropResultCategory (copy), BuildPropTableFunction (copy), mergeTemplateParametersWithOverrides (copy), LogActionTelemetryModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), SduiPropUtilitiesModule (copy), buildActionProp (copy)
	local CurrentComponentType = p5.currentComponentType
	local CurrentParserName = p5.currentParserName
	
	if p1 == "value" then
		local ActionTypesByNameEntry = nil
		local Success, Result = pcall(function()
			-- upvalues: p5 (copy), p2 (copy), p2 (copy), ActionTypesByNameEntry (ref), ProtoVariableMapperModule (upval), SduiRegistrationModule (upval), GetSduiActionHandlerRegistryModule (upval), GetSduiServiceDependenciesStoreModule (upval), CreateSduiErrorLoggerModule (upval), SduiContextRouteInfoModule (upval), SduiClientBindingBuilderModule (upval), p3 (copy), p4 (copy), p6 (copy), PropResultCategory (upval), p7 (copy), p8 (copy), BuildPropTableFunction (upval), mergeTemplateParametersWithOverrides (upval), LogActionTelemetryModule (upval)
			local AppPage = p5.appPage
			local Value = if typeof(p2) == "table" and p2 and p2.kind and p2.kind.value then p2.kind.value else nil
			local ExperimentalType = if Value then Value.experimental_type else nil
			ActionTypesByNameEntry = if ExperimentalType then ProtoVariableMapperModule.actionTypesByName[ExperimentalType] or SduiRegistrationModule.getLocalType("actions", ExperimentalType) elseif Value and Value.action_type then ProtoVariableMapperModule.mapActionTypeToLua(Value.action_type) else nil
			
			if not ActionTypesByNameEntry then
				error(`Could not map actionType: {ExperimentalType or Value and Value.action_type}`)
			end
			local ActionType = ActionTypesByNameEntry
			local GetResult = GetSduiActionHandlerRegistryModule().get(ActionType)
			
			if not GetResult then
				error(`Could not find action for actionType: {ActionTypesByNameEntry}`)
			end
			return function(Gui, Gui1, p9)
				-- upvalues: GetSduiServiceDependenciesStoreModule (upval), AppPage (copy), CreateSduiErrorLoggerModule (upval), p5 (upval), ActionType (copy), SduiContextRouteInfoModule (upval), p2 (upval), SduiClientBindingBuilderModule (upval), p3 (upval), p4 (upval), p6 (upval), PropResultCategory (upval), Value (copy), p7 (upval), p8 (upval), BuildPropTableFunction (upval), mergeTemplateParametersWithOverrides (upval), LogActionTelemetryModule (upval), GetResult (copy)
				local Gui2 = (if typeof(Gui1) == "Instance" and Gui1:IsA("GuiBase2d") then Gui1 else nil) or (if typeof(Gui) == "Instance" and Gui:IsA("GuiBase2d") then Gui else nil)
				local Dependencies = GetSduiServiceDependenciesStoreModule().getDependencies(AppPage)
				
				if Dependencies and Dependencies.logger then
					local Copy = table.clone(Dependencies)
					Copy.logger = CreateSduiErrorLoggerModule(Dependencies.logger, p5, ActionType)
					Dependencies = Copy
				end
				local FreezeResult = SduiContextRouteInfoModule.freeze({
					dependencies = Dependencies,
					appPage = AppPage,
					configKey = p5.configKey
				}, if p5.getSduiRouteInfo then p5.getSduiRouteInfo() else nil)
				local TelemetryHandler = nil
				
				if p2 and p2.telemetry_handler then
					local TelemetryHandler1 = p2.telemetry_handler
					
					if TelemetryHandler1.kind and TelemetryHandler1.kind.type then
						local Prop, Prop2 = SduiClientBindingBuilderModule.buildProp(TelemetryHandler1, p3, p4, p5, p6)
						TelemetryHandler = if Prop2 == PropResultCategory.PropSignal then Prop(false).data else Prop
					end
				end
				local SkipUnifiedLogging = nil
				
				if p2 and p2.skip_unified_logging then
					local SkipUnifiedLogging1 = p2.skip_unified_logging
					
					if SkipUnifiedLogging1.kind and SkipUnifiedLogging1.kind.type then
						local Prop1, Prop2_1 = SduiClientBindingBuilderModule.buildProp(SkipUnifiedLogging1, p3, p4, p5, p6)
						SkipUnifiedLogging = if Prop2_1 == PropResultCategory.PropSignal then Prop1(false).data else Prop1
					end
				end
				local ActionParams = Value and Value.action_params
				local config = {
					actionType = ActionType,
					telemetryHandler = TelemetryHandler,
					skipUnifiedLogging = SkipUnifiedLogging
				}
				local v1 = nil
				
				if ActionParams and next(ActionParams) then
					local PropTable = nil
					local PropTable2 = nil
					if p7 == nil or p7.actionParameters == nil or p8 == nil then
						PropTable, PropTable2 = BuildPropTableFunction(ActionParams, p3, p4, p5, p6)
					else
						local InstantiatePropTableResult, InstantiatePropTableResult2 = SduiClientBindingBuilderModule.instantiatePropTable(p7.actionParameters, p8, p3, p4, p5, p6)
						PropTable = table.clone(InstantiatePropTableResult)
						PropTable2 = InstantiatePropTableResult2
					end
					if PropTable2 then
						for i, value in PropTable2 do
							PropTable[i] = value(false).data
						end
					end
					v1 = PropTable
				end
				config.actionParams = mergeTemplateParametersWithOverrides(v1, p9)
				LogActionTelemetryModule(TelemetryHandler, GetResult, config, p6, FreezeResult)
				
				if not GetResult.handler then return end
				return GetResult.handler(config, p6, FreezeResult, Gui2)
			end
		end)
		
		if Success then
			return Result, PropResultCategory.Literal, nil
		else
			return function(_, _, _)
				-- upvalues: SduiLoggerModule (upval), SduiErrorsModule (upval), ActionTypesByNameEntry (ref), CurrentComponentType (copy), CurrentParserName (copy)
				SduiLoggerModule.reportCounter(SduiErrorsModule.SduiCounterName.ExecutedInvalidAction, {
					name = ActionTypesByNameEntry,
					componentType = CurrentComponentType,
					parserName = CurrentParserName
				})
			end, PropResultCategory.Failed, Result
		end
	elseif p1 ~= "conditional" then
		local ActionTypesByNameEntry: (any) -> () = error
		ActionTypesByNameEntry(`Could not build prop. Unknown propDefinitionType: {p1}`)
		
		return
	else
		local ActionTypesByNameEntry = SduiPropUtilitiesModule
		ActionTypesByNameEntry = ActionTypesByNameEntry.generateConditionalPropValue
		ActionTypesByNameEntry = ActionTypesByNameEntry(p2, p3, p5, p6, p4, buildActionProp, nil, nil, if p7 then p7.optionNested else nil, p8)
		
		return ActionTypesByNameEntry, PropResultCategory.PropSignal, nil
	end
end

return buildActionProp