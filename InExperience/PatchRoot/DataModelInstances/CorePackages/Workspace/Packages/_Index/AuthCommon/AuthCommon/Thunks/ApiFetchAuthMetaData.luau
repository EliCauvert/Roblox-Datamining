-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local PromiseModule = require(AuthCommon.Parent.Promise)
local GetAuthMetaDataModule = require(AuthCommon.Http.Requests.GetAuthMetaData)

return function(p1)
	-- upvalues: GetAuthMetaDataModule (copy), PromiseModule (copy)
	return GetAuthMetaDataModule(p1):andThen(function(Result)
		-- upvalues: PromiseModule (upval)
		if Result and Result.responseBody then
			return PromiseModule.resolve(Result.responseBody)
		else
			return PromiseModule.reject()
		end
	end, function(p2)
		-- upvalues: PromiseModule (upval)
		return PromiseModule.reject({ p2.StatusCode })
	end)
end