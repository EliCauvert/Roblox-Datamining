local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local ApplyFormatArgumentFormatterFunction = require(SduiBuilder.PropBuilder.applyFormatArgumentFormatter).applyFormatArgumentFormatter
local SplitDottedPathModule = require(SduiBuilder.splitDottedPath)
local SubstituteFormatArgumentFunction = SduiPropUtilitiesModule.substituteFormatArgument

local function resolveFormat(p1, p2, p3, p4, p5)
	-- upvalues: ApplyFormatArgumentFormatterFunction (copy), SubstituteFormatArgumentFunction (copy), SduiPropUtilitiesModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	local Format = p1.format
	
	if typeof(Format) ~= "table" then
		error(`Unexpected type for stringFormat {typeof(Format)}`)
	end
	local Str = Format.str
	
	if (not Str or Str == "") and Format.translation then
		Str = p5.resolveLocalizedLiteral(Format.translation, p5)
	end
	if not Str or Str == "" then
		error("No format string for prop")
	end
	if not Format.args then
		error(`No args found for format. If no args needed, use literal. {Str}`)
	end
	local Str1 = Str
	
	for _, formatLiteral in p1.formatLiterals do
		if not formatLiteral.formatter then
			Str1 = SubstituteFormatArgumentFunction(Str1, formatLiteral.name, (tostring(formatLiteral.value)))
			continue
		end
		local ApplyFormatArgumentFormatterResult = ApplyFormatArgumentFormatterFunction(formatLiteral.value, formatLiteral.formatter, p5.appPage, p5)
		
		if ApplyFormatArgumentFormatterResult == nil then
			return nil
		end
		Str1 = SubstituteFormatArgumentFunction(Str1, formatLiteral.name, ApplyFormatArgumentFormatterResult)
	end
	local Str2 = Str1
	local Result = nil
	
	for _, formatBinding in p1.formatBindings do
		if #formatBinding.segments == 0 then
			error(`Invalid bindingPath: {formatBinding.path}`)
		end
		local Success
		Success, Result = pcall(SduiPropUtilitiesModule.resolveBindingPathValue, p4, formatBinding.segments, p3, p2, nil, nil, p5)
		
		if not Success then
			local config = {
				value = formatBinding.path,
				message = SduiParseHelpersModule.stringifyValue(Result),
				name = p5.debugName,
				componentType = p5.currentComponentType,
				parserName = p5.currentParserName
			}
			AddSduiErrorContextFieldsModule(config, p5.errorContext)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToComputeDynamicBinding, config, p5.appPage)
			
			return nil
		end
		if Result == nil then
			return nil
		end
		if formatBinding.formatter then
			local ApplyFormatArgumentFormatterResult = ApplyFormatArgumentFormatterFunction(Result, formatBinding.formatter, p5.appPage, p5)
			
			if ApplyFormatArgumentFormatterResult == nil then
				return nil
			end
			Str2 = SubstituteFormatArgumentFunction(Str2, formatBinding.name, ApplyFormatArgumentFormatterResult)
		else
			Str2 = SubstituteFormatArgumentFunction(Str2, formatBinding.name, (tostring(Result)))
		end
	end
	return Str2
end

return {
	compile = function(List)
		-- upvalues: SplitDottedPathModule (copy)
		if List == nil then
			return nil
		end
		local List1 = {}
		
		for Key, value in List do
			local Kind = value.kind
			
			if Kind then
				local Type = Kind.type
				local config = { key = Key, kind = Type }
				
				if Type == "binding_path" then
					config.segments = SplitDottedPathModule(Kind.value)
					config.path = Kind.value
				elseif Type == "literal" then
					local Value = Kind.value
					local Value1 = Value and (Value.kind and Value.kind.value)
					config.value = Value1
					config.hasValue = Value1 ~= nil
				elseif Type == "translation" then
					config.translation = Kind.value
				elseif Type == "format" then
					local Value = Kind.value
					config.format = Value
					local List2 = {}
					local List3 = {}
					local Args = if type(Value) == "table" and Value.args then Value.args else {}
					for Name, arg in Args do
						local Kind1 = arg.kind
						
						if Kind1.type == "literal" then
							table.insert(List2, table.freeze({
								name = Name,
								value = Kind1.value,
								formatter = arg.formatter
							}))
						elseif Kind1.type == "binding_path" then
							table.insert(List3, table.freeze({
								name = Name,
								path = Kind1.value,
								segments = SplitDottedPathModule(Kind1.value),
								formatter = arg.formatter
							}))
						end
					end
					config.formatLiterals = table.freeze(List2)
					config.formatBindings = table.freeze(List3)
				end
				table.insert(List1, (table.freeze(config)))
			end
		end
		return table.freeze(List1)
	end,
	draftOf = function(Tbl)
		return (table.clone(Tbl))
	end,
	resolve = function(List, p6, p7, p8, ResolveLocalizedLiteralResults, p9)
		-- upvalues: SduiPropUtilitiesModule (copy), resolveFormat (copy)
		for _, value in List do
			local Kind = value.kind
			
			if Kind == "binding_path" then
				local _
				ResolveLocalizedLiteralResults[value.key], _ = SduiPropUtilitiesModule.resolveBindingPathValue(p8 or false, value.segments, p7, p6, nil, false, p9)
				continue
			end
			if Kind == "literal" then
				if not value.hasValue then
					error(`Failed to determine value for nested input arg {value.key}`)
				end
				ResolveLocalizedLiteralResults[value.key] = value.value
			elseif Kind == "translation" then
				if p9 and p9.resolveLocalizedLiteral then
					ResolveLocalizedLiteralResults[value.key] = p9.resolveLocalizedLiteral(value.translation, p9)
				end
			elseif Kind == "format" then
				ResolveLocalizedLiteralResults[value.key] = resolveFormat(value, p6, p7, p8 or false, p9)
			else
				error(`Unrecognized inputDataType for key {value.key}`)
			end
		end
	end
}