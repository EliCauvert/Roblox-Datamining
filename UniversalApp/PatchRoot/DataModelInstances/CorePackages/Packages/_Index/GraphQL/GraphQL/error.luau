-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GraphQLErrorModule = require(script.GraphQLError)

return {
	GraphQLError = GraphQLErrorModule.GraphQLError,
	printError = GraphQLErrorModule.printError,
	syntaxError = require(script.syntaxError).syntaxError,
	locatedError = require(script.locatedError).locatedError,
	formatError = require(script.formatError).formatError
}