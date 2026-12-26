-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Url = require(script:FindFirstAncestor("AuthCommon").Parent.Http).Url

return function(Callback, p1)
	-- upvalues: Url (copy)
	return Callback(string.format("%suniverses/v1/places/%d/universe", Url.APIS_URL, p1), "GET"):andThen(function(Result)
		-- upvalues: p1 (copy)
		if Result and Result.responseBody and Result.responseBody.universeId then
			return Result.responseBody.universeId
		else
			error("Failed to get universeId from placeId: " .. tostring(p1))
		end
	end)
end