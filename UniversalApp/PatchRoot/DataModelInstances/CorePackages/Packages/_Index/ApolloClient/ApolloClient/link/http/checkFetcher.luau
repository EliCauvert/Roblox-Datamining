-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent.Parent
local Boolean = require(Parent.Parent.LuauPolyfill).Boolean
local InvariantError = require(Parent.jsutils.invariant).InvariantError

return {
	checkFetcher = function(p1)
		-- upvalues: Boolean (copy), InvariantError (copy)
		if not Boolean.toJSBoolean(p1) and typeof(_G.fetch) == "nil" then
			error(InvariantError.new("\n\"fetch\" has not been found globally and no fetcher has been configured. To fix this, install a fetch package (like https://www.npmjs.com/package/cross-fetch), instantiate the fetcher, and pass it into your HttpLink constructor. For example:\n\nimport fetch from 'cross-fetch';\nimport { ApolloClient, HttpLink } from '@apollo/client';\nconst client = new ApolloClient({\n  link: new HttpLink({ uri: '/graphql', fetch })\n});\n    "))
		end
	end
}