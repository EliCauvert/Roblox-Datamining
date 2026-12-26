-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local PromiseModule = require(AuthCommon.Parent.Promise)
local LogoutFromAllSessionsAndReauthenticateRequestModule = require(AuthCommon.Http.Requests.LogoutFromAllSessionsAndReauthenticateRequest)

return function(p1)
	-- upvalues: LogoutFromAllSessionsAndReauthenticateRequestModule (copy), PromiseModule (copy)
	return LogoutFromAllSessionsAndReauthenticateRequestModule(p1):andThen(function(Result)
		-- upvalues: PromiseModule (upval)
		return PromiseModule.resolve(Result.responseBody)
	end):catch(function(Err)
		-- upvalues: PromiseModule (upval)
		if Err.data then
			return PromiseModule.reject(Err.data.errorCode)
		elseif Err.StatusCode then
			return PromiseModule.reject({ Err.StatusCode })
		else
			return PromiseModule.reject()
		end
	end)
end