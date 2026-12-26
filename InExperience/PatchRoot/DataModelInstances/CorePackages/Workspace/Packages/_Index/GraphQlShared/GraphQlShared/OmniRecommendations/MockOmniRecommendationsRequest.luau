-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PromiseModule = require(script:FindFirstAncestor("GraphQlShared").Parent.Promise)

return {
	SuccessfulRequest = function(ResponseBody)
		-- upvalues: PromiseModule (copy)
		return function(_, _, _, _, _)
			-- upvalues: ResponseBody (copy), PromiseModule (upval)
			return PromiseModule.resolve({
				responseCode = 200,
				responseTimeMs = 480,
				isJSONValid = true,
				ResponseBody,
				responseBody = ResponseBody
			})
		end
	end
}