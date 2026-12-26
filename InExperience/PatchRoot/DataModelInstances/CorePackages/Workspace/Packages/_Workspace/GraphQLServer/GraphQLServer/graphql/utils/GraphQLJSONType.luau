-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local GraphQLModule = require(Parent.GraphQL)
local GraphQLScalarType = GraphQLModule.GraphQLScalarType
local Kind = GraphQLModule.Kind
local PrintFunction = GraphQLModule.print
local ParseLiteral = nil

local function parseFloat(p1, p2): number --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	return (tonumber(p1, p2))
end

local function identity(p1)
	return p1
end

local function ensureObject(p1)
	-- upvalues: Boolean (copy), Array (copy), Error1 (copy)
	if Boolean.toJSBoolean(typeof(p1) ~= "table" or (p1 == nil or Array.isArray(p1))) then
		error(Error1.new(("JSONObject cannot represent non-object value: %s"):format((tostring(p1)))))
	end
	return p1
end

local function parseObject(p1, p2, p3)
	-- upvalues: Array (copy), ParseLiteral (ref)
	local T = {}
	Array.forEach(p2.fields, function(p4)
		-- upvalues: T (copy), ParseLiteral (upval), p1 (copy), p3 (copy)
		T[p4.name.value] = ParseLiteral(p1, p4.value, p3)
	end)
	
	return T
end

ParseLiteral = function(p1, p2, p3)
	-- upvalues: Kind (copy), Array (copy), ParseLiteral (ref), Boolean (copy), Error1 (copy), PrintFunction (copy), parseFloat (copy)
	local Kind1 = p2.kind
	
	if Kind1 == Kind.STRING or Kind1 == Kind.BOOLEAN then
		return p2.value
	elseif Kind1 == Kind.INT or Kind1 == Kind.FLOAT then
		return parseFloat(p2.value, nil)
	elseif Kind1 == Kind.OBJECT then
		local T = {}
		Array.forEach(p2.fields, function(p4)
			-- upvalues: T (copy), ParseLiteral (upval), p1 (copy), p3 (copy)
			T[p4.name.value] = ParseLiteral(p1, p4.value, p3)
		end)
		
		return T
	elseif Kind1 == Kind.LIST then
		return Array.map(p2.values, function(p4)
			-- upvalues: ParseLiteral (upval), p1 (copy), p3 (copy)
			return ParseLiteral(p1, p4, p3)
		end)
	elseif Kind1 == Kind.NULL then
		return nil
	elseif Kind1 == Kind.VARIABLE then
		return if Boolean.toJSBoolean(p3) then p3[p2.name.value] else nil
	else
		error(Error1.new(("%s cannot represent value: %s"):format(p1, PrintFunction(p2))))
		
		return nil
	end
end

local Json = GraphQLScalarType.new({
	name = "JSON",
	description = "The `JSON` scalar type represents JSON values as specified by [ECMA-404](http://www.ecma-international.org/publications/files/ECMA-ST/ECMA-404.pdf).",
	specifiedByUrl = "http://www.ecma-international.org/publications/files/ECMA-ST/ECMA-404.pdf",
	serialize = identity,
	parseValue = identity,
	parseLiteral = function(p1, p2)
		-- upvalues: ParseLiteral (ref)
		return ParseLiteral("JSON", p1, p2)
	end
})

return {
	GraphQLJSON = Json,
	default = Json,
	GraphQLJSONObject = GraphQLScalarType.new({
		name = "JSONObject",
		description = "The `JSONObject` scalar type represents JSON objects as specified by [ECMA-404](http://www.ecma-international.org/publications/files/ECMA-ST/ECMA-404.pdf).",
		specifiedByUrl = "http://www.ecma-international.org/publications/files/ECMA-ST/ECMA-404.pdf",
		serialize = ensureObject,
		parseValue = ensureObject,
		parseLiteral = function(p1, p2)
			-- upvalues: Kind (copy), Error1 (copy), PrintFunction (copy), Array (copy), ParseLiteral (ref)
			if p1.kind ~= Kind.OBJECT then
				error(Error1.new(("JSONObject cannot represent non-object value: %s"):format(PrintFunction(p1))))
			end
			local T = {}
			local Str = "JSONObject"
			Array.forEach(p1.fields, function(p3)
				-- upvalues: T (copy), ParseLiteral (upval), Str (copy), p2 (copy)
				T[p3.name.value] = ParseLiteral(Str, p3.value, p2)
			end)
			
			return T
		end
	})
}