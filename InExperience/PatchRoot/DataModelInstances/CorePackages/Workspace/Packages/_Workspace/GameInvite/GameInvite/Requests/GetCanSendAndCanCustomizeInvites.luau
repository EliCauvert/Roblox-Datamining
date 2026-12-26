-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Url = require(script:FindFirstAncestor("GameInvite").Parent.Http).Url

return function(Callback, Trigger, RecipientUserId)
	-- upvalues: Url (copy)
	local QueryString = Url:makeQueryString({
		RecipientUserId = RecipientUserId,
		Trigger = Trigger,
		PlaceId = game.PlaceId
	})
	
	return Callback(string.format("%snotifications/v1/can-prompt-experience-invite?%s", Url.APIS_URL, QueryString), "GET")
end