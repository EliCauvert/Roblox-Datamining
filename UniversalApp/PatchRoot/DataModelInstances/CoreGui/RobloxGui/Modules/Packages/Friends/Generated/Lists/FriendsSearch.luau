local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent
local CreateListStoreModule = require(Parent.Data.createListStore)
local HostScopedModule = require(Parent.Host.hostScoped)
local FriendsRequestsModule = require(Friends.Generated.FriendsRequests)

return HostScopedModule("Friends.FriendsSearch", function(p1)
	-- upvalues: CreateListStoreModule (copy), FriendsRequestsModule (copy)
	return CreateListStoreModule(p1, {
		name = "FriendsSearch",
		keyFields = { "userId", "query" },
		firstPage = function(Tbl)
			local Copy = table.clone(Tbl)
			Copy.limit = 20
			
			return Copy
		end,
		send = function(p2)
			-- upvalues: FriendsRequestsModule (upval)
			return (FriendsRequestsModule.GetFriendsSearch(p2))
		end,
		items = function(p2)
			return p2.PageItems or {}
		end,
		itemKey = function(p2): string
			return (tostring(p2.id))
		end
	})
end)