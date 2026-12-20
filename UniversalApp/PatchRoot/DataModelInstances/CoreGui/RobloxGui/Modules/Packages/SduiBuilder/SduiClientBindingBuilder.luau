local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local SignalsModule = require(SduiBuilder.Parent.Signals)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local BuildDataBindingSourcesForTemplateModule = require(SduiBuilder.buildDataBindingSourcesForTemplate)
local BuildAnalyticsContextForClientBindingModule = require(SduiBuilder.buildAnalyticsContextForClientBinding)
local ProtoVariableMapperModule = require(SduiBuilder.ProtoVariableMapper)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local GetCompiledTemplateModule = require(SduiBuilder.getCompiledTemplate)
local SduiInstanceConfigModule = require(SduiBuilder.SduiInstanceConfig)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local Frozen = table.freeze({})

local function buildProp(IsComponentFiltered, Computed, InputData, p1, AnalyticsContext, p2, PlaceholderPropName, p3, p4)
	-- upvalues: buildProp (copy)
	if IsComponentFiltered.oneof_prop and IsComponentFiltered.oneof_prop.value then
		local v1 = p2
		local PropBuilder = IsComponentFiltered.prop_builder
		
		if PropBuilder ~= nil then
			v1 = PropBuilder
		end
		return buildProp(IsComponentFiltered.oneof_prop.value, Computed, InputData, p1, AnalyticsContext, v1, PlaceholderPropName, p3, p4)
	else
		if typeof(IsComponentFiltered) == "table" and IsComponentFiltered.descriptor == nil then
			return p1.getPropBuilder("ContainerProp")("literal", IsComponentFiltered, Computed, InputData, p1, AnalyticsContext, nil, nil, p3, p4)
		end
		local Type = IsComponentFiltered and (IsComponentFiltered.kind and IsComponentFiltered.kind.type)
		
		if Type == nil then
			error("No propDefinitionType provided")
		end
		if IsComponentFiltered.descriptor == nil then
			error(`No propDefinitionType descriptor provided for {Type}`)
		end
		local Name = IsComponentFiltered.descriptor.name
		local v2 = p2 ~= nil
		local CurrentComponentType = p1.currentComponentType
		local GetPropBuilderOverrideFunction = p1.getPropBuilderOverride
		local PropBuilderOverride = if v2 or GetPropBuilderOverrideFunction == nil or PlaceholderPropName == nil or CurrentComponentType == nil then nil else GetPropBuilderOverrideFunction(CurrentComponentType, PlaceholderPropName)
		local PropBuilderOverride1 = if v2 then p2 else PropBuilderOverride or Name
		p1.currentParserName = PropBuilderOverride1
		local PropBuilder = p1.getPropBuilder(PropBuilderOverride1, v2)
		local Value = IsComponentFiltered.kind and IsComponentFiltered.kind.value
		
		if Value == nil then
			error(`No propDefinitionValue provided for {Type}`)
		end
		if p3 == nil then
			local PropBuilderResult1, PropBuilderResult2_1, PropBuilderResult3_1 = PropBuilder(Type, Value, Computed, InputData, p1, AnalyticsContext)
			
			return PropBuilderResult1, PropBuilderResult2_1, PropBuilderResult3_1
		else
			local PropBuilderResult, PropBuilderResult2, PropBuilderResult3 = PropBuilder(Type, Value, Computed, InputData, p1, AnalyticsContext, nil, nil, p3, p4)
			
			return PropBuilderResult, PropBuilderResult2, PropBuilderResult3
		end
	end
end

local function buildPropTable(Pending, p5, p6, p7, p8, Nested, p9)
	-- upvalues: ProtoVariableMapperModule (copy), buildProp (copy), PropResultCategory (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	local t = {}
	
	if Pending == nil then
		error("Attempt to buildPropTable with nil")
	end
	local CurrentComponentType = p7.currentComponentType
	local v3 = nil
	local v4 = nil
	local v5 = nil
	
	for i, Value in Pending do
		local MapPropNameResult = ProtoVariableMapperModule.mapPropName(i)
		local Success, Result = pcall(function()
			-- upvalues: buildProp (upval), Value (copy), p5 (copy), p6 (copy), p7 (copy), p8 (copy), MapPropNameResult (copy), Nested (copy), p9 (copy), PropResultCategory (upval), v3 (ref), v4 (ref), v5 (ref), t (copy), CurrentComponentType (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
			local Prop, Prop2, Prop3 = buildProp(Value, p5, p6, p7, p8, nil, if type(MapPropNameResult) == "string" then MapPropNameResult else nil, if Nested then Nested[MapPropNameResult] else nil, p9)
			
			if Prop2 == PropResultCategory.PropSignal then
				local V36 = v3 or {}
				v3 = V36
				V36[MapPropNameResult] = Prop
				
				return
			end
			if Prop2 == PropResultCategory.NestedComponentConfig then
				local V37 = v4 or {}
				v4 = V37
				V37[MapPropNameResult] = Prop
				
				return
			end
			if Prop2 == PropResultCategory.NestedComponentConfigListPropSignal then
				local V36 = v3 or {}
				v3 = V36
				V36[MapPropNameResult] = Prop
				local V38 = v5 or {}
				v5 = V38
				V38[MapPropNameResult] = true
				
				return
			end
			if Prop2 == PropResultCategory.Failed then
				t[MapPropNameResult] = Prop
				local config = {
					message = `ClientBinding - failed to build prop {MapPropNameResult}: {Prop}, {Prop3}`,
					propName = `{MapPropNameResult}`,
					name = p7.debugName,
					componentType = CurrentComponentType,
					parserName = Value.descriptor.name,
					value = Value
				}
				AddSduiErrorContextFieldsModule(config, p7.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p7.appPage)
				
				return
			end
			if Prop2 == PropResultCategory.Literal then
				t[MapPropNameResult] = Prop
				
				return
			else
				local config = {
					message = `ClientBinding - unexpected propResultCategory: {Prop2}. {MapPropNameResult}: {Prop}, {Prop3}`,
					propName = `{MapPropNameResult}`,
					name = p7.debugName,
					componentType = CurrentComponentType,
					parserName = Value.descriptor.name,
					value = Value
				}
				AddSduiErrorContextFieldsModule(config, p7.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p7.appPage)
				t[MapPropNameResult] = Prop
			end
		end)
		
		if not Success then
			local config = {
				message = `ClientBinding - failed to build prop {MapPropNameResult}: {Result}. {Result}`,
				propName = `{MapPropNameResult}`,
				name = p7.debugName,
				componentType = CurrentComponentType,
				parserName = Value.descriptor.name,
				value = Value
			}
			AddSduiErrorContextFieldsModule(config, p7.errorContext)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p7.appPage)
		end
	end
	return t, v3, v4, v5
end

local function noBindingSources(_)
	-- upvalues: Frozen (copy)
	return Frozen
end

local function instantiatePropTable(Analytics, p10, Computed, InputData, p11, AnalyticsContext, p12)
	-- upvalues: SduiInstanceConfigModule (copy), buildPropTable (copy)
	SduiInstanceConfigModule.reportFailures(Analytics.failures, p11)
	local ApplyInstanceValuesResult = SduiInstanceConfigModule.applyInstanceValues(p10, Analytics, Analytics.literals)
	
	if Analytics.lastParserName ~= nil then
		p11.currentParserName = Analytics.lastParserName
	end
	local Pending = Analytics.pending
	
	if Pending == nil then
		return ApplyInstanceValuesResult, if p12 then nil else SduiInstanceConfigModule.createPropResolvers(p10, Analytics, nil), nil, nil
	end
	local PropTable, PropTable2, PropTable3, PropTable4 = buildPropTable(Pending, Computed, InputData, p11, AnalyticsContext, Analytics.nested, p10)
	
	if next(PropTable) ~= nil then
		if next(ApplyInstanceValuesResult) == nil then
			ApplyInstanceValuesResult = PropTable
		else
			local Copy = table.clone(ApplyInstanceValuesResult)
			
			for i, value in PropTable do
				Copy[i] = value
			end
			ApplyInstanceValuesResult = Copy
		end
	end
	return ApplyInstanceValuesResult, if p12 then PropTable2 else SduiInstanceConfigModule.createPropResolvers(p10, Analytics, PropTable2), PropTable3, PropTable4
end

local function reportFilterFailure(Message, IsComponentFiltered, p13, ComponentType)
	-- upvalues: SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	local config = {
		message = `Failed to build is_component_filtered prop: {Message}`,
		name = p13.debugName,
		componentType = ComponentType,
		value = SduiParseHelpersModule.stringifyValue(IsComponentFiltered)
	}
	AddSduiErrorContextFieldsModule(config, p13.errorContext)
	SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p13.appPage)
end

return {
	buildPropTable = buildPropTable,
	instantiatePropTable = instantiatePropTable,
	buildProp = buildProp,
	buildConfigForComponent = function(Template, Callback, ParentBuilder, p13, _, p14, p15, RobloxComponent, p16)
		-- upvalues: GetCompiledTemplateModule (copy), SduiInstanceConfigModule (copy), noBindingSources (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), SignalsModule (copy), BuildDataBindingSourcesForTemplateModule (copy), SduiParseHelpersModule (copy), instantiatePropTable (copy), BuildAnalyticsContextForClientBindingModule (copy), reportFilterFailure (copy), buildProp (copy), PropResultCategory (copy)
		if not Template or not next(Template) then
			error("Attempt to buildConfigForComponent with nil template")
		end
		local Value = Template.kind.value
		local CompiledTemplateModule = GetCompiledTemplateModule(Template, ParentBuilder)
		local ComponentTypeFailure = CompiledTemplateModule.componentTypeFailure
		
		if ComponentTypeFailure ~= nil then
			error(ComponentTypeFailure)
		end
		local ComponentType = CompiledTemplateModule.componentType
		local P33 = p15 or {}
		setmetatable(P33, SduiInstanceConfigModule.configMetatable)
		P33.identifier = if p16 == "" then nil else p16
		P33.parentBuilder = ParentBuilder
		P33.hostBuilderConfig = ParentBuilder.hostBuilderConfig or ParentBuilder
		P33.template = Template
		P33.robloxComponent = RobloxComponent
		local HostBuilderConfig = P33.hostBuilderConfig
		P33.templateId = if RobloxComponent then HostBuilderConfig.getTemplateIdForRCT and HostBuilderConfig.getTemplateIdForRCT(RobloxComponent) else SduiInstanceConfigModule.inheritedTemplateId(ParentBuilder)
		P33.componentType = ComponentType
		P33.currentParserName = ParentBuilder.currentParserName
		local P = P33
		local Computed = nil
		local HydrationDataSpecification = CompiledTemplateModule.hydrationDataSpecification
		
		if p14 == nil then
			if HydrationDataSpecification == nil then
				Computed = noBindingSources
			else
				local function onMissingSource(p17)
					-- upvalues: P (ref), ComponentType (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
					local config = {
						name = P.debugName,
						componentType = ComponentType,
						message = `No hydration source for contentType {p17}`
					}
					AddSduiErrorContextFieldsModule(config, P.errorContext)
					SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToFindBindingSource, config, P.appPage)
				end
				
				Computed = SignalsModule.createComputed(function(p18)
					-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), Callback (copy), HydrationDataSpecification (copy), onMissingSource (copy), P (ref), ComponentType (copy), SduiParseHelpersModule (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
					local Success, Result = pcall(function()
						-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), Callback (upval), p18 (copy), HydrationDataSpecification (upval), onMissingSource (upval)
						return BuildDataBindingSourcesForTemplateModule(Callback(p18), HydrationDataSpecification, onMissingSource)
					end)
					
					if Success then
						return Result
					else
						local config = {
							name = P.debugName,
							componentType = ComponentType,
							message = SduiParseHelpersModule.stringifyValue(Result)
						}
						AddSduiErrorContextFieldsModule(config, P.errorContext)
						SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToBuildBindingSources, config, P.appPage)
						
						return {}
					end
				end)
			end
		else
			Computed = p14
		end
		P33.__processed = true
		P33.__isClientBinding = true
		P33.compiled = CompiledTemplateModule
		P33.inputData = Callback
		P33.dataBindingSources = Computed
		local v6 = nil
		local v7 = nil
		
		if CompiledTemplateModule.analytics then
			v6, v71 = instantiatePropTable(CompiledTemplateModule.analytics, P33, Computed, Callback, P, nil, true)
		end
		local AnalyticsContextForClientBindingModule = BuildAnalyticsContextForClientBindingModule(v6, v7, p13, P, if CompiledTemplateModule.analytics and CompiledTemplateModule.analytics.descriptors then P33 else nil)
		P33.analyticsContext = AnalyticsContextForClientBindingModule
		
		if CompiledTemplateModule.props then
			local InstantiatePropTableResult2, InstantiatePropTableResult3, InstantiatePropTableResult4
			P33.props, InstantiatePropTableResult2, InstantiatePropTableResult3, InstantiatePropTableResult4 = instantiatePropTable(CompiledTemplateModule.props, P33, Computed, Callback, P, AnalyticsContextForClientBindingModule, true)
			
			if InstantiatePropTableResult2 ~= nil and next(InstantiatePropTableResult2) then
				P33.propSignals = InstantiatePropTableResult2
			end
			if InstantiatePropTableResult3 ~= nil and next(InstantiatePropTableResult3) then
				P33.nestedComponentConfigs = InstantiatePropTableResult3
			end
			if InstantiatePropTableResult4 ~= nil and next(InstantiatePropTableResult4) then
				P33.nestedComponentConfigListPropSignalNames = InstantiatePropTableResult4
			end
		end
		if Value.shared and Value.shared.is_component_filtered then
			local IsComponentFiltered = Value.shared.is_component_filtered
			local ComponentFilter = CompiledTemplateModule.componentFilter
			
			if ComponentFilter == nil or ComponentFilter.pending ~= nil or ComponentFilter.instanceValues ~= nil then
				local Success, Result, Result3, Result4 = pcall(function()
					-- upvalues: buildProp (upval), IsComponentFiltered (copy), Computed (ref), Callback (copy), P (ref), AnalyticsContextForClientBindingModule (copy)
					return buildProp(IsComponentFiltered, Computed, Callback, P, AnalyticsContextForClientBindingModule)
				end)
				
				if Success and not Result4 and Result3 ~= PropResultCategory.Failed then
					if Result3 == PropResultCategory.PropSignal then
						P33.componentFilterSignal = Result
					elseif Result3 == PropResultCategory.Literal then
						function P33.componentFilterSignal()
							-- upvalues: Result (copy)
							return { data = Result }
						end
					end
				else
					reportFilterFailure(if Result4 then SduiParseHelpersModule.stringifyValue(Result4) else SduiParseHelpersModule.stringifyValue(Result), IsComponentFiltered, P, ComponentType)
				end
			else
				local Failure = if ComponentFilter.failures then ComponentFilter.failures[1] else nil
				
				if Failure == nil then
					if ComponentFilter.lastParserName ~= nil then
						P.currentParserName = ComponentFilter.lastParserName
					end
				else
					reportFilterFailure(Failure.message, IsComponentFiltered, P, ComponentType)
				end
			end
		end
		return P33
	end,
	isPlaceholderTemplate = function(Template, Callback, HostBuilderConfig, p17, DataBindingSources): boolean
		-- upvalues: GetCompiledTemplateModule (copy), BuildDataBindingSourcesForTemplateModule (copy), SduiInstanceConfigModule (copy), ProtoVariableMapperModule (copy), buildProp (copy), PropResultCategory (copy)
		if HostBuilderConfig.getPlaceholderRule == nil then
			return false
		else
			local Success, Result = pcall(function(): boolean
				-- upvalues: GetCompiledTemplateModule (upval), Template (copy), HostBuilderConfig (copy), DataBindingSources (copy), BuildDataBindingSourcesForTemplateModule (upval), Callback (copy), SduiInstanceConfigModule (upval), ProtoVariableMapperModule (upval), buildProp (upval), p17 (copy), PropResultCategory (upval)
				local CompiledTemplateModule = GetCompiledTemplateModule(Template, HostBuilderConfig)
				local Placeholder = CompiledTemplateModule.placeholder
				
				if Placeholder == nil then
					return false
				end
				if Placeholder.always then
					return true
				end
				local PlaceholderProp = Placeholder.placeholderProp
				local PlaceholderPropName = Placeholder.placeholderPropName
				
				if PlaceholderProp == nil or PlaceholderPropName == nil then
					return false
				end
				if PlaceholderProp.failures ~= nil then
					return false
				end
				local Descriptor = if PlaceholderProp.descriptors then PlaceholderProp.descriptors[PlaceholderPropName] else nil
				
				if PlaceholderProp.pending == nil and PlaceholderProp.instanceValues == nil and Descriptor == nil then
					return PlaceholderProp.literals[PlaceholderPropName] == true
				end
				local Value = Template.kind.value
				local DataBindingSources1: () -> any = DataBindingSources
				
				if DataBindingSources1 == nil then
					local DataBindingSourcesForTemplateModule = BuildDataBindingSourcesForTemplateModule(Callback(false), CompiledTemplateModule.hydrationDataSpecification or {})
					
					DataBindingSources1 = function()
						-- upvalues: DataBindingSourcesForTemplateModule (copy)
						return DataBindingSourcesForTemplateModule
					end
				end
				local self = setmetatable({
					hostBuilderConfig = HostBuilderConfig,
					parentBuilder = HostBuilderConfig,
					componentType = CompiledTemplateModule.componentType,
					template = Template,
					templateId = SduiInstanceConfigModule.inheritedTemplateId(HostBuilderConfig)
				}, SduiInstanceConfigModule.configMetatable)
				local DataFunction = nil
				
				if PlaceholderProp.pending == nil and PlaceholderProp.instanceValues == nil then
					self.compiled = CompiledTemplateModule
					self.inputData = Callback
					self.dataBindingSources = DataBindingSources1
					DataFunction = SduiInstanceConfigModule.resolve(self, Descriptor, false).data
				else
					local v8 = nil
					local Props = Value.props or {}
					for i, prop in Props do
						if ProtoVariableMapperModule.mapPropName(i) == PlaceholderPropName then
							v8 = prop
						end
					end
					local Prop2
					DataFunction, Prop2 = buildProp(v8, DataBindingSources1, Callback, self, p17, nil, PlaceholderPropName)
					
					if Prop2 == PropResultCategory.PropSignal then
						DataFunction = DataFunction(false).data
					end
				end
				return DataFunction == true
			end)
			
			return Success and Result == true
		end
	end
}