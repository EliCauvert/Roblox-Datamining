-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local Language = Parent.language
local Kind = require(Language.kinds).Kind
local IsExecutableDefinitionNodeFunction = require(Language.predicates).isExecutableDefinitionNode

return {
	ExecutableDefinitionsRule = function(p1)
		-- upvalues: IsExecutableDefinitionNodeFunction (copy), Kind (copy), GraphQLError (copy)
		return {
			Document = function(_, p2): boolean
				-- upvalues: IsExecutableDefinitionNodeFunction (upval), Kind (upval), p1 (copy), GraphQLError (upval)
				for _, Definition in ipairs(p2.definitions) do
					if not IsExecutableDefinitionNodeFunction(Definition) then
						p1:reportError(GraphQLError.new(("The %s definition is not executable."):format(if Definition.kind == Kind.SCHEMA_DEFINITION or Definition.kind == Kind.SCHEMA_EXTENSION then "schema" else "\"" .. Definition.name.value .. "\""), Definition))
					end
				end
				return false
			end
		}
	end
}