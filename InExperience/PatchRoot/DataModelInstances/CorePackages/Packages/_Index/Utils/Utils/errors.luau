-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.LuauPolyfill)
local GraphQLModule = require(Parent.GraphQL)
local GraphQLError = GraphQLModule.GraphQLError
local VersionInfo = GraphQLModule.versionInfo
local _ = require(script.Parent.types)

local function createGraphQLError(Message, p1)
	-- upvalues: VersionInfo (copy), GraphQLError (copy)
	if VersionInfo.major >= 17 then
		return GraphQLError.new(Message, p1)
	else
		return GraphQLError.new(Message, if typeof(p1) == "table" then p1.nodes else nil, if typeof(p1) == "table" then p1.source else nil, if typeof(p1) == "table" then p1.positions else nil, if typeof(p1) == "table" then p1.path else nil, if typeof(p1) == "table" then p1.originalError else nil, if typeof(p1) == "table" then p1.extensions else nil)
	end
end

return {
	createGraphQLError = createGraphQLError,
	relocatedError = function(OriginalError, p1)
		-- upvalues: createGraphQLError (copy)
		return createGraphQLError(OriginalError.message, {
			nodes = OriginalError.nodes,
			source = OriginalError.source,
			positions = OriginalError.positions,
			path = if p1 == nil then OriginalError.path else p1,
			originalError = OriginalError,
			extensions = OriginalError.extensions
		})
	end
}