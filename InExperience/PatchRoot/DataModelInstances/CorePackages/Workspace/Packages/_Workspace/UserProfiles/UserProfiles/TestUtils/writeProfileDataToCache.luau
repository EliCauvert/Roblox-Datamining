-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local QueriesModule = require(UserProfiles.Common.Queries)
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.ApolloClient)

return function(p1, List, p2)
	-- upvalues: QueriesModule (copy), CryoModule (copy)
	local Query = if p2 and p2.query then p2.query else QueriesModule.userProfilesAllNamesByUserIds
	
	for Id, Value in List do
		p1:writeQuery({
			variables = { userIds = Id },
			query = Query,
			data = {
				userProfiles = {
					{
						__typename = "UserProfile",
						platformProfileId = "",
						id = Id,
						names = CryoModule.Dictionary.join({
							__typename = "Names",
							alias = "",
							contactName = "",
							displayName = "",
							username = "",
							platformName = ""
						}, Value)
					}
				}
			}
		})
	end
end