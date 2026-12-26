-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GraphQLError = require(script.Parent.GraphQLError).GraphQLError

return {
	syntaxError = function(p1, p2, Text)
		-- upvalues: GraphQLError (copy)
		return GraphQLError.new("Syntax Error: " .. Text, nil, p1, { p2 })
	end
}