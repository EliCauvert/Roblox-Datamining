-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local ValueFromASTUntypedFunction = require(Parent.GraphQL).valueFromASTUntyped
local _ = require(script.Parent.types)

return {
	getFieldsWithDirectives = function(p1, p2)
		-- upvalues: Boolean (copy), Array (copy), Object (copy), ValueFromASTUntypedFunction (copy)
		local MapResults = {}
		local ConcatResult = { "ObjectTypeDefinition", "ObjectTypeExtension" }
		
		if Boolean.toJSBoolean((if p2 == nil then {} else p2).includeInputTypes) then
			ConcatResult = Array.concat({}, ConcatResult, { "InputObjectTypeDefinition", "InputObjectTypeExtension" })
		end
		for _, Value1 in Array.filter(p1.definitions, function(p3)
			-- upvalues: Array (upval), ConcatResult (ref)
			return Array.includes(ConcatResult, p3.kind)
		end) do
			local Value = Value1.name.value
			
			if Value1.fields ~= nil then
				for _, Field in Value1.fields do
					if Boolean.toJSBoolean(Field.directives) and #Field.directives > 0 then
						MapResults[tostring((("%s.%s"):format(tostring(Value), (tostring(Field.name.value)))))] = Array.map(Field.directives, function(p3)
							-- upvalues: Array (upval), Boolean (upval), Object (upval), ValueFromASTUntypedFunction (upval)
							return {
								name = p3.name.value,
								args = Array.reduce(Boolean.toJSBoolean(p3.arguments) and p3.arguments or {}, function(p4, p5)
									-- upvalues: Object (upval), ValueFromASTUntypedFunction (upval)
									return Object.assign({}, p4, {
										[p5.name.value] = ValueFromASTUntypedFunction(p5.value, nil)
									})
								end, {})
							}
						end)
					end
				end
			end
		end
		return MapResults
	end
}