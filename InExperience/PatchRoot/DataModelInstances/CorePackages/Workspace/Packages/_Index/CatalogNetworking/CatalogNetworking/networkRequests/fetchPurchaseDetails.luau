-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")
local LookApiUrlModule = require(script:FindFirstAncestor("CatalogNetworking").LOOK_API_URL)

return function(Callback, Assets)
	-- upvalues: HttpService (copy), LookApiUrlModule (copy)
	return Callback(LookApiUrlModule, "POST", { postBody = HttpService:JSONEncode({ assets = Assets }) }):andThen(function(Result)
		return Result.responseBody
	end):catch(function(Err)
		warn("[CatalogNetworking] fetchPurchaseDetails failed:", (tostring(Err)))
		
		return nil
	end)
end