-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local Language = Parent.language
local Kind = require(Language.kinds).Kind
local PredicatesModule = require(Language.predicates)
local IsTypeDefinitionNodeFunction = PredicatesModule.isTypeDefinitionNode
local IsTypeExtensionNodeFunction = PredicatesModule.isTypeExtensionNode
local SpecifiedDirectives = require(Parent.type.directives).specifiedDirectives

return {
	UniqueDirectivesPerLocationRule = function(p1)
		-- upvalues: SpecifiedDirectives (copy), Kind (copy), IsTypeDefinitionNodeFunction (copy), IsTypeExtensionNodeFunction (copy), GraphQLError (copy)
		local NoIsRepeatables = {}
		local Schema = p1:getSchema()
		
		for _, Value in ipairs(if Schema then Schema:getDirectives() else SpecifiedDirectives) do
			NoIsRepeatables[Value.name] = not Value.isRepeatable
		end
		for _, Definition in ipairs(p1:getDocument().definitions) do
			if Definition.kind == Kind.DIRECTIVE_DEFINITION then
				NoIsRepeatables[Definition.name.value] = not Definition.repeatable
			end
		end
		local T = {}
		local T1 = {}
		
		return {
			enter = function(_, p2)
				-- upvalues: Kind (upval), T (copy), IsTypeDefinitionNodeFunction (upval), IsTypeExtensionNodeFunction (upval), T1 (copy), NoIsRepeatables (copy), p1 (copy), GraphQLError (upval)
				if p2.directives == nil then return end
				local T2 = nil
				if p2.kind == Kind.SCHEMA_DEFINITION or p2.kind == Kind.SCHEMA_EXTENSION then
					T2 = T
				elseif IsTypeDefinitionNodeFunction(p2) or IsTypeExtensionNodeFunction(p2) then
					local Value = p2.name.value
					T2 = T1[Value]
					
					if T2 == nil then
						T2 = {}
						T1[Value] = T2
					end
				else
					T2 = {}
				end
				for _, Directive in ipairs(p2.directives) do
					local Value = Directive.name.value
					
					if NoIsRepeatables[Value] then
						if T2[Value] then
							p1:reportError(GraphQLError.new(("The directive \"@%s\" can only be used once at this location."):format(Value), { T2[Value], Directive }))
						else
							T2[Value] = Directive
						end
					end
				end
			end
		}
	end
}