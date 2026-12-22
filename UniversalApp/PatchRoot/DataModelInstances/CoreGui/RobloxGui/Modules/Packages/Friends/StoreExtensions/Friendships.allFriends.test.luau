local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function page(Ids, NextCursor, HasMore)
	-- upvalues: EncodeJsonModule (copy)
	local PageItems = {}
	
	for _, id in Ids do
		table.insert(PageItems, { id = id })
	end
	return {
		ok = true,
		status = 200,
		body = EncodeJsonModule({
			PageItems = PageItems,
			NextCursor = NextCursor,
			HasMore = HasMore
		}),
		headers = {}
	}
end

local function _(p1, p2)
	-- upvalues: EncodeJsonModule (copy), page (copy)
	local List = {}
	p1.respond(function(p3)
		-- upvalues: EncodeJsonModule (upval), List (copy), p2 (copy), page (upval)
		if string.find(p3.url, "/friends/find", 1, true) then
			table.insert(List, p3.url)
			
			return p2[#List] or page({})
		else
			return {
				ok = true,
				status = 200,
				body = EncodeJsonModule({ data = {} }),
				headers = {}
			}
		end
	end)
	
	return List
end

local _ = function(p1)
	local Ids = {}
	
	for _, value in p1.getAllFriends(false) do
		table.insert(Ids, value.id)
	end
	return Ids
end

local _ = function(p2)
	-- upvalues: Friends (copy)
	p2.set.userId(1)
	
	return require(Friends.Generated.StateStores.FriendshipsStateStore).get()
end

DescribeFunction("Friendships all friends", function()
	-- upvalues: ItFunction (copy), Callback (copy), page (copy), EncodeJsonModule (copy), Friends (copy), ExpectFunction (copy), HostFlagsModule (copy)
	ItFunction("asks for 20 friends sorted by friendship score, then 50 from the cursor, while the response says more", function()
		-- upvalues: Callback (upval), page (upval), EncodeJsonModule (upval), Friends (upval), ExpectFunction (upval), HostFlagsModule (upval)
		local CallbackResult = Callback()
		local list = {
			page({ 10, 11 }, "c1", true),
			(page({ 11, 12 }, "c2", false))
		}
		local List = {}
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), List (copy), list (copy), page (upval)
			if string.find(p2.url, "/friends/find", 1, true) then
				table.insert(List, p2.url)
				
				return list[#List] or page({})
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		CallbackResult.set.userId(1)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.getAllFriends(false)
		CallbackResult.advance(0)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toContain("limit=" .. HostFlagsModule().FIntInitialFriendsPageSize)
		ExpectFunction(List[1]).toContain("userSort=" .. 1)
		local Ids = {}
		
		for _, value in GetResult.getAllFriends(false) do
			table.insert(Ids, value.id)
		end
		ExpectFunction(Ids).toEqual({ "10", "11" })
		GetResult.fetchMoreFriends()
		CallbackResult.advance(0)
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[2]).toContain("limit=" .. HostFlagsModule().FIntFriendsPageSize)
		ExpectFunction(List[2]).toContain("cursor=c1")
		local Ids1 = {}
		
		for _, value1 in GetResult.getAllFriends(false) do
			table.insert(Ids1, value1.id)
		end
		ExpectFunction(Ids1).toEqual({ "10", "11", "12" })
		GetResult.fetchMoreFriends()
		CallbackResult.advance(0)
		ExpectFunction(#List).toBe(2)
	end)
	ItFunction("follows a next cursor when the response has no HasMore", function()
		-- upvalues: Callback (upval), page (upval), EncodeJsonModule (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local list = { page({ 10 }, "c1", nil), (page({ 11 }, nil, nil)) }
		local List = {}
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), List (copy), list (copy), page (upval)
			if string.find(p2.url, "/friends/find", 1, true) then
				table.insert(List, p2.url)
				
				return list[#List] or page({})
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		CallbackResult.set.userId(1)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.getAllFriends(false)
		CallbackResult.advance(0)
		GetResult.fetchMoreFriends()
		CallbackResult.advance(0)
		ExpectFunction(#List).toBe(2)
		local Ids = {}
		
		for _, value in GetResult.getAllFriends(false) do
			table.insert(Ids, value.id)
		end
		ExpectFunction(Ids).toEqual({ "10", "11" })
	end)
	ItFunction("restarts at page one on a refetch", function()
		-- upvalues: Callback (upval), page (upval), EncodeJsonModule (upval), Friends (upval), ExpectFunction (upval), HostFlagsModule (upval)
		local CallbackResult = Callback()
		local list = {
			page({ 10 }, "c1", true),
			page({ 11 }, "c2", true),
			(page({ 12 }, "c3", true))
		}
		local List = {}
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), List (copy), list (copy), page (upval)
			if string.find(p2.url, "/friends/find", 1, true) then
				table.insert(List, p2.url)
				
				return list[#List] or page({})
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		CallbackResult.set.userId(1)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.getAllFriends(false)
		CallbackResult.advance(0)
		GetResult.fetchMoreFriends()
		CallbackResult.advance(0)
		GetResult.refetchAllFriends()
		CallbackResult.advance(0)
		ExpectFunction(#List).toBe(3)
		ExpectFunction(List[3]).toContain("limit=" .. HostFlagsModule().FIntInitialFriendsPageSize)
		ExpectFunction(List[3]).never.toContain("cursor=")
		local Ids = {}
		
		for _, value in GetResult.getAllFriends(false) do
			table.insert(Ids, value.id)
		end
		ExpectFunction(Ids).toEqual({ "12" })
	end)
	ItFunction("keeps every loaded page on a plain read after the data's TTL ran out", function()
		-- upvalues: Callback (upval), page (upval), EncodeJsonModule (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local list = { page({ 10 }, "c1", true), (page({ 11 }, nil, false)) }
		local List = {}
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), List (copy), list (copy), page (upval)
			if string.find(p2.url, "/friends/find", 1, true) then
				table.insert(List, p2.url)
				
				return list[#List] or page({})
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		CallbackResult.set.userId(1)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.getAllFriends(false)
		CallbackResult.advance(0)
		GetResult.fetchMoreFriends()
		CallbackResult.advance(0)
		CallbackResult.advance(7200)
		local Ids = {}
		
		for _, value in GetResult.getAllFriends(false) do
			table.insert(Ids, value.id)
		end
		ExpectFunction(Ids).toEqual({ "10", "11" })
		CallbackResult.advance(0)
		ExpectFunction(#List).toBe(2)
		local Ids1 = {}
		
		for _, value1 in GetResult.getAllFriends(false) do
			table.insert(Ids1, value1.id)
		end
		ExpectFunction(Ids1).toEqual({ "10", "11" })
	end)
	ItFunction("returns the same rows until the list or a friend changes", function()
		-- upvalues: Callback (upval), page (upval), EncodeJsonModule (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local list = { (page({ 10 }, nil, false)) }
		local List = {}
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), List (copy), list (copy), page (upval)
			if string.find(p2.url, "/friends/find", 1, true) then
				table.insert(List, p2.url)
				
				return list[#List] or page({})
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		CallbackResult.set.userId(1)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.getAllFriends(false)
		CallbackResult.advance(0)
		local AllFriends = GetResult.getAllFriends(false)
		ExpectFunction(GetResult.getAllFriends(false)).toBe(AllFriends)
		GetResult.applyPresences({ { userId = 10, userPresenceType = 1 } }, {})
		ExpectFunction(GetResult.getAllFriends(false)).never.toBe(AllFriends)
	end)
	ItFunction("keeps the friends shown when a next page fails", function()
		-- upvalues: Callback (upval), EncodeJsonModule (upval), page (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Count = 0
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), Count (ref), page (upval)
			if string.find(p2.url, "/friends/find", 1, true) then
				Count += 1
				
				return if Count == 1 then page({ 10 }, "c1", true) else { ok = false, status = 500, body = "", headers = {} }
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		CallbackResult.set.userId(1)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.getAllFriends(false)
		CallbackResult.advance(0)
		GetResult.fetchMoreFriends()
		CallbackResult.advance(0)
		ExpectFunction(Count).toBe(2)
		local Ids = {}
		
		for _, value in GetResult.getAllFriends(false) do
			table.insert(Ids, value.id)
		end
		ExpectFunction(Ids).toEqual({ "10" })
	end)
	ItFunction("reads a friend with no presence row as Offline and an online friend with their presence", function()
		-- upvalues: Callback (upval), page (upval), EncodeJsonModule (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local list = { (page({ 10, 11 }, nil, false)) }
		local List = {}
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), List (copy), list (copy), page (upval)
			if string.find(p2.url, "/friends/find", 1, true) then
				table.insert(List, p2.url)
				
				return list[#List] or page({})
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		CallbackResult.set.userId(1)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.applyPresences({
			{
				userId = 11,
				userPresenceType = "InGame",
				universeId = "7"
			}
		}, { ["11"] = 3 })
		GetResult.getAllFriends(false)
		CallbackResult.advance(0)
		local AllFriends = GetResult.getAllFriends(false)
		ExpectFunction(AllFriends[1].id).toBe("10")
		ExpectFunction(AllFriends[1].presence.userPresenceType).toBe("Offline")
		ExpectFunction(AllFriends[2].id).toBe("11")
		ExpectFunction(AllFriends[2].presence.userPresenceType).toBe("InGame")
		ExpectFunction(AllFriends[2].presence.universeId).toBe("7")
	end)
	ItFunction("empties the friends when the signed-in user changes", function()
		-- upvalues: Callback (upval), page (upval), EncodeJsonModule (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local list = { (page({ 10 }, nil, false)) }
		local List = {}
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), List (copy), list (copy), page (upval)
			if string.find(p2.url, "/friends/find", 1, true) then
				table.insert(List, p2.url)
				
				return list[#List] or page({})
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		CallbackResult.set.userId(1)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.getAllFriends(false)
		CallbackResult.advance(0)
		local Ids = {}
		
		for _, value in GetResult.getAllFriends(false) do
			table.insert(Ids, value.id)
		end
		ExpectFunction(Ids).toEqual({ "10" })
		CallbackResult.set.userId(2)
		local GetResult1 = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		ExpectFunction(GetResult1.getFriendStatus(false)).toEqual({})
		ExpectFunction(#GetResult1.getOnlineFriends(false)).toBe(0)
		local Ids1 = {}
		
		for _, value1 in GetResult1.getAllFriends(false) do
			table.insert(Ids1, value1.id)
		end
		ExpectFunction(Ids1).toEqual({})
	end)
	ItFunction("searches per text with its own 20 results, one list per text", function()
		-- upvalues: Callback (upval), EncodeJsonModule (upval), page (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p2)
			-- upvalues: EncodeJsonModule (upval), List (copy), page (upval)
			if string.find(p2.url, "/friends/search", 1, true) then
				table.insert(List, p2.url)
				
				return (page({
					if string.find(p2.url, "query=ann", 1, true) then 20 else 30
				}, nil, false))
			else
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule({ data = {} }),
					headers = {}
				}
			end
		end)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.searchFriends("ann", false)
		GetResult.searchFriends("bob", false)
		CallbackResult.advance(0)
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[1]).toContain("limit=" .. 20)
		ExpectFunction(List[1]).toContain("query=ann")
		ExpectFunction(GetResult.searchFriends("ann", false)[1].id).toBe("20")
		ExpectFunction(GetResult.searchFriends("bob", false)[1].id).toBe("30")
		ExpectFunction(#List).toBe(2)
	end)
	ItFunction("keeps each search's rows when reads alternate between queries", function()
		-- upvalues: Callback (upval), page (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.respond(function(p2)
			-- upvalues: page (upval)
			return (page({
				if string.find(p2.url, "query=ann", 1, true) then 20 else 30
			}, nil, false))
		end)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		CallbackResult.set.userId(1)
		GetResult.searchFriends("ann", false)
		GetResult.searchFriends("bob", false)
		CallbackResult.advance(0)
		local Ann = GetResult.searchFriends("ann", false)
		GetResult.searchFriends("bob", false)
		ExpectFunction(GetResult.searchFriends("ann", false)).toBe(Ann)
	end)
end)