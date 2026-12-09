local Parent = script:FindFirstAncestor("GameInvite").Parent
local DataHydrationModule = require(Parent.DataHydration)
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url

local function _(p1): string
	-- upvalues: Url (copy)
	return `{Url.APIS_URL}private-servers-api-v2/v2/private-servers/{p1}/members`
end

local function decodeFriendsAllowed(p1)
	local FriendsAllowed = if type(p1) == "table" then p1.friendsAllowed else nil
	
	if type(FriendsAllowed) ~= "boolean" then
		error("VIP server permissions have no friendsAllowed", 0)
	end
	return FriendsAllowed
end

return function(p1)
	-- upvalues: DataHydrationModule (copy), HttpClientModule (copy), Url (copy), decodeFriendsAllowed (copy), PromiseModule (copy)
	local Network = if p1 then p1.network else nil
	local DataResolver = DataHydrationModule.createDataResolver({
		supportsMultiGet = false,
		supportsMutations = true,
		cache = DataHydrationModule.createDataCache(),
		fetchFn = function(p2, _)
			-- upvalues: HttpClientModule (upval), Url (upval), Network (copy)
			return HttpClientModule.asPromise(HttpClientModule.fetch({
				method = "GET",
				analyticsKey = "private-servers-api-v2.members.get",
				url = `{Url.APIS_URL}private-servers-api-v2/v2/private-servers/{p2}/members`,
				network = Network,
				decode = function(p3)
					local t = {}
					local FriendsAllowed = if type(p3) == "table" then p3.friendsAllowed else nil
					
					if type(FriendsAllowed) ~= "boolean" then
						error("VIP server permissions have no friendsAllowed", 0)
					end
					t.friendsAllowed = FriendsAllowed
					
					return t
				end
			}))
		end
	})
	
	return {
		getAndFetchFriendsAllowed = function(p2)
			-- upvalues: DataResolver (copy)
			return (DataResolver.getOptimisticAndFetchItem(tostring(p2), function(): boolean
				return true
			end))
		end,
		setFriendsAllowed = function(p2, FriendsAllowed)
			-- upvalues: DataResolver (copy), HttpClientModule (upval), Url (upval), Network (copy), decodeFriendsAllowed (upval), PromiseModule (upval)
			local Text = tostring(p2)
			DataResolver.setMutation(Text, { friendsAllowed = FriendsAllowed })
			
			return HttpClientModule.asPromise(HttpClientModule.fetch({
				method = "PATCH",
				analyticsKey = "private-servers-api-v2.members.patch",
				url = `{Url.APIS_URL}private-servers-api-v2/v2/private-servers/{p2}/members`,
				body = { friendsAllowed = FriendsAllowed },
				network = Network,
				decode = decodeFriendsAllowed
			})):andThen(function(Result)
				-- upvalues: DataResolver (upval), Text (copy)
				DataResolver.setMutation(Text, { friendsAllowed = Result })
				DataResolver.commitMutation(Text)
				
				return Result
			end, function(p3)
				-- upvalues: DataResolver (upval), Text (copy), PromiseModule (upval)
				DataResolver.clearMutation(Text)
				
				return PromiseModule.reject(p3)
			end)
		end,
		dispose = DataResolver.dispose
	}
end