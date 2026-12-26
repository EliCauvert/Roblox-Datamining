-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local _ = require(script.Parent.types)
local GraphQLModule = require(Parent.GraphQL)
local Kind = GraphQLModule.Kind
local ValueFromASTUntypedFunction = GraphQLModule.valueFromASTUntyped

local function isTypeWithFields(p1): boolean
	-- upvalues: Kind (copy)
	return p1.kind == Kind.OBJECT_TYPE_DEFINITION or p1.kind == Kind.OBJECT_TYPE_EXTENSION
end

return {
	getArgumentsWithDirectives = function(p1)
		-- upvalues: Array (copy), isTypeWithFields (copy), Boolean (copy), Object (copy), ValueFromASTUntypedFunction (copy)
		local T = {}
		
		for _, Value in Array.filter(p1.definitions, isTypeWithFields) do
			if Value.fields ~= nil then
				for _, Field in Value.fields do
					local Arguments = if typeof(Field.arguments) == "table" then Field.arguments else nil
					local FilterResult = if Arguments == nil then nil else Array.filter(Arguments, function(p2)
						-- upvalues: Boolean (upval)
						return Boolean.toJSBoolean(if typeof(p2.directives) == "table" then #p2.directives else nil)
					end)
					
					if Boolean.toJSBoolean(if typeof(FilterResult) == "table" then #FilterResult else nil) then
						T[tostring(("%s.%s"):format(tostring(Value.name.value), (tostring(Field.name.value))))] = {}
						local Entry = T[tostring(("%s.%s"):format(tostring(Value.name.value), (tostring(Field.name.value))))]
						
						for _, Value1 in FilterResult do
							Entry[tostring(Value1.name.value)] = Array.map(Value1.directives, function(p2)
								-- upvalues: Array (upval), Boolean (upval), Object (upval), ValueFromASTUntypedFunction (upval)
								return {
									name = p2.name.value,
									args = Array.reduce(Boolean.toJSBoolean(p2.arguments) and p2.arguments or {}, function(p3, p4)
										-- upvalues: Object (upval), ValueFromASTUntypedFunction (upval)
										return Object.assign({}, p3, {
											[p4.name.value] = ValueFromASTUntypedFunction(p4.value, {})
										})
									end, {})
								}
							end)
						end
					end
				end
			end
		end
		return T
	end
}