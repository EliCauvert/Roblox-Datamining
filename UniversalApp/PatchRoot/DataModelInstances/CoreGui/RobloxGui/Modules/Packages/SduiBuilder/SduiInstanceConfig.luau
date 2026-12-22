local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local TokenLiteralModule = require(SduiBuilder.PropBuilder.tokenLiteral)
local ApplyFormatArgumentFormatterFunction = require(SduiBuilder.PropBuilder.applyFormatArgumentFormatter).applyFormatArgumentFormatter
local GetStoreModule = require(Parent.DesignTokens.getStore)
local TryGetPathFromDataModule = require(Parent.Data.tryGetPathFromData)
local CompileTemplateModule = require(SduiBuilder.compileTemplate)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local FilterKey = CompileTemplateModule.filterKey
local t = {}
local Frozen = table.freeze({ status = DataStatus.Failed })

local function createErrorContext(p1)
	local ParentBuilder = p1.parentBuilder
	local ErrorContext = ParentBuilder.errorContext
	local FullName = if ErrorContext then ErrorContext.fullName else ParentBuilder.appPage
	local RctPath = if ErrorContext then ErrorContext.rctPath else nil
	local RobloxComponent = p1.robloxComponent
	local Identifier = p1.identifier
	local RobloxComponent1 = RobloxComponent or (p1.componentType or p1.template.kind.type)
	
	return {
		fullName = if Identifier then `{FullName}.{RobloxComponent1}[{Identifier}]` else `{FullName}.{RobloxComponent1}`,
		rctPath = if RobloxComponent then if RctPath then `{RctPath}.{RobloxComponent}` else RobloxComponent else RctPath,
		templateId = p1.templateId
	}
end

local ConfigMetatable = {
	__index = function(p1, p2)
		-- upvalues: t (copy), createErrorContext (copy)
		local Entry = t[p2]
		
		if Entry ~= nil then
			return Entry
		elseif p2 == "hostBuilderConfig" or p2 == "parentBuilder" then
			return nil
		elseif p2 == "analyticsData" then
			local AnalyticsContext = p1.analyticsContext
			
			return AnalyticsContext and AnalyticsContext.analyticsData
		elseif p2 == "errorContext" then
			return if p1.parentBuilder then createErrorContext(p1) else nil
		elseif p2 == "currentComponentType" then
			return p1.componentType
		elseif p2 == "readsTokens" then
			local Compiled = p1.compiled
			
			return Compiled ~= nil and (Compiled.props ~= nil and Compiled.props.readsTokens == true)
		elseif p2 == "hasBindings" or p2 == "resolvedPropNames" then
			local Compiled = p1.compiled
			
			return if Compiled == nil then nil elseif p2 == "hasBindings" then Compiled.hasBindings elseif Compiled.props then Compiled.props.names else nil
		else
			local HostBuilderConfig = p1.hostBuilderConfig
			
			return if HostBuilderConfig == nil then nil else HostBuilderConfig[p2]
		end
	end
}

local function inheritedTemplateId(p1)
	if p1.hostBuilderConfig == nil then
		local ErrorContext = p1.errorContext
		
		return if ErrorContext then ErrorContext.templateId else nil
	else
		return p1.templateId
	end
end

local function reportPropFailure(p1, p2, Message, p3)
	-- upvalues: AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	local config = {
		message = `ClientBinding - failed to build prop {p2.propName}: {Message}{p3 or `. {Message}`}`,
		propName = `{p2.propName}`,
		name = p1.debugName,
		componentType = p1.currentComponentType,
		parserName = p2.definition.descriptor.name,
		value = p2.definition
	}
	AddSduiErrorContextFieldsModule(config, p1)
	SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p1.appPage)
end

local function resolveBinding(p1, p2, Segments, Path, Parser, ParserName)
	-- upvalues: SduiPropUtilitiesModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), Frozen (copy)
	local Success, Result, Result3 = pcall(SduiPropUtilitiesModule.resolveBindingPathValue, p2, Segments, p1.dataBindingSources, p1.inputData, Parser, nil, p1)
	
	if Success then
		return { data = Result, status = Result3 }
	else
		local config = {
			value = Path,
			message = SduiParseHelpersModule.stringifyValue(Result),
			name = p1.debugName,
			componentType = p1.compiled.componentType,
			parserName = ParserName
		}
		AddSduiErrorContextFieldsModule(config, p1)
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToComputeDynamicBinding, config, p1.appPage)
		
		return Frozen
	end
end

local function resolveToken(p1, p2, p3, p4)
	-- upvalues: GetStoreModule (copy), TryGetPathFromDataModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), Frozen (copy), DataStatus (copy)
	local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(p4 or GetStoreModule().getTokens(p3), p2.segments)
	
	if TryGetPathFromDataModuleResult then
		return {
			data = if p2.parser then p2.parser(TryGetPathFromDataModuleResult2) else TryGetPathFromDataModuleResult2,
			status = DataStatus.Ready
		}
	else
		local config = {
			message = `Could not find token with tokenPath {p2.path}`,
			name = p1.debugName,
			componentType = p1.compiled.componentType,
			parserName = p2.parserName
		}
		AddSduiErrorContextFieldsModule(config, p1)
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.TokenBindingFailed, config, p1.appPage)
		
		return Frozen
	end
end

local function resolveFormat(p1, p2, p3)
	-- upvalues: reportPropFailure (copy), Frozen (copy), SduiPropUtilitiesModule (copy), ApplyFormatArgumentFormatterFunction (copy), resolveBinding (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	local Format = p2.format
	local Str = Format.str
	
	if (not Str or Str == "") and Format.translation then
		Str = p1.resolveLocalizedLiteral(Format.translation, p1)
	end
	if not Str or Str == "" then
		reportPropFailure(p1, p2, "No format string for prop")
		
		return Frozen
	end
	if not Format.args then
		reportPropFailure(p1, p2, `No args found for format. If no args needed, use literal. {Str}`)
		
		return Frozen
	end
	local SubstituteFormatArgumentFunction = SduiPropUtilitiesModule.substituteFormatArgument
	
	for _, formatLiteral in p2.formatLiterals do
		if not formatLiteral.formatter then
			Str = SubstituteFormatArgumentFunction(Str, formatLiteral.name, (tostring(formatLiteral.value)))
			continue
		end
		local ApplyFormatArgumentFormatterResult = ApplyFormatArgumentFormatterFunction(formatLiteral.value, formatLiteral.formatter, p1.appPage, p1)
		
		if ApplyFormatArgumentFormatterResult == nil then
			return Frozen
		end
		Str = SubstituteFormatArgumentFunction(Str, formatLiteral.name, ApplyFormatArgumentFormatterResult)
	end
	local Data = Str
	local ResolveBindingResult = nil
	
	for _, formatBinding in p2.formatBindings do
		ResolveBindingResult = resolveBinding(p1, p3, formatBinding.segments, formatBinding.path, nil, p2.parserName)
		local Data1 = ResolveBindingResult.data
		
		if Data1 == nil then
			return { status = ResolveBindingResult.status }
		end
		if formatBinding.formatter then
			local ApplyFormatArgumentFormatterResult = ApplyFormatArgumentFormatterFunction(Data1, formatBinding.formatter, p1.appPage, p1)
			
			if ApplyFormatArgumentFormatterResult == nil then
				return Frozen
			end
			Data = SubstituteFormatArgumentFunction(Data, formatBinding.name, ApplyFormatArgumentFormatterResult)
		else
			Data = SubstituteFormatArgumentFunction(Data, formatBinding.name, (tostring(Data1)))
		end
	end
	local ParserFunction = p2.parser
	
	if not ParserFunction then
		return { data = Data }
	end
	local Success, Result = pcall(function()
		-- upvalues: ParserFunction (copy), Data (ref)
		return ParserFunction(Data)
	end)
	
	if Success then
		return { data = Result }
	else
		local config = {
			value = Data,
			message = `Parser in formatString for str {Str}`,
			name = p1.debugName,
			componentType = p1.compiled.componentType,
			parserName = p2.parserName
		}
		AddSduiErrorContextFieldsModule(config, p1)
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p1.appPage)
		
		return Frozen
	end
end

local function resolveConditional(p4, p5, p6)
	-- upvalues: SduiPropUtilitiesModule (copy), PropResultCategory (copy), DataStatus (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), Frozen (copy)
	local Success, Result, Result3 = pcall(function()
		-- upvalues: SduiPropUtilitiesModule (upval), p6 (copy), p5 (copy), p4 (copy), p4 (copy), PropResultCategory (upval), DataStatus (upval)
		local SelectConditionalOptionResult, SelectConditionalOptionResult2 = SduiPropUtilitiesModule.selectConditionalOption(p6, p5.options, p4.dataBindingSources, p4, p4.inputData)
		
		if SelectConditionalOptionResult == nil then
			return nil, SelectConditionalOptionResult2
		end
		local DataFunction, Er2 = p5.builder(SelectConditionalOptionResult and (SelectConditionalOptionResult.kind and SelectConditionalOptionResult.kind.type), SelectConditionalOptionResult and (SelectConditionalOptionResult.kind and SelectConditionalOptionResult.kind.value), p4.dataBindingSources, p4.inputData, p4, p4.analyticsContext, p5.parser)
		
		if Er2 == PropResultCategory.PropSignal then
			local DataResult = DataFunction(p6)
			DataFunction = DataResult.data
			
			if DataResult.status and DataResult.status ~= DataStatus.Ready then
				SelectConditionalOptionResult2 = DataResult.status
			end
		end
		return DataFunction, SelectConditionalOptionResult2
	end)
	
	if Success then
		return { data = Result, status = Result3 }
	else
		local config = {
			message = SduiParseHelpersModule.stringifyValue(Result),
			name = p4.debugName,
			componentType = p4.compiled.componentType,
			parserName = p5.parserName
		}
		AddSduiErrorContextFieldsModule(config, p4)
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToEvaluateConditionalProp, config, p4.appPage)
		
		return Frozen
	end
end

local function applyInstanceValues(p4, p5, Tbl)
	-- upvalues: reportPropFailure (copy), TokenLiteralModule (copy), GetStoreModule (copy), SduiParseHelpersModule (copy)
	local InstanceValues = p5.instanceValues
	
	if InstanceValues == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	
	for _, instanceValue in InstanceValues do
		if instanceValue.kind == "translation" then
			local ResolveLocalizedLiteralResult = p4.resolveLocalizedLiteral(instanceValue.translation, p4)
			
			if ResolveLocalizedLiteralResult == nil then
				reportPropFailure(p4, instanceValue, "nil", ", nil")
				continue
			else
				local ParserFunction = instanceValue.parser
				Copy[instanceValue.propName] = if ParserFunction then ParserFunction(ResolveLocalizedLiteralResult) else ResolveLocalizedLiteralResult
				continue
			end
		else
			local TokenLiteral = instanceValue.tokenLiteral
			local Success, Result = pcall(function()
				-- upvalues: TokenLiteralModule (upval), TokenLiteral (copy), GetStoreModule (upval)
				return TokenLiteralModule.resolve(TokenLiteral, if TokenLiteral.needsTokens then GetStoreModule().getTokens(nil) else nil)
			end)
			
			if not Success then
				reportPropFailure(p4, instanceValue, SduiParseHelpersModule.stringifyValue(Result))
				continue
			else
				Copy[instanceValue.propName] = Result
				continue
			end
		end
	end
	return Copy
end

local function resolve(p6, Descriptor, p7, p8)
	-- upvalues: resolveBinding (copy), resolveToken (copy), resolveFormat (copy), resolveConditional (copy)
	local Kind = Descriptor.kind
	
	return if Kind == "binding_path" then resolveBinding(p6, p7, Descriptor.segments, Descriptor.path, Descriptor.parser, Descriptor.parserName) elseif Kind == "token" then resolveToken(p6, Descriptor, p7, p8) elseif Kind == "format" then resolveFormat(p6, Descriptor, p7) else resolveConditional(p6, Descriptor, p7)
end

function t.read(p6, p7, p8, p9)
	-- upvalues: resolve (copy)
	local Props = p6.compiled.props
	local Descriptor = Props and (Props.descriptors and Props.descriptors[p7])
	
	return if Descriptor == nil then nil else resolve(p6, Descriptor, p8, p9)
end

function t.readTokens(p6, p7)
	-- upvalues: GetStoreModule (copy)
	local Props = p6.compiled.props
	
	return if Props == nil or not Props.readsTokens then nil else GetStoreModule().getTokens(p7)
end

function t.readAnalytics(p6, p7, p8)
	-- upvalues: resolve (copy)
	local Analytics = p6.compiled.analytics
	local Descriptor = Analytics and (Analytics.descriptors and Analytics.descriptors[p7])
	
	return if Descriptor == nil then nil else resolve(p6, Descriptor, p8)
end

function t.isFiltered(p6, p7): boolean
	-- upvalues: FilterKey (copy), resolve (copy)
	local ComponentFilter = p6.compiled.componentFilter
	local Descriptor = ComponentFilter and (ComponentFilter.descriptors and ComponentFilter.descriptors[FilterKey])
	
	if Descriptor ~= nil then
		return resolve(p6, Descriptor, p7).data == true
	end
	local Literal = if ComponentFilter and ComponentFilter.pending == nil then ComponentFilter.literals[FilterKey] else nil
	
	if Literal == nil then
		local ComponentFilterSignalFunction = p6.componentFilterSignal
		
		return ComponentFilterSignalFunction ~= nil and ComponentFilterSignalFunction(p7).data == true
	else
		return Literal == true
	end
end

return {
	configMetatable = ConfigMetatable,
	read = t.read,
	readAnalytics = t.readAnalytics,
	resolve = resolve,
	applyInstanceValues = applyInstanceValues,
	createPropResolvers = function(p6, p7, p8)
		-- upvalues: resolve (copy)
		local Descriptors = p7.descriptors
		
		if Descriptors == nil then
			return p8
		end
		local P43 = p8 or {}
		for i, descriptor in Descriptors do
			P43[i] = function(p9)
				-- upvalues: resolve (upval), p6 (copy), descriptor (copy)
				return (resolve(p6, descriptor, p9 or false))
			end
		end
		return P43
	end,
	reportFailures = function(List, p9)
		-- upvalues: AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
		if List == nil then return end
		for _, value in List do
			local config = {
				message = `ClientBinding - failed to build prop {value.propName}: {value.message}. {value.message}`,
				propName = `{value.propName}`,
				name = p9.debugName,
				componentType = p9.currentComponentType,
				parserName = value.parserName,
				value = value.definition
			}
			AddSduiErrorContextFieldsModule(config, p9)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p9.appPage)
		end
	end,
	inheritedTemplateId = inheritedTemplateId
}