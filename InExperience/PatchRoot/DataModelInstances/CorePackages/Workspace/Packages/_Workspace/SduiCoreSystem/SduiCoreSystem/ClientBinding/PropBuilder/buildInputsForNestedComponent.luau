-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local _ = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local SduiPropUtilsModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SplitDottedPathModule = require(SduiCoreSystem.ClientBinding.splitDottedPath)
local _ = require(Parent.Signals)

return function(p1, List, p2, p3, ResolveLocalizedLiteralResults, p4)
	-- upvalues: SplitDottedPathModule (copy), SduiPropUtilsModule (copy), FFlagSduiErrorPaths (copy)
	if List then
		for i, Value in List do
			if Value.kind then
				local Type = Value.kind.type
				
				if Type == "binding_path" then
					local _
					ResolveLocalizedLiteralResults[i], _ = SduiPropUtilsModule.resolveBindingPathValue(p3 or false, SplitDottedPathModule(Value.kind.value), p2, p1, nil, false, p4)
				elseif Type == "literal" then
					local Value1 = Value.kind.value and (Value.kind.value.kind and Value.kind.value.kind.value)
					
					if Value1 == nil then
						error(`Failed to determine value for nested input arg {i}`)
					end
					ResolveLocalizedLiteralResults[i] = Value1
				elseif Type == "translation" then
					if p4 and p4.resolveLocalizedLiteral then
						ResolveLocalizedLiteralResults[i] = p4.resolveLocalizedLiteral(Value.kind.value, if FFlagSduiErrorPaths then p4.errorContext else nil)
					end
				elseif Type == "format" then
					ResolveLocalizedLiteralResults[i] = SduiPropUtilsModule.generateFormatStringPropValue(Value.kind.value, p2, p4, p1)(p3 or false).data
				else
					error(`Unrecognized inputDataType for key {i}`)
				end
			end
		end
	end
end