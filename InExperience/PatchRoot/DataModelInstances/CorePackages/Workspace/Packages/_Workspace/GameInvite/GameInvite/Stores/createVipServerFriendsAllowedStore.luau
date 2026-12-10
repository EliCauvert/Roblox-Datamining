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

local function decodePermissions(p1)
	local FriendsAllowed = if type(p1) == "table" then p1.friendsAllowed else nil
	
	if type(FriendsAllowed) ~= "boolean" then
		error("VIP server permissions have no friendsAllowed", 0)
	end
	local MemberUserIds = p1.memberUserIds
	
	if type(MemberUserIds) ~= "table" then
		error("VIP server permissions have no memberUserIds", 0)
	end
	return {
		friendsAllowed = FriendsAllowed,
		memberUserIds = MemberUserIds
	}
end

local _ = function(p1)
	return function(p2)
		-- upvalues: p1 (copy)
		local Add = if type(p2) == "table" then p2.add else nil
		
		if type(Add) == "table" then
			for _, value in Add do
				if value.userId == p1 and type(value.outcome) == "string" then
					return value.outcome
				end
			end
		end
		error(`VIP server member add has no outcome for {p1}`, 0)
	end
end

return function(p3)
	-- upvalues: DataHydrationModule (copy), HttpClientModule (copy), Url (copy), decodePermissions (copy), decodeFriendsAllowed (copy), PromiseModule (copy)
	local Network = if p3 then p3.network else nil
	local DataResolver = DataHydrationModule.createDataResolver({
		supportsMultiGet = false,
		supportsMutations = true,
		cache = DataHydrationModule.createDataCache(),
		fetchFn = function(p4, _)
			-- upvalues: HttpClientModule (upval), Url (upval), Network (copy), decodePermissions (upval)
			return HttpClientModule.asPromise(HttpClientModule.fetch({
				method = "GET",
				analyticsKey = "private-servers-api-v2.members.get",
				url = `{Url.APIS_URL}private-servers-api-v2/v2/private-servers/{p4}/members`,
				network = Network,
				decode = decodePermissions
			}))
		end
	})
	local t = {}
	
	return {
		getAndFetchFriendsAllowed = function(p4)
			-- upvalues: DataResolver (copy)
			return (DataResolver.getOptimisticAndFetchItem(tostring(p4), function(): boolean
				return true
			end))
		end,
		setFriendsAllowed = function(p4, FriendsAllowed)
			-- upvalues: DataResolver (copy), HttpClientModule (upval), Url (upval), Network (copy), decodeFriendsAllowed (upval), PromiseModule (upval)
			local Text = tostring(p4)
			DataResolver.setMutation(Text, { friendsAllowed = FriendsAllowed })
			
			return HttpClientModule.asPromise(HttpClientModule.fetch({
				method = "PATCH",
				analyticsKey = "private-servers-api-v2.members.patch",
				url = `{Url.APIS_URL}private-servers-api-v2/v2/private-servers/{p4}/members`,
				body = { friendsAllowed = FriendsAllowed },
				network = Network,
				decode = decodeFriendsAllowed
			})):andThen(function(Result)
				-- upvalues: DataResolver (upval), Text (copy)
				DataResolver.setMutation(Text, { friendsAllowed = Result })
				DataResolver.commitMutation(Text)
				
				return Result
			end, function(p5)
				-- upvalues: DataResolver (upval), Text (copy), PromiseModule (upval)
				DataResolver.clearMutation(Text)
				
				return PromiseModule.reject(p5)
			end)
		end,
		needsMemberAdd = function(p4, Value): boolean
			-- upvalues: DataResolver (copy), t (copy)
			local Text = tostring(p4)
			local DataResult = DataResolver.getOptimisticCachedItem(Text).data(false)
			local Entry = t[Text]
			
			return DataResult ~= nil and not DataResult.friendsAllowed and DataResult.memberUserIds ~= nil and (not Entry or not Entry[Value]) and table.find(DataResult.memberUserIds, Value) == nil
		end,
		addMember = function(p4, UserId)
			-- upvalues: HttpClientModule (upval), Url (upval), Network (copy), PromiseModule (upval), t (copy)
			return HttpClientModule.asPromise(HttpClientModule.fetch({
				method = "PATCH",
				analyticsKey = "private-servers-api-v2.members.patch",
				url = `{Url.APIS_URL}private-servers-api-v2/v2/private-servers/{p4}/members`,
				body = { add = { UserId } },
				network = Network,
				decode = function(p5)
					-- upvalues: UserId (copy)
					local Add = if type(p5) == "table" then p5.add else nil
					
					if type(Add) == "table" then
						for _, value in Add do
							if value.userId == UserId and type(value.outcome) == "string" then
								return value.outcome
							end
						end
					end
					error(`VIP server member add has no outcome for {UserId}`, 0)
				end
			})):andThen(function(Result)
				-- upvalues: PromiseModule (upval), p4 (copy), t (upval), UserId (copy)
				if Result == "Added" or Result == "AlreadyMember" then
					local Text = tostring(p4)
					t[Text] = t[Text] or {}
					t[Text][UserId] = true
					
					return nil
				else
					return PromiseModule.reject(`VIP server member add returned {Result}`)
				end
			end)
		end,
		dispose = DataResolver.dispose
	}
end