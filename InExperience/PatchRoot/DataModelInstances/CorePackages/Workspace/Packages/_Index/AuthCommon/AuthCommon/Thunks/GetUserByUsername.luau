-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local PromiseModule = require(AuthCommon.Parent.Promise)
local PostGetUserByUsernameModule = require(AuthCommon.Http.Requests.PostGetUserByUsername)

return function(p1, p2)
	-- upvalues: PostGetUserByUsernameModule (copy), PromiseModule (copy)
	return function()
		-- upvalues: PostGetUserByUsernameModule (upval), p1 (copy), p2 (copy), PromiseModule (upval)
		return PostGetUserByUsernameModule(p1, p2):andThen(function(Result)
			-- upvalues: PromiseModule (upval)
			if not Result or not Result.responseBody then
				return PromiseModule.reject()
			end
			local Data = Result.responseBody.data
			
			if Data == nil or #Data == 0 then
				return PromiseModule.reject()
			else
				return PromiseModule.resolve(Data[1])
			end
		end)
	end
end