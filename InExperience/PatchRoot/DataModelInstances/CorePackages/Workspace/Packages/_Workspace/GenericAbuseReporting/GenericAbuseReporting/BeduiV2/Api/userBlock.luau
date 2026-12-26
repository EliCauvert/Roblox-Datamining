-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Url = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.Http).Url

return {
	blockUser = function(Callback, p1)
		-- upvalues: Url (copy)
		return Callback(`{Url.APIS_URL}user-blocking-api/v1/users/{p1}/block-user`, "POST")
	end,
	unblockUser = function(Callback, p1)
		-- upvalues: Url (copy)
		return Callback(`{Url.APIS_URL}user-blocking-api/v1/users/{p1}/unblock-user`, "POST")
	end,
	isBlockedUser = function(Callback, p1)
		-- upvalues: Url (copy)
		return Callback(`{Url.APIS_URL}user-blocking-api/v1/users/{p1}/is-blocked`, "GET")
	end
}