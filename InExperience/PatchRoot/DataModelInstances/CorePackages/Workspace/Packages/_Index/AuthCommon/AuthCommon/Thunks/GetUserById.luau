-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local PromiseModule = require(AuthCommon.Parent.Promise)
local GetUserByIdRequestModule = require(AuthCommon.Http.Requests.GetUserByIdRequest)

return function(p1, p2)
	-- upvalues: GetUserByIdRequestModule (copy), PromiseModule (copy)
	return GetUserByIdRequestModule(p1, p2):andThen(function(Result)
		-- upvalues: PromiseModule (upval)
		if not Result or not Result.responseBody then
			return PromiseModule.reject()
		end
		local ResponseBody = Result.responseBody
		
		if ResponseBody == nil then
			return PromiseModule.reject()
		else
			return PromiseModule.resolve(ResponseBody)
		end
	end)
end