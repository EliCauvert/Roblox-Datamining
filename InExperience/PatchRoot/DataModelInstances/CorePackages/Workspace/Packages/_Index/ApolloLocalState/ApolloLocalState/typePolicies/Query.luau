-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("ApolloLocalState").Parent
local _ = require(Parent.ApolloClient)
local CryoModule = require(Parent.Cryo)
local MergeListsWithoutDuplicatesModule = require(script.Parent.utils.mergeListsWithoutDuplicates)

return {
	fields = {
		omniFeedItem = {},
		profilesInsightsByUserIds = {
			read = function(_, _, p1)
				local References = {}
				
				for _, UserId in pairs(p1.args.userIds) do
					local Reference = p1:toReference({ __typename = "ProfileInsights", targetUserId = UserId })
					table.insert(References, Reference)
					
					if not p1:canRead(Reference) then
						return nil
					end
				end
				return References
			end
		},
		userProfiles = {
			read = function(_, _, p2)
				local References = {}
				
				for _, UserId in p2.args.userIds do
					local Reference = p2:toReference({ __typename = "UserProfile", id = UserId })
					table.insert(References, Reference)
					
					if not p2:canRead(Reference) then
						return nil
					end
				end
				return References
			end
		},
		allFriendsByUserId = {
			keyArgs = { "userId", "sort" },
			merge = function(_, p3, p4)
				-- upvalues: MergeListsWithoutDuplicatesModule (copy), CryoModule (copy)
				if not p3 then
					return p4
				elseif p3.nextCursor == p4.curCursor then
					return CryoModule.Dictionary.join(p4, {
						friends = MergeListsWithoutDuplicatesModule(p3 and p3.friends, p4 and p4.friends, "__ref")
					})
				else
					return p3
				end
			end
		},
		onlineFriendsByUserId = {
			keyArgs = { "userId", "sort" },
			read = function(_, p3, p4)
				-- upvalues: CryoModule (copy)
				return if p3 then CryoModule.List.filter(p3, function(p5): boolean
					-- upvalues: p4 (copy)
					local UserPresenceType = p4:readField("userPresenceType", (p4:readField("presence", p5)))
					
					return UserPresenceType and UserPresenceType ~= "Offline"
				end) else p3
			end
		}
	}
}