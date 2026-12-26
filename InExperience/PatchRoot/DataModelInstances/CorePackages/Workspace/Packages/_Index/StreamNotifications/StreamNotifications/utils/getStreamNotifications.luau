-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local PromiseModule = require(Parent.Promise)
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({
	path = "v2/stream-notifications/get-recent",
	base = require(Parent.Http).Url.NOTIFICATION_URL,
	query = { maxRows = "{maxRows}", startIndex = "{startIndex}" }
})

return function(Callback, p1, p2)
	-- upvalues: NewResult (copy), PromiseModule (copy)
	return Callback(NewResult({ maxRows = p1 or 10, startIndex = p2 or 0 }), "GET"):andThen(function(Result)
		-- upvalues: PromiseModule (upval)
		local ResponseBody = Result.responseBody or nil
		
		if Result.responseCode == 200 and ResponseBody ~= nil then
			return PromiseModule.resolve(ResponseBody)
		else
			return PromiseModule.reject()
		end
	end, function(p3)
		-- upvalues: PromiseModule (upval)
		return PromiseModule.reject(p3)
	end)
end