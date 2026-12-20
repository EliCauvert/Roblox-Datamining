local Parent = script:FindFirstAncestor("Data").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local CreateQueryStoreModule = require(script.Parent.createQueryStore)
local Frozen = table.freeze({})

return function(p1, p2)
	-- upvalues: RuntimeHostModule (copy), CreateQueryStoreModule (copy), SignalsModule (copy), Frozen (copy), PromiseModule (copy)
	local QueryStoreModule = CreateQueryStoreModule(p1 or RuntimeHostModule.getRuntimeHost(), {
		timeToLiveSec = p2.timeToLiveSec,
		requestTimeoutSec = p2.requestTimeoutSec
	})
	local t = {}
	
	local function keyOf(p3): string
		-- upvalues: p2 (copy)
		local List = { p2.name }
		
		for _, keyField in p2.keyFields do
			table.insert(List, (tostring(p3[keyField])))
		end
		return table.concat(List, "\31")
	end
	
	local function edit(p4, p5, p6)
		-- upvalues: keyOf (copy), QueryStoreModule (copy)
		local KeyOfResult = keyOf(p4)
		local DataResult = QueryStoreModule.entry(KeyOfResult).data(false)
		
		if DataResult == nil then return end
		local List = {}
		local Flag = false
		
		for _, id in DataResult.ids do
			if id == p5 then
				Flag = true
			end
			if id ~= p5 or p6 then
				table.insert(List, id)
			end
		end
		if p6 and not Flag then
			table.insert(List, p5)
		end
		QueryStoreModule.entry(KeyOfResult).write({
			ids = List,
			next = DataResult.next,
			meta = DataResult.meta,
			received = DataResult.received
		})
	end
	
	local function queryRequest(Next, p7)
		-- upvalues: p2 (copy)
		return {
			send = function()
				-- upvalues: p7 (copy), p2 (upval), Next (copy)
				return p2.send(if p7 or not p2.firstPage then Next else p2.firstPage(Next))
			end,
			apply = function(p8, p9)
				-- upvalues: p2 (upval), p7 (copy), Next (copy)
				local ItemsResult = p2.items(p8)
				
				if p2.populate then
					p2.populate(ItemsResult)
				end
				local Copy = if p7 and p9 then table.clone(p9.ids) else {}
				local t = {}
				
				for _, value in Copy do
					t[value] = true
				end
				for _, value1 in ItemsResult do
					local ItemKeyResult = p2.itemKey(value1)
					
					if not t[ItemKeyResult] then
						t[ItemKeyResult] = true
						table.insert(Copy, ItemKeyResult)
					end
				end
				local Received = #ItemsResult + (if p7 and p9 then p9.received else 0)
				local HasMore = if p2.hasMore then p2.hasMore(p8) else nil
				
				return {
					ids = Copy,
					next = if p2.nextRequest and HasMore ~= false then p2.nextRequest(Next, p8, Received) else nil,
					meta = if p7 and p9 then p9.meta elseif p2.meta then p2.meta(p8) else nil,
					received = Received
				}
			end
		}
	end
	
	local function build(p10)
		-- upvalues: keyOf (copy), QueryStoreModule (copy), SignalsModule (upval), Frozen (upval), queryRequest (copy), PromiseModule (upval)
		local KeyOfResult = keyOf(p10)
		local DataFunction = QueryStoreModule.entry(KeyOfResult).data
		local Signal, Signal2 = SignalsModule.createSignal(false)
		
		local function _(p11)
			-- upvalues: DataFunction (copy)
			return (DataFunction(p11))
		end
		
		return {
			ids = SignalsModule.createComputed(function(p11)
				-- upvalues: DataFunction (copy), Frozen (upval)
				local DataResult = DataFunction(p11)
				
				return if DataResult then DataResult.ids else Frozen
			end),
			meta = SignalsModule.createComputed(function(p11)
				-- upvalues: DataFunction (copy)
				local DataResult = DataFunction(p11)
				
				return if DataResult then DataResult.meta else nil
			end),
			status = QueryStoreModule.status(KeyOfResult),
			hasMore = SignalsModule.createComputed(function(p11): boolean
				-- upvalues: DataFunction (copy)
				local DataResult = DataFunction(p11)
				
				return DataResult ~= nil and DataResult.next ~= nil
			end),
			isLoadingMore = Signal,
			fetch = function()
				-- upvalues: QueryStoreModule (upval), KeyOfResult (copy), queryRequest (upval), p10 (copy)
				return QueryStoreModule.fetchIfNeeded(KeyOfResult, (queryRequest(p10, false))):andThen(function() end)
			end,
			loadMore = function()
				-- upvalues: DataFunction (copy), Signal (copy), QueryStoreModule (upval), KeyOfResult (copy), PromiseModule (upval), Signal2 (copy), queryRequest (upval)
				local DataResult = DataFunction(false)
				
				if DataResult == nil or DataResult.next == nil or Signal(false) or QueryStoreModule.isInFlight(KeyOfResult) then
					return PromiseModule.resolve()
				else
					Signal2(true)
					
					return QueryStoreModule.fetchIfNeeded(KeyOfResult, queryRequest(DataResult.next, true), { shouldForce = true }):andThen(function()
						-- upvalues: Signal2 (upval)
						Signal2(false)
					end, function(p11)
						-- upvalues: Signal2 (upval), PromiseModule (upval)
						Signal2(false)
						
						return PromiseModule.reject(p11)
					end)
				end
			end,
			refresh = function()
				-- upvalues: QueryStoreModule (upval), KeyOfResult (copy), PromiseModule (upval), queryRequest (upval), p10 (copy)
				return if QueryStoreModule.isInFlight(KeyOfResult) then PromiseModule.resolve() else QueryStoreModule.fetchIfNeeded(KeyOfResult, queryRequest(p10, false), { shouldForce = true }):andThen(function() end)
			end
		}
	end
	
	return {
		get = function(p10)
			-- upvalues: keyOf (copy), t (ref), build (copy)
			local KeyOfResult = keyOf(p10)
			local Entry = t[KeyOfResult]
			
			if Entry == nil then
				Entry = build(p10)
				t[KeyOfResult] = Entry
			end
			return Entry
		end,
		getAndFetch = function(p10)
			-- upvalues: keyOf (copy), t (ref), build (copy)
			local KeyOfResult = keyOf(p10)
			local Entry = t[KeyOfResult]
			
			if Entry == nil then
				Entry = build(p10)
				t[KeyOfResult] = Entry
			end
			Entry.fetch():catch(function() end)
			
			return Entry
		end,
		refetch = function(p10)
			-- upvalues: keyOf (copy), t (ref), QueryStoreModule (copy)
			local KeyOfResult = keyOf(p10)
			local Entry = t[KeyOfResult]
			
			if Entry and (QueryStoreModule.entry(KeyOfResult).data(false) ~= nil or QueryStoreModule.isInFlight(KeyOfResult)) then
				Entry.refresh():catch(function() end)
			end
		end,
		removeId = function(p10, p11)
			-- upvalues: edit (copy)
			edit(p10, p11, false)
		end,
		insertId = function(p10, p11)
			-- upvalues: edit (copy)
			edit(p10, p11, true)
		end,
		release = function(p10)
			-- upvalues: keyOf (copy), t (ref), QueryStoreModule (copy)
			local KeyOfResult = keyOf(p10)
			t[KeyOfResult] = nil
			QueryStoreModule.release(KeyOfResult)
		end,
		dispose = function()
			-- upvalues: t (ref), QueryStoreModule (copy)
			t = {}
			QueryStoreModule.dispose()
		end
	}
end