-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local PromiseModule = require(Parent.Promise)
local HttpService = game:GetService("HttpService")
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({
	path = "notifications/v1/report-notification",
	base = require(Parent.Http).Url.APIS_URL
})

return function(Callback, NotificationId)
	-- upvalues: PromiseModule (copy), NewResult (copy), HttpService (copy)
	if NotificationId == nil or NotificationId == "" then
		return PromiseModule.reject()
	else
		return Callback(NewResult(), "POST", {
			postBody = HttpService:JSONEncode({ notificationId = NotificationId })
		}):andThen(function(Result)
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