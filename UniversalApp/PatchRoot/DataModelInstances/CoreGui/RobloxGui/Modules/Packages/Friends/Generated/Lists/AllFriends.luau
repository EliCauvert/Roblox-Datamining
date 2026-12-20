local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent
local CreateListStoreModule = require(Parent.Data.createListStore)
local NextRequestFunction = require(Parent.HttpClient.buildRequest).nextRequest
local FriendsRequestsModule = require(Friends.Generated.FriendsRequests)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)

return require(Parent.Host.hostScoped)("Friends.AllFriends", function(p1)
	-- upvalues: CreateListStoreModule (copy), HostFlagsModule (copy), FriendsRequestsModule (copy), NextRequestFunction (copy)
	return CreateListStoreModule(p1, {
		name = "AllFriends",
		keyFields = { "userId" },
		firstPage = function(Tbl)
			-- upvalues: HostFlagsModule (upval)
			local Copy = table.clone(Tbl)
			Copy.limit = HostFlagsModule().FIntInitialFriendsPageSize
			Copy.userSort = 1
			
			return Copy
		end,
		send = function(p2)
			-- upvalues: FriendsRequestsModule (upval)
			return (FriendsRequestsModule.GetFindFriendsPage(p2))
		end,
		items = function(p2)
			return p2.PageItems or {}
		end,
		itemKey = function(p2): string
			return (tostring(p2.id))
		end,
		nextRequest = function(p2, p3)
			-- upvalues: NextRequestFunction (upval), FriendsRequestsModule (upval), HostFlagsModule (upval)
			local NextRequestResult = NextRequestFunction(FriendsRequestsModule.definitions.GetFindFriendsPage, p2, p3)
			
			if NextRequestResult == nil then
				return nil
			else
				NextRequestResult.limit = HostFlagsModule().FIntFriendsPageSize
				NextRequestResult.userSort = 1
				
				return NextRequestResult
			end
		end,
		hasMore = function(p2)
			-- upvalues: NextRequestFunction (upval), FriendsRequestsModule (upval)
			local HasMore = p2.HasMore
			
			return if typeof(HasMore) == "boolean" then HasMore else NextRequestFunction(FriendsRequestsModule.definitions.GetFindFriendsPage, nil, p2) ~= nil
		end
	})
end)