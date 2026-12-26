-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local PromiseModule = require(Parent.Promise)
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({
	path = "v2/stream-notifications/clear-unread",
	base = require(Parent.Http).Url.NOTIFICATION_URL
})

return function(Callback)
	-- upvalues: NewResult (copy), PromiseModule (copy)
	return Callback(NewResult(), "POST", { postBody = "{}" }):andThen(function(Result)
		-- upvalues: PromiseModule (upval)
		if Result.responseCode == 200 then
			return PromiseModule.resolve()
		else
			return PromiseModule.reject()
		end
	end, function(p1)
		-- upvalues: PromiseModule (upval)
		return PromiseModule.reject(p1)
	end)
end