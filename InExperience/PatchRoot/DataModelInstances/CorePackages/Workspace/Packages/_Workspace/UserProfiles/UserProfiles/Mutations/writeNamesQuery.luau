-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script:FindFirstAncestor("UserProfiles").Parent.ApolloClient)

return function(p1)
	local UserId = p1.userId
	local Names = p1.names
	p1.client:writeQuery({
		variables = { userIds = { UserId } },
		query = p1.query,
		data = {
			userProfiles = {
				{
					__typename = "UserProfile",
					id = UserId,
					names = {
						__typename = "Names",
						combinedName = if Names.alias == "" then if Names.contactName == "" then if Names.displayName == "" then Names.username else Names.displayName else Names.contactName else Names.alias,
						alias = Names.alias,
						contactName = Names.contactName,
						displayName = Names.displayName,
						username = Names.username
					}
				}
			}
		}
	})
end