local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local CompiledInputsModule = require(SduiBuilder.PropBuilder.compiledInputs)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local SplitDottedPathModule = require(SduiBuilder.splitDottedPath)

return function(p1, List, p2, p3, ResolveLocalizedLiteralResults, p4, p5)
	-- upvalues: CompiledInputsModule (copy), SplitDottedPathModule (copy), SduiPropUtilitiesModule (copy)
	if p5 then
		CompiledInputsModule.resolve(p5, p1, p2, p3, ResolveLocalizedLiteralResults, p4)
		
		return
	end
	if List then
		for i, value in List do
			if value.kind then
				local Type = value.kind.type
				
				if Type == "binding_path" then
					local _
					ResolveLocalizedLiteralResults[i], _ = SduiPropUtilitiesModule.resolveBindingPathValue(p3 or false, SplitDottedPathModule(value.kind.value), p2, p1, nil, false, p4)
				elseif Type == "literal" then
					local Value = value.kind.value
					local Value1 = Value and (Value.kind and Value.kind.value)
					
					if Value1 == nil then
						error(`Failed to determine value for nested input arg {i}`)
					end
					ResolveLocalizedLiteralResults[i] = Value1
				elseif Type == "translation" then
					if p4 and p4.resolveLocalizedLiteral then
						ResolveLocalizedLiteralResults[i] = p4.resolveLocalizedLiteral(value.kind.value, p4)
					end
				elseif Type == "format" then
					ResolveLocalizedLiteralResults[i] = SduiPropUtilitiesModule.generateFormatStringPropValue(value.kind.value, p2, p4, p1)(p3 or false).data
				else
					error(`Unrecognized inputDataType for key {i}`)
				end
			end
		end
	end
end