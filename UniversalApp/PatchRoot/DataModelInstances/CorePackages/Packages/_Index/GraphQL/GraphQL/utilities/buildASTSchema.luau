-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Array = require(script.Parent.Parent.Parent.LuauPolyfill).Array
local DevAssertFunction = require(script.Parent.Parent.jsutils.devAssert).devAssert
local _ = require(script.Parent.Parent.language.source)
local _ = require(script.Parent.Parent.language.ast)
local Kind = require(script.Parent.Parent.language.kinds).Kind
local ParseFunction = require(script.Parent.Parent.language.parser).parse
local AssertValidSDLFunction = require(script.Parent.Parent.validation.validate).assertValidSDL
local GraphQLSchema = require(script.Parent.Parent.type.schema).GraphQLSchema
local SpecifiedDirectives = require(script.Parent.Parent.type.directives).specifiedDirectives
local ExtendSchemaImplFunction = require(script.Parent.extendSchema).extendSchemaImpl

local function BuildASTSchema(p1, p2)
	-- upvalues: DevAssertFunction (copy), Kind (copy), AssertValidSDLFunction (copy), ExtendSchemaImplFunction (copy), SpecifiedDirectives (copy), Array (copy), GraphQLSchema (copy)
	DevAssertFunction(p1 ~= nil and p1.kind == Kind.DOCUMENT, "Must provide valid Document AST.")
	
	if p2 ~= nil and not p2.assumeValid and not p2.assumeValidSDL then
		AssertValidSDLFunction(p1)
	end
	local ExtendSchemaImplResult = ExtendSchemaImplFunction({
		description = nil,
		extensions = nil,
		assumeValid = false,
		types = {},
		directives = {},
		extensionASTNodes = {}
	}, p1, p2)
	
	if ExtendSchemaImplResult.astNode == nil then
		for _, Type in ipairs(ExtendSchemaImplResult.types) do
			if Type.name == "Query" then
				ExtendSchemaImplResult.query = Type
			elseif Type.name == "Mutation" then
				ExtendSchemaImplResult.mutation = Type
			elseif Type.name == "Subscription" then
				ExtendSchemaImplResult.subscription = Type
			end
		end
	end
	local Directives = ExtendSchemaImplResult.directives
	
	for _, SpecifiedDirective in ipairs(SpecifiedDirectives) do
		if Array.every(Directives, function(p3): boolean
			-- upvalues: SpecifiedDirective (copy)
			return p3.name ~= SpecifiedDirective.name
		end) then
			table.insert(Directives, SpecifiedDirective)
		end
	end
	return GraphQLSchema.new(ExtendSchemaImplResult)
end

return {
	buildASTSchema = BuildASTSchema,
	buildSchema = function(p3, p4)
		-- upvalues: ParseFunction (copy), BuildASTSchema (copy)
		return BuildASTSchema(ParseFunction(p3, {
			noLocation = if p4 then p4.noLocation else nil,
			experimentalFragmentVariables = if p4 then p4.experimentalFragmentVariables else nil
		}), {
			assumeValidSDL = if p4 then p4.assumeValidSDL else nil,
			assumeValid = if p4 then p4.assumeValid else nil
		})
	end,
	parse = ParseFunction
}