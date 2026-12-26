-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local BuildClientSchemaFunction = require(Parent.GraphQL).buildClientSchema
local _ = require(script.Parent.loaders)
local _ = require(script.Parent.types)
local String = LuauPolyfillModule.String
local JsonModule = require(script.Parent.json)

local function stripBOM(p1) --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: String (copy)
	local Text = tostring(p1)
	
	if String.charCodeAt(Text, 1) == 65279 then
		Text = String.slice(Text, 2)
	end
	return Text
end

local function parseBOM(p1)
	-- upvalues: JsonModule (copy), String (copy), stripBOM (copy)
	local ParseFunction = JsonModule.parse
	return ParseFunction(stripBOM(p1))
end

return {
	parseGraphQLJSON = function(Location, p1, p2)
		-- upvalues: JsonModule (copy), String (copy), Boolean (copy), BuildClientSchemaFunction (copy), Error1 (copy), stripBOM (copy)
		local ParseFunction = JsonModule.parse
		local ParseResult = ParseFunction(stripBOM(p1))
		
		if Boolean.toJSBoolean(ParseResult.data) then
			ParseResult = ParseResult.data
		end
		if ParseResult.kind == "Document" then
			return { location = Location, document = ParseResult }
		elseif Boolean.toJSBoolean(ParseResult.__schema) then
			return {
				location = Location,
				schema = BuildClientSchemaFunction(ParseResult, p2)
			}
		elseif typeof(ParseResult) == "string" then
			return { location = Location, rawSDL = ParseResult }
		else
			error(Error1.new("Not valid JSON content"))
		end
	end
}