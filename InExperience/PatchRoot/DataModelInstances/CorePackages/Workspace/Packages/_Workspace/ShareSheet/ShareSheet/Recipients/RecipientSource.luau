-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local RecipientSource = {
	ChatInbox = "chatInbox",
	OneToOneFriends = "oneToOneFriends",
	SchoolInviteCandidates = "schoolInviteCandidates"
}
local T = {}

for _, Value in RecipientSource do
	T[Value] = true
end
return {
	RecipientSource = RecipientSource,
	DefaultRecipientSource = RecipientSource.ChatInbox,
	isValidRecipientSource = function(p1): boolean
		-- upvalues: T (copy)
		return T[p1] == true
	end
}