local Parent = script:FindFirstAncestor("Data").Parent
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)
local CreateListStoreModule = require(Parent.Data.createListStore)
local CreateMutationModule = require(Parent.Data.createMutation)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local BuildRequestModule = require(Parent.HttpClient.buildRequest)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _()
	-- upvalues: PromiseModule (copy)
	local List = {}
	
	return List, function(Request)
		-- upvalues: PromiseModule (upval), List (copy)
		return PromiseModule.new(function(Resolve, Reject)
			-- upvalues: List (upval), Request (copy)
			table.insert(List, { request = Request, resolve = Resolve, reject = Reject })
		end)
	end
end

local function page(Ids, NextPageCursor)
	local Connections = {}
	
	for _, id in Ids do
		table.insert(Connections, { id = id, displayName = `user {id}` })
	end
	return {
		totalCount = 9,
		connections = Connections,
		nextPageCursor = NextPageCursor
	}
end

local function nextRequest(Tbl, p1)
	if p1.nextPageCursor == nil then
		return nil
	else
		local Copy = table.clone(Tbl)
		Copy.cursor = p1.nextPageCursor
		
		return Copy
	end
end

local function createConnections(p1, p2, Send)
	-- upvalues: CreateListStoreModule (copy), nextRequest (copy)
	return CreateListStoreModule(p1, {
		name = "ConnectionsByEntityId",
		keyFields = { "connectionType", "entityType", "entityId" },
		send = Send,
		items = function(p3)
			return p3.connections
		end,
		itemKey = function(p3): string
			return (tostring(p3.id))
		end,
		nextRequest = nextRequest,
		populate = function(List)
			-- upvalues: p2 (copy)
			local t = {}
			
			for _, value in List do
				t[tostring(value.id)] = value
			end
			p2.updateMany(t, false)
		end,
		meta = function(p3)
			return { totalConnections = p3.totalCount }
		end
	})
end

DescribeFunction("store declarations", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateEntityStoreModule (copy), PromiseModule (copy), createConnections (copy), ExpectFunction (copy), page (copy), nextRequest (copy), CreateListStoreModule (copy), BuildRequestModule (copy), CreateMutationModule (copy)
	ItFunction("pages a keyed list, populating the entity store before its ids publish", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), PromiseModule (upval), createConnections (upval), ExpectFunction (upval), page (upval)
		local CallbackResult = Callback()
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, { name = "Users" })
		local List = {}
		local Connections = createConnections(CallbackResult, EntityStoreModule, function(Request)
			-- upvalues: PromiseModule (upval), List (copy)
			return PromiseModule.new(function(Resolve, Reject)
				-- upvalues: List (upval), Request (copy)
				table.insert(List, { request = Request, resolve = Resolve, reject = Reject })
			end)
		end)
		local config = {
			connectionType = "Friends",
			entityType = "Game",
			entityId = "42"
		}
		local AndFetch = Connections.getAndFetch(config)
		ExpectFunction(AndFetch.status(false)).toBe("NotReady")
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].request).toEqual(config)
		List[1].resolve((page({ 1, 2 }, "c2")))
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "2" })
		ExpectFunction(AndFetch.status(false)).toBe("Ready")
		ExpectFunction(AndFetch.hasMore(false)).toBe(true)
		ExpectFunction(AndFetch.meta(false)).toEqual({ totalConnections = 9 })
		ExpectFunction(EntityStoreModule.get("1").data(false).displayName).toBe("user 1")
		ExpectFunction(Connections.get({
			connectionType = "Friends",
			entityType = "Game",
			entityId = "7"
		}).ids(false)).toEqual({})
		ExpectFunction(Connections.get(table.clone(config))).toBe(AndFetch)
		AndFetch.loadMore()
		AndFetch.loadMore()
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[2].request.cursor).toBe("c2")
		ExpectFunction(AndFetch.isLoadingMore(false)).toBe(true)
		List[2].resolve((page({ 2, 3 }, "c3")))
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "2", "3" })
		ExpectFunction(AndFetch.isLoadingMore(false)).toBe(false)
		local Flag = false
		AndFetch.loadMore():catch(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		List[3].reject({ responseCode = 500, errorMessage = "boom" })
		ExpectFunction(Flag).toBe(true)
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "2", "3" })
		ExpectFunction(AndFetch.status(false)).toBe("Failed")
		ExpectFunction(AndFetch.hasMore(false)).toBe(true)
		AndFetch.loadMore()
		ExpectFunction(#List).toBe(4)
		AndFetch.refresh()
		ExpectFunction(#List).toBe(4)
		List[4].resolve((page({ 4 }, "c4")))
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "2", "3", "4" })
		AndFetch.refresh()
		ExpectFunction(#List).toBe(5)
		ExpectFunction(List[5].request).toEqual(config)
		List[5].resolve((page({ 5 }, nil)))
		ExpectFunction(AndFetch.ids(false)).toEqual({ "5" })
		ExpectFunction(AndFetch.status(false)).toBe("Ready")
		ExpectFunction(AndFetch.hasMore(false)).toBe(false)
		AndFetch.loadMore()
		ExpectFunction(#List).toBe(5)
		Connections.dispose()
		EntityStoreModule.dispose()
	end)
	
	local function createHookedList(p3, Send, List)
		-- upvalues: nextRequest (upval), CreateListStoreModule (upval)
		local config = {
			name = "HookedConnections",
			keyFields = { "entityId" },
			send = Send,
			items = function(p4)
				return p4.connections
			end,
			itemKey = function(p4): string
				return (tostring(p4.id))
			end,
			nextRequest = nextRequest
		}
		
		for i, value in List do
			config[i] = value
		end
		return CreateListStoreModule(p3, config)
	end
	
	ItFunction("takes hasMore from the config's reader over the cursor rule, and keeps the cursor rule when it returns nil", function()
		-- upvalues: Callback (upval), PromiseModule (upval), createHookedList (copy), page (upval), ExpectFunction (upval)
		local List = {}
		local HookedList = createHookedList(Callback(), function(Request)
			-- upvalues: PromiseModule (upval), List (copy)
			return PromiseModule.new(function(Resolve, Reject)
				-- upvalues: List (upval), Request (copy)
				table.insert(List, { request = Request, resolve = Resolve, reject = Reject })
			end)
		end, {
			hasMore = function(p4)
				return p4.HasMore
			end
		})
		local AndFetch = HookedList.getAndFetch({ entityId = "1" })
		local C2 = page({ 1 }, "c2")
		C2.HasMore = false
		List[1].resolve(C2)
		ExpectFunction(AndFetch.hasMore(false)).toBe(false)
		AndFetch.loadMore()
		ExpectFunction(#List).toBe(1)
		local C21 = page({ 1 }, "c2")
		C21.HasMore = true
		AndFetch.refresh()
		List[2].resolve(C21)
		ExpectFunction(AndFetch.hasMore(false)).toBe(true)
		AndFetch.loadMore()
		ExpectFunction(List[3].request.cursor).toBe("c2")
		List[3].resolve((page({ 2 }, "c3")))
		ExpectFunction(AndFetch.hasMore(false)).toBe(true)
		AndFetch.refresh()
		List[4].resolve((page({ 1 }, nil)))
		ExpectFunction(AndFetch.hasMore(false)).toBe(false)
		HookedList.dispose()
	end)
	ItFunction("runs firstPage on the first page and on refresh only, and sends what it returns", function()
		-- upvalues: Callback (upval), PromiseModule (upval), createHookedList (copy), ExpectFunction (upval), page (upval)
		local List = {}
		local HookedList = createHookedList(Callback(), function(Request)
			-- upvalues: PromiseModule (upval), List (copy)
			return PromiseModule.new(function(Resolve, Reject)
				-- upvalues: List (upval), Request (copy)
				table.insert(List, { request = Request, resolve = Resolve, reject = Reject })
			end)
		end, {
			firstPage = function(Tbl)
				local Copy = table.clone(Tbl)
				Copy.limit = 20
				
				return Copy
			end
		})
		local AndFetch = HookedList.getAndFetch({ entityId = "1" })
		ExpectFunction(List[1].request.limit).toBe(20)
		List[1].resolve((page({ 1 }, "c2")))
		AndFetch.loadMore()
		ExpectFunction(List[2].request.cursor).toBe("c2")
		ExpectFunction(List[2].request.limit).toBe(nil)
		List[2].resolve((page({ 2 }, "c3")))
		AndFetch.refresh()
		ExpectFunction(List[3].request.limit).toBe(20)
		HookedList.dispose()
	end)
	ItFunction("pages by the raw received count and sends the first page's empty cursor on fetch and refresh", function()
		-- upvalues: Callback (upval), PromiseModule (upval), CreateListStoreModule (upval), BuildRequestModule (upval), ExpectFunction (upval), page (upval)
		local List = {}
		
		local function send(Request)
			-- upvalues: PromiseModule (upval), List (copy)
			return PromiseModule.new(function(Resolve, Reject)
				-- upvalues: List (upval), Request (copy)
				table.insert(List, { request = Request, resolve = Resolve, reject = Reject })
			end)
		end
		
		local List1 = {}
		local config = {
			name = "GetConnectionsByCount",
			method = "GET",
			base = "games",
			path = "/v1/connections",
			retry = false,
			shouldSendAnalytics = false,
			pagination = {
				requestField = "cursor",
				token = { loadedCount = true, totalPath = "totalCount" }
			}
		}
		local ListStoreModule = CreateListStoreModule(Callback(), {
			name = "ConnectionsByCount",
			keyFields = { "entityId" },
			send = function(p4)
				-- upvalues: send (copy), BuildRequestModule (upval), config (copy)
				return send(BuildRequestModule.firstRequest(config, p4))
			end,
			items = function(p4)
				return p4.connections
			end,
			itemKey = function(p4): string
				return (tostring(p4.id))
			end,
			nextRequest = function(p4, p5, p6)
				-- upvalues: List1 (copy), BuildRequestModule (upval), config (copy)
				table.insert(List1, p6)
				
				return BuildRequestModule.nextRequest(config, p4, p5, nil, p6)
			end
		})
		local AndFetch = ListStoreModule.getAndFetch({ entityId = "42" })
		ExpectFunction(List[1].request.cursor).toBe("")
		List[1].resolve((page({ 1, 2 }, nil)))
		ExpectFunction(AndFetch.hasMore(false)).toBe(true)
		AndFetch.loadMore()
		ExpectFunction(List[2].request.cursor).toBe("2")
		List[2].resolve((page({ 2, 3 }, nil)))
		ExpectFunction(List1).toEqual({ 2, 4 })
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "2", "3" })
		AndFetch.loadMore()
		ExpectFunction(List[3].request.cursor).toBe("4")
		List[3].resolve((page({ 1, 2 }, nil)))
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "2", "3" })
		ExpectFunction(AndFetch.hasMore(false)).toBe(true)
		AndFetch.loadMore()
		ExpectFunction(List[4].request.cursor).toBe("6")
		List[4].resolve({
			totalCount = 9,
			connections = { { id = 4 }, { id = 5 }, { id = 6 } }
		})
		ExpectFunction(List1[4]).toBe(9)
		ExpectFunction(AndFetch.hasMore(false)).toBe(false)
		AndFetch.refresh()
		ExpectFunction(List[5].request.cursor).toBe("")
		List[5].resolve((page({ 1 }, nil)))
		ExpectFunction(List1[5]).toBe(1)
		ListStoreModule.dispose()
	end)
	ItFunction("takes an optimistic patch back on failure, keeps it on success, and edits a list after success", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), PromiseModule (upval), CreateMutationModule (upval), ExpectFunction (upval), createConnections (upval), page (upval)
		local CallbackResult = Callback()
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, { name = "Favorites", resolver = { canMutate = true } })
		EntityStoreModule.update("1", { isFavorited = false })
		local List = {}
		local List1 = List
		
		local function send(Request)
			-- upvalues: PromiseModule (upval), List (copy)
			return PromiseModule.new(function(Resolve, Reject)
				-- upvalues: List (upval), Request (copy)
				table.insert(List, { request = Request, resolve = Resolve, reject = Reject })
			end)
		end
		
		local Config = nil
		local UpdateFavorite = CreateMutationModule({
			name = "UpdateFavorite",
			send = send,
			record = {
				store = EntityStoreModule,
				key = function(p4)
					return p4.universeId
				end
			},
			optimistic = function(p4)
				return { isFavorited = p4.isFavorited }, { universeId = p4.universeId }
			end,
			onFailure = function(Err, Snapshot)
				-- upvalues: Config (ref)
				Config = { err = Err, snapshot = Snapshot }
				
				return { reason = "unavailable" }
			end
		})
		local v1 = nil
		local UpdateFavoriteResult = UpdateFavorite({ universeId = "1", isFavorited = true })
		ExpectFunction(UpdateFavoriteResult.status(false)).toEqual({ type = "pending" })
		UpdateFavoriteResult.promise:catch(function(Err)
			-- upvalues: v1 (ref)
			v1 = Err
		end)
		ExpectFunction(EntityStoreModule.getOptimistic("1").data(false).isFavorited).toBe(true)
		List1[1].reject({ responseCode = 503, errorMessage = "unavailable" })
		ExpectFunction(v1.responseCode).toBe(503)
		ExpectFunction(Config.err.responseCode).toBe(503)
		ExpectFunction(Config.snapshot).toEqual({ universeId = "1" })
		ExpectFunction(UpdateFavoriteResult.status(false)).toEqual({
			type = "error",
			rejection = { reason = "unavailable" },
			err = { responseCode = 503, errorMessage = "unavailable" }
		})
		ExpectFunction(EntityStoreModule.getOptimistic("1").data(false).isFavorited).toBe(false)
		local UpdateFavoriteResult1 = UpdateFavorite({ universeId = "1", isFavorited = true })
		List1[2].resolve({})
		ExpectFunction(UpdateFavoriteResult1.status(false)).toEqual({ type = "success", record = { isFavorited = true } })
		ExpectFunction(EntityStoreModule.getOptimistic("1").data(false).isFavorited).toBe(true)
		ExpectFunction(EntityStoreModule.get("1").data(false).isFavorited).toBe(true)
		local EntityStoreModule1 = CreateEntityStoreModule(CallbackResult, { name = "Users" })
		local List2 = {}
		local Connections = createConnections(CallbackResult, EntityStoreModule1, function(Request)
			-- upvalues: PromiseModule (upval), List2 (copy)
			return PromiseModule.new(function(Resolve, Reject)
				-- upvalues: List2 (upval), Request (copy)
				table.insert(List2, { request = Request, resolve = Resolve, reject = Reject })
			end)
		end)
		local config = {
			connectionType = "Friends",
			entityType = "Game",
			entityId = "42"
		}
		local AndFetch = Connections.getAndFetch(config)
		List2[1].resolve((page({ 1, 2, 3 }, nil)))
		CreateMutationModule({
			name = "UnfriendTargetUserId",
			send = send,
			afterSuccess = {
				function(p4)
					-- upvalues: Connections (copy), config (copy)
					Connections.removeId(config, p4.targetUserId)
				end
			}
		})({ targetUserId = "2" })
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "2", "3" })
		List1[3].resolve({})
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "3" })
		Connections.insertId(config, "4")
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "3", "4" })
		AndFetch.refresh()
		List2[2].resolve((page({ 1, 3 }, nil)))
		ExpectFunction(AndFetch.ids(false)).toEqual({ "1", "3" })
		Connections.dispose()
		EntityStoreModule1.dispose()
		EntityStoreModule.dispose()
	end)
	ItFunction("stops a write the guard rejects: nothing sent or patched, the status carries the rejection", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), PromiseModule (upval), CreateMutationModule (upval), ExpectFunction (upval)
		local EntityStoreModule = CreateEntityStoreModule(Callback(), { name = "Favorites", resolver = { canMutate = true } })
		EntityStoreModule.update("1", { canFavorite = false })
		local List = {}
		local Flag = false
		local v1 = CreateMutationModule({
			name = "UpdateFavorite",
			send = function(Request)
				-- upvalues: PromiseModule (upval), List (copy)
				return PromiseModule.new(function(Resolve, Reject)
					-- upvalues: List (upval), Request (copy)
					table.insert(List, { request = Request, resolve = Resolve, reject = Reject })
				end)
			end,
			record = {
				store = EntityStoreModule,
				key = function(p4)
					return p4.universeId
				end
			},
			guard = function(_, p4)
				return if p4 and not p4.canFavorite then { reason = "cannotFavorite" } else nil
			end,
			optimistic = function(_, _)
				-- upvalues: Flag (ref)
				Flag = true
				
				return { isFavorited = true }, nil
			end,
			onFailure = function(_, _)
				-- upvalues: Flag (ref)
				Flag = true
				
				return { reason = "failed" }
			end
		})({ universeId = "1" })
		local v2 = nil
		v1.promise:catch(function(Err)
			-- upvalues: v2 (ref)
			v2 = Err
		end)
		ExpectFunction(#List).toBe(0)
		ExpectFunction(Flag).toBe(false)
		ExpectFunction(v2).toEqual({ reason = "cannotFavorite" })
		ExpectFunction(v1.status(false)).toEqual({
			type = "error",
			rejection = { reason = "cannotFavorite" }
		})
		EntityStoreModule.dispose()
	end)
end)