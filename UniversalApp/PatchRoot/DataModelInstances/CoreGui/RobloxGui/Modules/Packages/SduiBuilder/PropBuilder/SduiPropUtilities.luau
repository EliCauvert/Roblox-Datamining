local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local CryoModule = require(Parent.Cryo)
local SduiDataBinderModule = require(SduiBuilder.SduiDataBinder)
local TryGetPathFromDataModule = require(Parent.Data.tryGetPathFromData)
local SplitDottedPathModule = require(SduiBuilder.splitDottedPath)
local BuildDataBindingSourcesForTemplateModule = require(SduiBuilder.buildDataBindingSourcesForTemplate)
local SduiClientBindingTypesModule = require(SduiBuilder.SduiClientBindingTypes)
local SduiDataBindingContentTypeModule = require(SduiBuilder.Generated.SduiDataBindingContentType)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local SduiParsersModule = require(SduiBuilder.SduiParsers)
local ApplyFormatArgumentFormatterModule = require(SduiBuilder.PropBuilder.applyFormatArgumentFormatter)
local CreateLoggerModule = require(Parent.Host.createLogger)
local RepeatedEntriesModule = require(SduiBuilder.PropBuilder.repeatedEntries)
local SduiBuilder1 = CreateLoggerModule("SduiBuilder")
local PropResultCategory = SduiClientBindingTypesModule.PropResultCategory
local ApplyFormatArgumentFormatterFunction = ApplyFormatArgumentFormatterModule.applyFormatArgumentFormatter
local Frozen = table.freeze({})
local Frozen1 = table.freeze({ status = DataStatus.Failed })

local function resolveHydrationBinding(Entry, p1, p2, p3)
	-- upvalues: SduiDataBindingContentTypeModule (copy), SduiDataBinderModule (copy)
	local Joined = table.concat(Entry, ".")
	local Entry1 = Entry[1]
	local v1 = p1 and p1[Entry1]
	
	if v1 == nil then
		if SduiDataBindingContentTypeModule[Entry1] ~= nil then
			error(`Could not find data bindingSource for key {Entry1}, bindingPath: {Joined}`)
		end
		return nil, nil
	else
		if v1.skipped then
			return nil, nil
		end
		local ContentType = v1.contentType
		local Id = v1.id
		
		if #Entry < 2 then
			error(`Unsupported path for contentType {ContentType}, bindingPath: {Joined}`)
		end
		local FieldValue, FieldValue2 = SduiDataBinderModule.getFieldValue(ContentType, Entry, Id, p2, v1.fetchIfMissing or p3)
		
		return FieldValue, FieldValue2
	end
end

local function resolveBindingPathValue(p4, Entry, Callback2, Callback, Callback1, p5, p6)
	-- upvalues: TryGetPathFromDataModule (copy), SduiDataBinderModule (copy), resolveHydrationBinding (copy)
	local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(Callback(p4), Entry)
	
	if TryGetPathFromDataModuleResult and TryGetPathFromDataModuleResult2 ~= nil then
		return if Callback1 then Callback1(TryGetPathFromDataModuleResult2, p4) else TryGetPathFromDataModuleResult2
	end
	local Entry1 = Entry and Entry[1]
	
	if SduiDataBinderModule.isClientContentType(Entry1) then
		local FieldValueForClientContentType = SduiDataBinderModule.getFieldValueForClientContentType(Entry1, Entry, p4, p6)
		
		return if Callback1 and FieldValueForClientContentType ~= nil then Callback1(FieldValueForClientContentType, p4) else FieldValueForClientContentType
	end
	local ResolveHydrationBindingResult, ResolveHydrationBindingResult2 = resolveHydrationBinding(Entry, Callback2(p4), p4, p5)
	
	if Callback1 and ResolveHydrationBindingResult ~= nil then
		ResolveHydrationBindingResult = Callback1(ResolveHydrationBindingResult, p4)
	end
	return ResolveHydrationBindingResult, ResolveHydrationBindingResult2
end

local function generateDynamicBindingPropValue(Value, p4, p5, p6, p7, p8, p9)
	-- upvalues: SplitDottedPathModule (copy), resolveBindingPathValue (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), Frozen1 (copy)
	local CurrentComponentType = p5.currentComponentType
	local CurrentParserName = p5.currentParserName
	local P13 = p9 or SplitDottedPathModule(Value)
	
	if not P13 or #P13 == 0 then
		error(`Invalid bindingPath: {Value}`)
	end
	return function(p10)
		-- upvalues: resolveBindingPathValue (upval), P13 (copy), p4 (copy), p6 (copy), p7 (copy), p8 (copy), p5 (copy), Value (copy), SduiParseHelpersModule (upval), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), Frozen1 (upval)
		local P14 = p10 or false
		local Success, Result, Result3 = pcall(function()
			-- upvalues: resolveBindingPathValue (upval), P14 (copy), P13 (upval), p4 (upval), p6 (upval), p7 (upval), p8 (upval), p5 (upval)
			local ResolveBindingPathValueResult, ResolveBindingPathValueResult2 = resolveBindingPathValue(P14, P13, p4, p6, p7, p8, p5)
			
			return ResolveBindingPathValueResult, ResolveBindingPathValueResult2
		end)
		
		if Success then
			return { data = Result, status = Result3 }
		else
			local config = {
				value = Value,
				message = SduiParseHelpersModule.stringifyValue(Result),
				name = p5.debugName,
				componentType = CurrentComponentType,
				parserName = CurrentParserName
			}
			AddSduiErrorContextFieldsModule(config, p5.errorContext)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToComputeDynamicBinding, config, p5.appPage)
			
			return Frozen1
		end
	end
end

local function _(p4)
	return if typeof(p4) == "number" then p4 elseif typeof(p4) == "string" then tonumber(p4) else nil
end

local _ = function(p4, p5, p6)
	local Number = if typeof(p5) == "number" then p5 elseif typeof(p5) == "string" then tonumber(p5) else nil
	local Number1 = if typeof(p6) == "number" then p6 elseif typeof(p6) == "string" then tonumber(p6) else nil
	
	if Number == nil or Number1 == nil then
		error(`{p4} without numbers, {Number}: {typeof(Number)}, {Number1}: {typeof(Number1)}`)
	end
	return Number, Number1
end

local _ = function(List): boolean
	if List == nil then
		return true
	elseif type(List) == "string" then
		return List == ""
	elseif type(List) ~= "table" then
		return false
	else
		for _ in List do
			return false
		end
		return true
	end
end

local function isSame(Number, Number1): boolean
	-- upvalues: SduiParsersModule (copy)
	if Number == Number1 then
		return true
	end
	if Number == nil then
		return false
	end
	local ValueType = typeof(Number1)
	local Number2 = Number
	
	if typeof(Number2) ~= ValueType then
		if ValueType == "string" then
			Number2 = tostring(Number2)
		elseif ValueType == "number" then
			Number2 = if typeof(Number2) == "number" then Number2 elseif typeof(Number2) == "string" then tonumber(Number2) else nil
		elseif ValueType == "boolean" then
			Number2 = SduiParsersModule.parseBooleanProp_(Number2)
		end
	end
	return Number2 == Number1
end

local function contains(List, Number): boolean
	-- upvalues: isSame (copy)
	if typeof(List) ~= "table" or typeof(Number) ~= "string" then
		return false
	end
	if List[Number] ~= nil then
		return true
	end
	for i, value in List do
		if typeof(i) == "number" and isSame(value, Number) then
			return true
		end
	end
	return false
end

local function evaluateContainsCondition(p4, Callback)
	-- upvalues: DataStatus (copy), contains (copy)
	local CallbackResult, CallbackResult2 = Callback(p4.field)
	
	if CallbackResult2 and CallbackResult2 ~= DataStatus.Ready then
		return nil, CallbackResult2
	end
	local Kind = p4.kind
	
	if Kind == nil or Kind.type == nil then
		error("nil target kind in ContainsCondition")
	end
	local v2 = nil
	
	if Kind.type == "string_value" then
		v2 = Kind.value
	elseif Kind.type == "binding_path_value" then
		local CallbackResult2_1
		v2, CallbackResult2_1 = Callback(Kind.value)
		
		if CallbackResult2_1 and CallbackResult2_1 ~= DataStatus.Ready then
			return nil, CallbackResult2_1
		elseif v2 == nil then
			return nil, nil
		end
	else
		error(`Unknown ContainsCondition target kind {Kind.type}`)
	end
	return contains(CallbackResult, v2), nil
end

local function evaluateCondition(p4, Condition, p5, p6, p7)
	-- upvalues: SplitDottedPathModule (copy), resolveBindingPathValue (copy), DataStatus (copy), isSame (copy), evaluateContainsCondition (copy), evaluateCondition (copy)
	if Condition == nil then
		return true, nil
	end
	local Kind = Condition.kind
	
	if Kind == nil or Kind.type == nil then
		error("nil conditionType in condition")
	end
	if Kind.value == nil then
		error("nil conditionValue in condition")
	end
	local function getFieldObject(p8)
		-- upvalues: SplitDottedPathModule (upval), resolveBindingPathValue (upval), p4 (copy), p5 (copy), p7 (copy), p6 (copy)
		local SplitDottedPathModuleResult = SplitDottedPathModule(p8)
		local Success, Result, Result3 = pcall(function()
			-- upvalues: resolveBindingPathValue (upval), p4 (upval), SplitDottedPathModuleResult (copy), p5 (upval), p7 (upval), p6 (upval)
			return resolveBindingPathValue(p4, SplitDottedPathModuleResult, p5, p7, nil, true, p6)
		end)
		
		if Success then
			return Result, Result3
		else
			return nil, Result3
		end
	end
	
	if Kind.type == "comparison" then
		local Value = Kind.value
		local SplitDottedPathModuleResult = SplitDottedPathModule(Value.field)
		local Success, Result, Result3 = pcall(function()
			-- upvalues: resolveBindingPathValue (upval), p4 (copy), SplitDottedPathModuleResult (copy), p5 (copy), p7 (copy), p6 (copy)
			return resolveBindingPathValue(p4, SplitDottedPathModuleResult, p5, p7, nil, true, p6)
		end)
		local Result1 = nil
		local Ready = nil
		
		if Success then
			Result1 = Result
			Ready = Result3
		else
			Result1 = nil
			Ready = Result3
		end
		if Result1 == nil or Ready and Ready ~= DataStatus.Ready then
			return nil, Ready
		end
		local Value1 = Value.kind.value
		local Op = Value.op
		
		if Op == "OP_LT" then
			local Result2 = if typeof(Result1) == "number" then Result1 elseif typeof(Result1) == "string" then tonumber(Result1) else nil
			local Value2 = if typeof(Value1) == "number" then Value1 elseif typeof(Value1) == "string" then tonumber(Value1) else nil
			
			if Result2 == nil or Value2 == nil then
				error(`{Op} without numbers, {Result2}: {typeof(Result2)}, {Value2}: {typeof(Value2)}`)
			end
			return Result2 < Value2, nil
		elseif Op == "OP_LTE" then
			local Result4 = if typeof(Result1) == "number" then Result1 elseif typeof(Result1) == "string" then tonumber(Result1) else nil
			local Value3 = if typeof(Value1) == "number" then Value1 elseif typeof(Value1) == "string" then tonumber(Value1) else nil
			
			if Result4 == nil or Value3 == nil then
				error(`{Op} without numbers, {Result4}: {typeof(Result4)}, {Value3}: {typeof(Value3)}`)
			end
			return Result4 <= Value3, nil
		elseif Op == "OP_GT" then
			local Result5 = if typeof(Result1) == "number" then Result1 elseif typeof(Result1) == "string" then tonumber(Result1) else nil
			local Value4 = if typeof(Value1) == "number" then Value1 elseif typeof(Value1) == "string" then tonumber(Value1) else nil
			
			if Result5 == nil or Value4 == nil then
				error(`{Op} without numbers, {Result5}: {typeof(Result5)}, {Value4}: {typeof(Value4)}`)
			end
			return Value4 < Result5, nil
		elseif Op == "OP_GTE" then
			local Result6 = if typeof(Result1) == "number" then Result1 elseif typeof(Result1) == "string" then tonumber(Result1) else nil
			local Value5 = if typeof(Value1) == "number" then Value1 elseif typeof(Value1) == "string" then tonumber(Value1) else nil
			
			if Result6 == nil or Value5 == nil then
				error(`{Op} without numbers, {Result6}: {typeof(Result6)}, {Value5}: {typeof(Value5)}`)
			end
			return Value5 <= Result6, nil
		else
			if Op == "OP_E" then
				return isSame(Result1, Value1), nil
			end
			if Op == "OP_NE" then
				return not isSame(Result1, Value1), nil
			end
			error(`Unknown operator for comparison {Op}`)
		end
	elseif Kind.type == "is_null" then
		local SplitDottedPathModuleResult1 = SplitDottedPathModule(Kind.value.field)
		local Success1, Result7, Result3_1 = pcall(function()
			-- upvalues: resolveBindingPathValue (upval), p4 (copy), SplitDottedPathModuleResult1 (copy), p5 (copy), p7 (copy), p6 (copy)
			return resolveBindingPathValue(p4, SplitDottedPathModuleResult1, p5, p7, nil, true, p6)
		end)
		local Result8 = nil
		local Ready = nil
		
		if Success1 then
			Result8 = Result7
			Ready = Result3_1
		else
			Result8 = nil
			Ready = Result3_1
		end
		if Ready and Ready ~= DataStatus.Ready then
			return nil, Ready
		else
			return Result8 == nil, nil
		end
	elseif Kind.type == "is_not_null" then
		local SplitDottedPathModuleResult2 = SplitDottedPathModule(Kind.value.field)
		local Success2, Result9, Result3_2 = pcall(function()
			-- upvalues: resolveBindingPathValue (upval), p4 (copy), SplitDottedPathModuleResult2 (copy), p5 (copy), p7 (copy), p6 (copy)
			return resolveBindingPathValue(p4, SplitDottedPathModuleResult2, p5, p7, nil, true, p6)
		end)
		local Ready = nil
		local Result10 = nil
		
		if Success2 then
			Result10 = Result9
			Ready = Result3_2
		else
			Result10 = nil
			Ready = Result3_2
		end
		if Ready and Ready ~= DataStatus.Ready then
			return nil, Ready
		else
			return Result10 ~= nil, nil
		end
	elseif Kind.type == "is_empty" then
		local SplitDottedPathModuleResult3 = SplitDottedPathModule(Kind.value.field)
		local Success3, Result11, Result3_3 = pcall(function()
			-- upvalues: resolveBindingPathValue (upval), p4 (copy), SplitDottedPathModuleResult3 (copy), p5 (copy), p7 (copy), p6 (copy)
			return resolveBindingPathValue(p4, SplitDottedPathModuleResult3, p5, p7, nil, true, p6)
		end)
		local Result12 = nil
		local Ready = nil
		
		if Success3 then
			Result12 = Result11
			Ready = Result3_3
		else
			Result12 = nil
			Ready = Result3_3
		end
		if Ready and Ready ~= DataStatus.Ready then
			return nil, Ready
		end
		local Flag = nil
		if Result12 == nil then
			Flag = true
		elseif type(Result12) == "string" then
			Flag = Result12 == ""
		elseif type(Result12) == "table" then
			Flag = true
			
			for _ in Result12 do
				Flag = false
				break
			end
		else
			Flag = false
		end
		return Flag, nil
	elseif Kind.type == "is_not_empty" then
		local SplitDottedPathModuleResult4 = SplitDottedPathModule(Kind.value.field)
		local Success4, Result13, Result3_4 = pcall(function()
			-- upvalues: resolveBindingPathValue (upval), p4 (copy), SplitDottedPathModuleResult4 (copy), p5 (copy), p7 (copy), p6 (copy)
			return resolveBindingPathValue(p4, SplitDottedPathModuleResult4, p5, p7, nil, true, p6)
		end)
		local Result14 = nil
		local Ready = nil
		
		if Success4 then
			Result14 = Result13
			Ready = Result3_4
		else
			Result14 = nil
			Ready = Result3_4
		end
		if Ready and Ready ~= DataStatus.Ready then
			return nil, Ready
		end
		local Flag = nil
		if Result14 == nil then
			Flag = true
		elseif type(Result14) == "string" then
			Flag = Result14 == ""
		elseif type(Result14) == "table" then
			Flag = true
			
			for _ in Result14 do
				Flag = false
				break
			end
		else
			Flag = false
		end
		return not Flag, nil
	else
		if Kind.type == "contains" then
			return evaluateContainsCondition(Kind.value, getFieldObject)
		end
		if Kind.type == "and_condition" then
			local EvaluateConditionResult = nil
			local EvaluateConditionResult2 = nil
			for _, condition in Kind.value.conditions do
				EvaluateConditionResult, EvaluateConditionResult2 = evaluateCondition(p4, condition, p5, p6, p7)
				
				if EvaluateConditionResult2 and EvaluateConditionResult2 ~= DataStatus.Ready then
					return EvaluateConditionResult, EvaluateConditionResult2
				elseif not EvaluateConditionResult then
					return EvaluateConditionResult, nil
				end
			end
			return true, nil
		elseif Kind.type == "or_condition" then
			local EvaluateConditionResult1 = nil
			local EvaluateConditionResult2_1 = nil
			for _, condition1 in Kind.value.conditions do
				EvaluateConditionResult1, EvaluateConditionResult2_1 = evaluateCondition(p4, condition1, p5, p6, p7)
				
				if EvaluateConditionResult2_1 and EvaluateConditionResult2_1 ~= DataStatus.Ready then
					return EvaluateConditionResult1, EvaluateConditionResult2_1
				elseif EvaluateConditionResult1 or EvaluateConditionResult1 == nil then
					return EvaluateConditionResult1, EvaluateConditionResult2_1
				end
			end
			return false, nil
		end
	end
	return nil, nil
end

local function selectConditionalOption(p8, Options, p9, p10, p11)
	-- upvalues: evaluateCondition (copy), DataStatus (copy)
	local EvaluateConditionResult = nil
	local EvaluateConditionResult2 = nil
	for _, option in Options do
		EvaluateConditionResult, EvaluateConditionResult2 = evaluateCondition(p8, option.condition, p9, p10, p11)
		
		if EvaluateConditionResult then
			return option, EvaluateConditionResult2
		elseif EvaluateConditionResult2 and EvaluateConditionResult2 ~= DataStatus.Ready then
			return EvaluateConditionResult, EvaluateConditionResult2
		end
	end
	return nil
end

local function unwrapConditionalResult(p12, Callback, PropSignal, p13)
	-- upvalues: PropResultCategory (copy), DataStatus (copy)
	if PropSignal ~= PropResultCategory.PropSignal then
		return Callback, p13
	end
	local CallbackResult = Callback(p12)
	
	if CallbackResult.status and CallbackResult.status ~= DataStatus.Ready then
		return CallbackResult.data, CallbackResult.status
	else
		return CallbackResult.data, p13
	end
end

local function resolveTablePropValue(p12, p13, List, p14, _, _, _, _, _)
	-- upvalues: CryoModule (copy), Frozen (copy), DataStatus (copy)
	local Copy = table.clone((CryoModule.Dictionary.join(p14 or Frozen, p13 or Frozen)))
	local v2 = nil
	
	if List then
		for i, value in List do
			local v3 = value(p12)
			local Data = v3.data
			
			if Data ~= nil then
				Copy[i] = Data
			end
			local Status = v3.status
			
			if Status and Status ~= DataStatus.Ready then
				v2 = Status
			end
		end
	end
	return Copy, v2
end

return {
	generateStaticPropValue = function(p15, Callback)
		return if Callback then Callback(p15) else p15
	end,
	substituteFormatArgument = function(Text: string, Text1, p15): string
		return (Text:gsub("{" .. Text1 .. "}", function(): string
			-- upvalues: p15 (copy)
			return (tostring(p15))
		end))
	end,
	generateDynamicBindingPropValue = generateDynamicBindingPropValue,
	generateTokenBindingPropValue = function(p15, p16, Callback)
		-- upvalues: SplitDottedPathModule (copy), GetStoreModule (copy), TryGetPathFromDataModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), Frozen1 (copy), DataStatus (copy)
		local CurrentComponentType = p16.currentComponentType
		local CurrentParserName = p16.currentParserName
		local SplitDottedPathModuleResult = SplitDottedPathModule(p15)
		
		return function(p17)
			-- upvalues: GetStoreModule (upval), TryGetPathFromDataModule (upval), SplitDottedPathModuleResult (copy), p15 (copy), p16 (copy), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), Frozen1 (upval), Callback (copy), DataStatus (upval)
			local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(GetStoreModule().getTokens(p17 or false), SplitDottedPathModuleResult)
			local Data = TryGetPathFromDataModuleResult2
			
			if TryGetPathFromDataModuleResult then
				if Callback then
					Data = Callback(Data)
				end
				return { data = Data, status = DataStatus.Ready }
			else
				local config = {
					message = `Could not find token with tokenPath {p15}`,
					name = p16.debugName,
					componentType = CurrentComponentType,
					parserName = CurrentParserName
				}
				AddSduiErrorContextFieldsModule(config, p16.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.TokenBindingFailed, config, p16.appPage)
				
				return Frozen1
			end
		end
	end,
	generateFormatStringPropValue = function(p15, p16, p17, p18, Callback)
		-- upvalues: ApplyFormatArgumentFormatterFunction (copy), Frozen1 (copy), generateDynamicBindingPropValue (copy), SduiBuilder1 (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
		local CurrentComponentType = p17.currentComponentType
		local CurrentParserName = p17.currentParserName
		
		if typeof(p15) ~= "table" then
			error(`Unexpected type for stringFormat {typeof(p15)}`)
		end
		local Str = p15.str
		
		if (not Str or Str == "") and p15.translation then
			Str = p17.resolveLocalizedLiteral(p15.translation, p17)
		end
		if not Str or Str == "" then
			error("No format string for prop")
		end
		if not p15.args then
			error(`No args found for format. If no args needed, use literal. {Str}`)
		end
		local t = {}
		local Formatters = {}
		
		for i, arg in p15.args do
			local Type = arg.kind.type
			local Value = arg.kind.value
			
			if Type == "literal" then
				if arg.formatter then
					local ApplyFormatArgumentFormatterResult = ApplyFormatArgumentFormatterFunction(Value, arg.formatter, p17.appPage, p17)
					
					if ApplyFormatArgumentFormatterResult == nil then
						return function()
							-- upvalues: Frozen1 (upval)
							return Frozen1
						end
					end
					Str = Str:gsub("{" .. i .. "}", function(): string
						-- upvalues: ApplyFormatArgumentFormatterResult (copy)
						return (tostring(ApplyFormatArgumentFormatterResult))
					end)
				else
					local Text = tostring(Value)
					Str = Str:gsub("{" .. i .. "}", function(): string
						-- upvalues: Text (copy)
						return (tostring(Text))
					end)
				end
			elseif Type == "binding_path" then
				t[i] = generateDynamicBindingPropValue(Value, p16, p17, p18)
				
				if arg.formatter then
					Formatters[i] = arg.formatter
				end
			else
				SduiBuilder1.warning(`Unrecognized argType in buildFormatString {Type}`)
			end
		end
		return function(p19)
			-- upvalues: Str (ref), t (copy), Formatters (copy), ApplyFormatArgumentFormatterFunction (upval), p17 (copy), Frozen1 (upval), Callback (copy), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
			local P25 = p19 or false
			local Text = Str
			local Status = nil
			
			for i, value in t do
				local v4 = value(P25)
				local Data = v4.data
				Status = v4.status
				
				if Data == nil then
					return { status = Status }
				end
				local Formatter = if Formatters then Formatters[i] else nil
				
				if Formatter then
					local ApplyFormatArgumentFormatterResult = ApplyFormatArgumentFormatterFunction(Data, Formatter, p17.appPage, p17)
					
					if ApplyFormatArgumentFormatterResult == nil then
						return Frozen1
					end
					Text = Text and Text:gsub("{" .. i .. "}", function(): string
						-- upvalues: ApplyFormatArgumentFormatterResult (copy)
						return (tostring(ApplyFormatArgumentFormatterResult))
					end)
				else
					local Replaced: string = Text
					
					if Replaced then
						local Text1 = tostring(Data)
						Replaced = Text:gsub("{" .. i .. "}", function(): string
							-- upvalues: Text1 (copy)
							return (tostring(Text1))
						end)
					end
					Text = Replaced
				end
			end
			if not Callback then
				return { data = Text }
			end
			local Success, Result = pcall(function()
				-- upvalues: Callback (copy), Text (ref)
				return Callback(Text)
			end)
			
			if Success then
				return { data = Result }
			else
				local config = {
					value = Text,
					message = `Parser in formatString for str {Str}`,
					name = p17.debugName,
					componentType = CurrentComponentType,
					parserName = CurrentParserName
				}
				AddSduiErrorContextFieldsModule(config, p17.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p17.appPage)
				
				return Frozen1
			end
		end
	end,
	generateConditionalPropValue = function(p20, p21, p22, p23, p24, Callback, p25, IsNestedComponentConfig, p26, p27, p28)
		-- upvalues: selectConditionalOption (copy), unwrapConditionalResult (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), Frozen1 (copy)
		local CurrentComponentType = p22.currentComponentType
		local CurrentParserName = p22.currentParserName
		local Options = p20.options
		local Flag = false
		local v5 = nil
		local v6 = nil
		local v7 = nil
		
		return function(p29)
			-- upvalues: selectConditionalOption (upval), Options (copy), p21 (copy), p22 (copy), p24 (copy), Flag (ref), v5 (ref), unwrapConditionalResult (upval), v6 (ref), v7 (ref), p26 (copy), Callback (copy), p23 (copy), p25 (copy), p27 (copy), p28 (copy), IsNestedComponentConfig (copy), SduiParseHelpersModule (upval), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), Frozen1 (upval)
			local P60 = p29 or false
			local Success, Result, Result3 = pcall(function()
				-- upvalues: selectConditionalOption (upval), P60 (copy), Options (upval), p21 (upval), p22 (upval), p24 (upval), Flag (upval), v5 (upval), unwrapConditionalResult (upval), v6 (upval), v7 (upval), p26 (upval), Callback (upval), p23 (upval), p25 (upval), p27 (upval), p28 (upval)
				local SelectConditionalOptionResult, SelectConditionalOptionResult2 = selectConditionalOption(P60, Options, p21, p22, p24)
				
				if SelectConditionalOptionResult == nil then
					return nil, SelectConditionalOptionResult2
				end
				if Flag and SelectConditionalOptionResult == v5 then
					return unwrapConditionalResult(P60, v6, v7, SelectConditionalOptionResult2)
				end
				local Type = SelectConditionalOptionResult and (SelectConditionalOptionResult.kind and SelectConditionalOptionResult.kind.type)
				local Value = SelectConditionalOptionResult and (SelectConditionalOptionResult.kind and SelectConditionalOptionResult.kind.value)
				local v8 = if p26 and SelectConditionalOptionResult then p26[SelectConditionalOptionResult] else nil
				local CallbackResult = nil
				local CallbackResult2 = nil
				
				if v8 == nil then
					CallbackResult, CallbackResult2 = Callback(Type, Value, p21, p24, p22, p23, p25, nil, nil, nil, p28)
				else
					CallbackResult, CallbackResult2 = Callback(Type, Value, p21, p24, p22, p23, p25, nil, v8, p27, p28)
				end
				Flag = true
				v5 = SelectConditionalOptionResult
				v6 = CallbackResult
				v7 = CallbackResult2
				
				return unwrapConditionalResult(P60, CallbackResult, CallbackResult2, SelectConditionalOptionResult2)
			end)
			
			if Success then
				return {
					data = Result,
					status = Result3,
					isNestedComponentConfig = IsNestedComponentConfig
				}
			else
				local config = {
					message = SduiParseHelpersModule.stringifyValue(Result),
					name = p22.debugName,
					componentType = CurrentComponentType,
					parserName = CurrentParserName
				}
				AddSduiErrorContextFieldsModule(config, p22.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToEvaluateConditionalProp, config, p22.appPage)
				
				return Frozen1
			end
		end
	end,
	generateTablePropSignalValue = function(p20, p21, p22, p23, p24, Callback, Callback1, p25)
		-- upvalues: resolveTablePropValue (copy), RepeatedEntriesModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), Frozen1 (copy)
		local CallbackResult, CallbackResult2, CallbackResult3 = Callback(p20, p21, p24, p22, p23)
		local CurrentComponentType = p22.currentComponentType
		local CurrentParserName = p22.currentParserName
		local v5 = nil
		local v6 = nil
		
		return function(p26)
			-- upvalues: resolveTablePropValue (upval), CallbackResult (copy), CallbackResult2 (copy), CallbackResult3 (copy), p21 (copy), p22 (copy), p23 (copy), p24 (copy), Callback (copy), Callback1 (copy), p25 (copy), RepeatedEntriesModule (upval), v5 (ref), v6 (ref), SduiParseHelpersModule (upval), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), Frozen1 (upval)
			local P80 = p26 or false
			local Success, Result, Result3 = pcall(function()
				-- upvalues: resolveTablePropValue (upval), P80 (copy), CallbackResult (upval), CallbackResult2 (upval), CallbackResult3 (upval), p21 (upval), p22 (upval), p23 (upval), p24 (upval), Callback (upval)
				local v7, v8 = resolveTablePropValue(P80, CallbackResult, CallbackResult2, CallbackResult3, p21, p22, p23, p24, Callback)
				
				return v7, v8
			end)
			
			if not Success then
				local config = {
					message = SduiParseHelpersModule.stringifyValue(Result),
					name = p22.debugName,
					componentType = CurrentComponentType,
					parserName = CurrentParserName
				}
				AddSduiErrorContextFieldsModule(config, p22.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p22.appPage)
				
				return Frozen1
			end
			local Data = Result
			
			if Callback1 and Result ~= nil then
				local Success1, Result1 = pcall(function()
					-- upvalues: p25 (upval), RepeatedEntriesModule (upval), v5 (upval), v6 (upval), Result (copy), Callback1 (copy)
					if p25 then
						local ParseKeptResult, ParseKeptResult2 = RepeatedEntriesModule.parseKept(v5, v6, Result, Callback1)
						v5 = ParseKeptResult2
						v6 = ParseKeptResult
						
						return ParseKeptResult
					else
						return Callback1(Result)
					end
				end)
				
				if Success1 then
					Data = Result1
				else
					local config = {
						value = SduiParseHelpersModule.stringifyValue(Result),
						message = `Failed to apply propParser to table prop {SduiParseHelpersModule.stringifyValue(Result1)}`,
						name = p22.debugName,
						componentType = CurrentComponentType,
						parserName = CurrentParserName
					}
					AddSduiErrorContextFieldsModule(config, p22.errorContext)
					SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p22.appPage)
					
					return Frozen1
				end
			end
			return { data = Data, status = Result3 }
		end
	end,
	createTablePropSignal = function(p20, p21, p22, p23, p24, p25, p26, p27, p28, p29)
		-- upvalues: resolveTablePropValue (copy), RepeatedEntriesModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), Frozen1 (copy)
		local CurrentComponentType = p24.currentComponentType
		local CurrentParserName = p24.currentParserName
		local v5 = nil
		local v6 = nil
		
		return function(p30)
			-- upvalues: resolveTablePropValue (upval), p20 (copy), p21 (copy), p22 (copy), p23 (copy), p24 (copy), p25 (copy), p26 (copy), p27 (copy), p28 (copy), p29 (copy), RepeatedEntriesModule (upval), v5 (ref), v6 (ref), SduiParseHelpersModule (upval), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), Frozen1 (upval)
			local P80 = p30 or false
			local Success, Result, Result3 = pcall(function()
				-- upvalues: resolveTablePropValue (upval), P80 (copy), p20 (upval), p21 (upval), p22 (upval), p23 (upval), p24 (upval), p25 (upval), p26 (upval), p27 (upval)
				local v7, v8 = resolveTablePropValue(P80, p20, p21, p22, p23, p24, p25, p26, p27)
				
				return v7, v8
			end)
			
			if not Success then
				local config = {
					message = SduiParseHelpersModule.stringifyValue(Result),
					name = p24.debugName,
					componentType = CurrentComponentType,
					parserName = CurrentParserName
				}
				AddSduiErrorContextFieldsModule(config, p24.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p24.appPage)
				
				return Frozen1
			end
			local Data = Result
			
			if p28 and Result ~= nil then
				local Success1, Result1 = pcall(function()
					-- upvalues: p29 (upval), RepeatedEntriesModule (upval), v5 (upval), v6 (upval), Result (copy), p28 (copy)
					if p29 then
						local ParseKeptResult, ParseKeptResult2 = RepeatedEntriesModule.parseKept(v5, v6, Result, p28)
						v5 = ParseKeptResult2
						v6 = ParseKeptResult
						
						return ParseKeptResult
					else
						return p28(Result)
					end
				end)
				
				if Success1 then
					Data = Result1
				else
					local config = {
						value = SduiParseHelpersModule.stringifyValue(Result),
						message = `Failed to apply propParser to table prop {SduiParseHelpersModule.stringifyValue(Result1)}`,
						name = p24.debugName,
						componentType = CurrentComponentType,
						parserName = CurrentParserName
					}
					AddSduiErrorContextFieldsModule(config, p24.errorContext)
					SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p24.appPage)
					
					return Frozen1
				end
			end
			return { data = Data, status = Result3 }
		end
	end,
	selectConditionalOption = selectConditionalOption,
	evaluateCondition = evaluateCondition,
	resolveHydrationBinding = resolveHydrationBinding,
	resolveBindingPathValue = resolveBindingPathValue,
	resolveTablePropValue = resolveTablePropValue,
	resolveSourceArray = function(p20, p21, p22, Callback1, Callback, p23)
		-- upvalues: SplitDottedPathModule (copy), TryGetPathFromDataModule (copy), SduiDataBinderModule (copy), resolveHydrationBinding (copy)
		if p20 == "binding_path" then
			local SplitDottedPathModuleResult = SplitDottedPathModule(p21)
			local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(Callback(p22), SplitDottedPathModuleResult)
			
			if TryGetPathFromDataModuleResult and TryGetPathFromDataModuleResult2 ~= nil then
				return TryGetPathFromDataModuleResult2, nil
			end
			local SplitDottedPathModuleResultEntry = SplitDottedPathModuleResult and SplitDottedPathModuleResult[1]
			
			if SduiDataBinderModule.isClientContentType(SplitDottedPathModuleResultEntry) then
				return SduiDataBinderModule.getFieldValueForClientContentType(SplitDottedPathModuleResultEntry, SplitDottedPathModuleResult, p22, p23), nil
			else
				local ResolveHydrationBindingResult, ResolveHydrationBindingResult2 = resolveHydrationBinding(SplitDottedPathModuleResult, Callback1(p22), p22, nil)
				
				return ResolveHydrationBindingResult, ResolveHydrationBindingResult2
			end
		elseif p20 == "literal" then
			return p21 and p21.items, nil
		else
			return nil, nil
		end
	end,
	resolveFieldMap = function(p20, p21, p22, p23, p24, p25, Callback)
		-- upvalues: resolveTablePropValue (copy)
		local CallbackResult, CallbackResult2 = Callback(p20, p21, p22, p23, p24)
		
		return resolveTablePropValue(p25, CallbackResult, CallbackResult2, nil, p21, p23, p24, p22, nil)
	end,
	mapArrayWithFieldMap = function(List, p20, p21, p22, p23, p24, Callback)
		-- upvalues: BuildDataBindingSourcesForTemplateModule (copy), resolveTablePropValue (copy)
		local List1 = {}
		
		for _, value in List do
			local DataBindingSourcesForTemplateModule = BuildDataBindingSourcesForTemplateModule(value, p20)
			
			local function v210()
				-- upvalues: DataBindingSourcesForTemplateModule (copy)
				return DataBindingSourcesForTemplateModule
			end
			
			local function v211()
				-- upvalues: value (copy)
				return value
			end
			
			local CallbackResult, CallbackResult2 = Callback(p21, v210, v211, p22, p23)
			table.insert(List1, (resolveTablePropValue(p24, CallbackResult, CallbackResult2, nil, v210, p22, p23, v211, nil)))
		end
		return List1
	end,
	isComponentVisible = function(p25, p26): boolean
		return if p25.isFiltered == nil then p25.componentFilterSignal == nil or p25.componentFilterSignal(p26).data ~= true else not p25:isFiltered(p26)
	end,
	resolveTemplate = function(p25, p26, p27)
		if p26 ~= nil then
			return p26
		end
		if p25 == nil or p25 == "" then
			error("Missing roblox_component")
		end
		local TemplateForRobloxComponent = p27.getTemplateForRobloxComponent(p25)
		
		if TemplateForRobloxComponent == nil then
			error(`Could not find template for roblox_component {p25}`)
		end
		return TemplateForRobloxComponent
	end,
	resolveTemplateFromData = function(p28, p29)
		local RobloxComponent = p28.roblox_component
		local InlineComponent = p28.inline_component
		
		if InlineComponent ~= nil then
			return InlineComponent
		end
		if RobloxComponent == nil or RobloxComponent == "" then
			error("Missing roblox_component")
		end
		local TemplateForRobloxComponent = p29.getTemplateForRobloxComponent(RobloxComponent)
		
		if TemplateForRobloxComponent == nil then
			error(`Could not find template for roblox_component {RobloxComponent}`)
		end
		return TemplateForRobloxComponent
	end
}