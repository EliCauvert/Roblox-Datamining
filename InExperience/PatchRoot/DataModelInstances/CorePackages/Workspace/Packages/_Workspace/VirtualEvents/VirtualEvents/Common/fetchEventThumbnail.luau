-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UrlBuilder = require(script:FindFirstAncestor("VirtualEvents").Parent.UrlBuilder).UrlBuilder

return function(Callback, Id, p1)
	-- upvalues: UrlBuilder (copy)
	return Callback(UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/{id}")({ id = Id }), "GET"):andThen(function(Result)
		-- upvalues: p1 (copy)
		local MediaId = Result.responseBody and Result.responseBody.thumbnails and Result.responseBody.thumbnails[1] and Result.responseBody.thumbnails[1].mediaId or nil
		
		return if MediaId then "rbxassetid://" .. MediaId else p1
	end, function()
		-- upvalues: p1 (copy)
		return p1
	end)
end