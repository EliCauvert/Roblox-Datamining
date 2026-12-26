-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("ToastNotification").Parent
local HttpService = game:GetService("HttpService")
local HttpRequestModule = require(Parent.HttpRequest)
local Url = require(Parent.Http).Url

return function(p1, p2)
	-- upvalues: HttpRequestModule (copy), Url (copy), HttpService (copy)
	return HttpRequestModule.config({
		maxRetryCount = 0,
		requestFunction = HttpRequestModule.requestFunctions.HttpRbxApi
	})(string.format("%s/users/%s/%s-friend-request", Url.FRIEND_URL, tostring(p1), if p2 then "accept" else "decline"), "POST", { postBody = HttpService:JSONEncode({}) })
end