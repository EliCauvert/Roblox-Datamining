-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local PromiseModule = require(Parent.Promise)
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({
	path = "v2/stream-notifications/action/{notificationId}/{actionPath}",
	base = require(Parent.Http).Url.NOTIFICATION_URL
})

return function(Callback, NotificationId, ActionPath)
	-- upvalues: PromiseModule (copy), NewResult (copy)
	if NotificationId == nil or NotificationId == "" or ActionPath == nil or ActionPath == "" then
		return PromiseModule.reject()
	else
		return Callback(NewResult({ notificationId = NotificationId, actionPath = ActionPath }), "POST", { postBody = "{}" }):andThen(function(Result)
			-- upvalues: PromiseModule (upval)
			if Result.responseCode == 200 then
				return PromiseModule.resolve()
			else
				return PromiseModule.reject()
			end
		end, function(_)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.reject()
		end)
	end
end