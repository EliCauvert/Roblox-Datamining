-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.3ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local DiagnosticsModule = require(script:FindFirstAncestor("ViewRecycler").Core.Diagnostics)
local Frozen = table.freeze({})

local function validCapacity(Capacity: number): boolean --[[ Line: 64 | Recovered 1 call inlined by the compiler ]]
	return Capacity == nil or Capacity >= 0 and Capacity % 1 == 0
end

local function appendChange(List, Evict, ViewType, A, B, C) --[[ Line: 68 | Recovered 12 calls inlined by the compiler ]]
	table.insert(List, {
		Evict,
		ViewType,
		A,
		B,
		C
	})
end

return function(p1)
	-- upvalues: DiagnosticsModule (copy), FFlagViewRecyclerReact084 (copy), Frozen (copy), FFlagViewRecyclerReact08 (copy), appendChange (copy), validCapacity (copy)
	local Adapter = p1.adapter
	local Tbl = {}
	local Tbl1 = {}
	local Flag = false
	local Flag1 = false
	local Batch = Adapter.batch or function(Callback: () -> ())
		Callback()
	end
	
	local function poolFor(ViewType)
		-- upvalues: Tbl (copy)
		local Entry = Tbl[ViewType]
		
		if Entry == nil then
			Entry = { first = 1, last = 0, viewType = ViewType, items = {} }
			Tbl[ViewType] = Entry
		end
		return Entry
	end
	
	local function forget(Key)
		-- upvalues: Tbl1 (copy)
		Tbl1[Key] = nil
	end
	
	local function notify(Action, ViewType, OccupiedDelta, VacantDelta, TotalDelta)
		-- upvalues: p1 (copy)
		if p1.onPoolChanged ~= nil then
			p1.onPoolChanged({
				action = Action,
				viewType = ViewType,
				occupiedDelta = OccupiedDelta,
				vacantDelta = VacantDelta,
				totalDelta = TotalDelta
			})
		end
	end
	
	local function finalize(p2, CreateResults, p3, Enabled)
		-- upvalues: Adapter (copy), Batch (copy), notify (copy)
		if (p2 == nil or #p2 == 0) and (#CreateResults == 0 and (p3 == nil or #p3 == 0 or Adapter.onCreated == nil)) then
			return true, nil
		else
			local v1 = nil
			
			local function captureFailure(p4, p5) --[[ Line: 121 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: v1 (ref)
				if not p4 and v1 == nil then
					v1 = p5
				end
			end
			
			local Packed = table.pack(pcall(Batch, function()
				-- upvalues: p2 (copy), notify (upval), v1 (ref), Enabled (copy), CreateResults (copy), Adapter (upval), p3 (copy), captureFailure (copy)
				if p2 ~= nil then
					for _, Value in p2 do
						local Success, Result = pcall(notify, Value[1], Value[2], Value[3], Value[4], Value[5])
						
						if not Success and v1 == nil then
							v1 = Result
						end
					end
				end
				if Enabled ~= false and #CreateResults > 0 and Adapter.onEvicted ~= nil then
					local Success1, Result1 = pcall(Adapter.onEvicted, CreateResults)
					captureFailure(Success1, Result1)
				end
				for _, CreateResult in CreateResults do
					local Success2, Result2 = pcall(Adapter.destroy, CreateResult)
					
					if not Success2 and v1 == nil then
						v1 = Result2
					end
				end
				if p3 ~= nil and #p3 > 0 and Adapter.onCreated ~= nil then
					local Success3, Result3 = pcall(Adapter.onCreated, p3)
					captureFailure(Success3, Result3)
				end
				if v1 ~= nil then
					error(v1, 0)
				end
			end))
			
			return Packed[1], Packed[2]
		end
	end
	
	local function trimPoolExcess(p4, Capacity, List, p5)
		-- upvalues: Tbl1 (copy), DiagnosticsModule (upval), appendChange (upval)
		while Capacity < p4.last - p4.first + 1 do
			local Item = p4.items[p4.first]
			p4.items[p4.first] = nil
			p4.first += 1
			Tbl1[Item] = nil
			table.insert(List, Item)
			
			if p5 ~= nil then
				appendChange(p5, DiagnosticsModule.PoolAction.Evict, p4.viewType, 0, -1, -1)
			end
		end
	end
	
	local function uniformDirectReuse(Releases, Entry)
		-- upvalues: Tbl1 (copy)
		local CountReleases = #Releases
		
		if CountReleases == 0 or CountReleases ~= #Entry then
			return nil
		end
		local ViewType = Entry[1].viewType
		
		for i = 2, CountReleases do
			if Entry[i].viewType ~= ViewType then
				return nil
			end
		end
		for i, Releas in Releases do
			local Entry1 = Tbl1[Releas]
			
			if Entry1 == nil or not Entry1.active then
				error("RecyclingScope: can only release an active view", 3)
			end
			if Entry1.viewType ~= ViewType then
				return nil
			end
			for i1 = 1, i - 1 do
				if Releases[i1] == Releas then
					error("RecyclingScope: cannot release one view more than once", 3)
				end
			end
		end
		local Buffer = table.create(CountReleases)
		
		for i = 1, CountReleases do
			Buffer[i] = Releases[CountReleases - i + 1]
		end
		return { releasedCount = 0, acquired = Buffer }
	end
	
	local EvictDestroyedVacancies = if FFlagViewRecyclerReact084 then function(List)
		-- upvalues: Adapter (copy), p1 (copy), Tbl (copy), Tbl1 (copy), DiagnosticsModule (upval), Flag1 (ref), finalize (copy), appendChange (upval)
		local IsDestroyedFunction = Adapter.isDestroyed
		
		if IsDestroyedFunction == nil or #List == 0 then return end
		local Items = {}
		local T = if p1.onPoolChanged == nil then nil else {}
		local T1 = {}
		
		for _, Value in List do
			local Entry = Tbl[Value.viewType]
			
			if Entry ~= nil and not T1[Value.viewType] then
				T1[Value.viewType] = true
				local First = Entry.first
				
				for i = Entry.first, Entry.last do
					local Item = Entry.items[i]
					Entry.items[i] = nil
					
					if IsDestroyedFunction(Item) then
						Tbl1[Item] = nil
						table.insert(Items, Item)
						
						if T ~= nil then
							appendChange(T, DiagnosticsModule.PoolAction.Evict, Entry.viewType, 0, -1, -1)
						end
					else
						Entry.items[First] = Item
						First += 1
					end
				end
				Entry.last = First - 1
			end
		end
		if #Items > 0 then
			Flag1 = true
			local FinalizeResult, FinalizeResult2 = finalize(T, Items, nil)
			Flag1 = false
			
			if not FinalizeResult then
				error(FinalizeResult2, 0)
			end
		end
	end else nil
	local Tbl2 = {}
	local Tbl3 = {}
	
	local function exchangeWithoutCreation(Releases, Requests, p6)
		-- upvalues: Tbl1 (copy), Tbl2 (copy), DiagnosticsModule (upval), Frozen (upval), Tbl3 (copy), Tbl (copy), appendChange (upval)
		if #Requests == 0 then
			for _, Releas in Releases do
				local Entry = Tbl1[Releas]
				
				if Entry == nil or not Entry.active then
					table.clear(Tbl2)
					error("RecyclingScope: can only release an active view", 3)
				end
				if Tbl2[Releas] then
					table.clear(Tbl2)
					error("RecyclingScope: cannot release one view more than once", 3)
				end
				Tbl2[Releas] = true
			end
			table.clear(Tbl2)
			
			for _, Releas in Releases do
				local Entry = Tbl1[Releas]
				Entry.active = false
				local Pool = Entry.pool
				Pool.last += 1
				Pool.items[Pool.last] = Releas
				
				if p6 ~= nil then
					appendChange(p6, DiagnosticsModule.PoolAction.Release, Entry.viewType, -1, 1, 0)
				end
			end
			return { acquired = Frozen, releasedCount = #Releases }
		else
			if #Releases ~= 0 then
				return nil
			end
			local Flag = true
			
			for _, Request in Requests do
				local ViewType = Request.viewType
				local Entry = Tbl3[ViewType]
				
				if Entry == nil then
					local Entry1 = Tbl[ViewType]
					Entry = if Entry1 == nil then 0 else Entry1.last - Entry1.first + 1
				end
				if Entry == 0 then
					Flag = false
					break
				else
					Tbl3[ViewType] = Entry - 1
				end
			end
			table.clear(Tbl3)
			
			if not Flag then
				return nil
			end
			local Buffer = table.create(#Requests)
			
			for i, Request1 in Requests do
				local Entry = Tbl[Request1.viewType]
				local Item = Entry.items[Entry.last]
				Entry.items[Entry.last] = nil
				Entry.last -= 1
				Tbl1[Item].active = true
				Buffer[i] = Item
				
				if p6 ~= nil then
					appendChange(p6, DiagnosticsModule.PoolAction.Acquire, Request1.viewType, 1, -1, 0)
				end
			end
			return { releasedCount = 0, acquired = Buffer }
		end
	end
	
	return {
		bind = function(p7)
			-- upvalues: Flag (ref), Flag1 (ref), FFlagViewRecyclerReact084 (upval), Adapter (copy), uniformDirectReuse (copy), FFlagViewRecyclerReact08 (upval), p1 (copy), Tbl (copy), trimPoolExcess (copy), finalize (copy), EvictDestroyedVacancies (ref), exchangeWithoutCreation (copy), Frozen (upval), Tbl1 (copy), DiagnosticsModule (upval), poolFor (copy), appendChange (upval), validCapacity (upval)
			assert(not Flag, "RecyclingScope: cannot bind after disposal")
			assert(not Flag1, "RecyclingScope: cannot bind reentrantly")
			local Capacity: number = p7.capacity
			assert(validCapacity(Capacity), "RecyclingScope: capacity must be a non-negative integer")
			local Releases = p7.releases
			local Requests = p7.requests
			local UniformDirectReuseResult = nil
			local v2 = nil
			
			if FFlagViewRecyclerReact084 then
				v2 = nil
				
				if Adapter.isDestroyed ~= nil then
					for _, Releas in Releases do
						if Adapter.isDestroyed(Releas) then
							local v3 = v2 or {}
							v3[Releas] = true
							v2 = v3
						end
					end
				end
				UniformDirectReuseResult = if v2 == nil then uniformDirectReuse(Releases, Requests) else nil
			else
				v2 = nil
				
				if FFlagViewRecyclerReact08 then
					v2 = nil
					
					if Adapter.isDestroyed ~= nil then
						for _, Releas in Releases do
							if Adapter.isDestroyed(Releas) then
								local v4 = v2 or {}
								v4[Releas] = true
								v2 = v4
							end
						end
					end
					UniformDirectReuseResult = if v2 == nil then uniformDirectReuse(Releases, Requests) else nil
				else
					UniformDirectReuseResult = uniformDirectReuse(Releases, Requests)
				end
			end
			if UniformDirectReuseResult == nil then
				if FFlagViewRecyclerReact084 then
					EvictDestroyedVacancies(Requests)
				end
				local T = if p1.onPoolChanged == nil then nil else {}
				local ExchangeWithoutCreationResult = if FFlagViewRecyclerReact084 then if v2 == nil then exchangeWithoutCreation(Releases, Requests, T) else nil elseif FFlagViewRecyclerReact08 then if v2 == nil then exchangeWithoutCreation(Releases, Requests, T) else nil else exchangeWithoutCreation(Releases, Requests, T)
				
				if ExchangeWithoutCreationResult == nil then
					Flag1 = true
					local T2 = {}
					local T3 = {}
					
					for _, Releas in Releases do
						local Entry = Tbl1[Releas]
						
						if Entry == nil or not Entry.active then
							Flag1 = false
							error("RecyclingScope: can only release an active view", 2)
						end
						if T3[Releas] then
							Flag1 = false
							error("RecyclingScope: cannot release one view more than once", 2)
						end
						T3[Releas] = true
						
						if not (if FFlagViewRecyclerReact084 then v2 ~= nil and v2[Releas] else FFlagViewRecyclerReact08) or not FFlagViewRecyclerReact084 and (v2 == nil or not v2[Releas]) then
							local List = T2[Entry.viewType]
							
							if List == nil then
								List = {}
								T2[Entry.viewType] = List
							end
							table.insert(List, Releas)
						end
					end
					local T1 = {}
					local T4 = {}
					local T5 = {}
					local T6 = {}
					local CreateResults = {}
					local T7 = {}
					local Success, Result = pcall(function()
						-- upvalues: Requests (copy), T2 (copy), T4 (copy), T6 (copy), T1 (copy), Tbl (upval), T5 (copy), Adapter (upval), Tbl1 (upval), T7 (copy), CreateResults (copy)
						for i, Request in Requests do
							local Entry = T2[Request.viewType]
							local Removed = if Entry == nil then nil else table.remove(Entry)
							
							if Removed ~= nil then
								T4[i] = Removed
								T6[Removed] = true
								continue
							end
							local Entry1 = T1[Request.viewType]
							
							if Entry1 == nil then
								local Entry11 = Tbl[Request.viewType]
								Entry1 = if Entry11 == nil then 0 else Entry11.last - Entry11.first + 1
							end
							if Entry1 > 0 then
								T1[Request.viewType] = Entry1 - 1
								T5[i] = true
							else
								T1[Request.viewType] = 0
								local NewAdapter = Adapter.create(Request.viewType)
								assert(Tbl1[NewAdapter] == nil and not T7[NewAdapter], "RecyclingScope: create must return a new view")
								T7[NewAdapter] = true
								CreateResults[i] = NewAdapter
							end
						end
					end)
					
					if not Success then
						finalize(nil, CreateResults, nil, false)
						Flag1 = false
						error(Result, 0)
					end
					local Data = {
						releasedCount = 0,
						acquired = if #Requests == 0 then Frozen else table.create(#Requests)
					}
					local T8 = if p1.onPoolChanged == nil then nil else {}
					local List1 = {}
					
					for _, Releas in Releases do
						if FFlagViewRecyclerReact084 then
							if v2 ~= nil and v2[Releas] then
								local Entry = Tbl1[Releas]
								Tbl1[Releas] = nil
								table.insert(List1, Releas)
								
								if T8 ~= nil then
									appendChange(T8, DiagnosticsModule.PoolAction.Evict, Entry.viewType, -1, 0, -1)
								end
							elseif not T6[Releas] then
								local Entry = Tbl1[Releas]
								Entry.active = false
								local Pool = Entry.pool
								Pool.last += 1
								Pool.items[Pool.last] = Releas
								Data.releasedCount += 1
								
								if T8 ~= nil then
									appendChange(T8, DiagnosticsModule.PoolAction.Release, Entry.viewType, -1, 1, 0)
								end
							end
						else
							if FFlagViewRecyclerReact08 then
								if v2 ~= nil and v2[Releas] then
									local Entry = Tbl1[Releas]
									Tbl1[Releas] = nil
									table.insert(List1, Releas)
									
									if T8 ~= nil then
										appendChange(T8, DiagnosticsModule.PoolAction.Evict, Entry.viewType, -1, 0, -1)
									end
								elseif not T6[Releas] then
									local Entry = Tbl1[Releas]
									Entry.active = false
									local Pool = Entry.pool
									Pool.last += 1
									Pool.items[Pool.last] = Releas
									Data.releasedCount += 1
									
									if T8 ~= nil then
										appendChange(T8, DiagnosticsModule.PoolAction.Release, Entry.viewType, -1, 1, 0)
									end
								end
							elseif not T6[Releas] then
								local Entry = Tbl1[Releas]
								Entry.active = false
								local Pool = Entry.pool
								Pool.last += 1
								Pool.items[Pool.last] = Releas
								Data.releasedCount += 1
								
								if T8 ~= nil then
									appendChange(T8, DiagnosticsModule.PoolAction.Release, Entry.viewType, -1, 1, 0)
								end
							end
						end
					end
					for i, Request in Requests do
						local Entry = T4[i]
						
						if Entry == nil and T5[i] then
							local Entry1 = Tbl[Request.viewType]
							Entry = Entry1.items[Entry1.last]
							Entry1.items[Entry1.last] = nil
							Entry1.last -= 1
							Tbl1[Entry].active = true
							
							if T8 ~= nil then
								appendChange(T8, DiagnosticsModule.PoolAction.Acquire, Request.viewType, 1, -1, 0)
							end
						elseif Entry == nil then
							Entry = CreateResults[i]
							Tbl1[Entry] = {
								active = true,
								viewType = Request.viewType,
								pool = poolFor(Request.viewType)
							}
							
							if T8 ~= nil then
								appendChange(T8, DiagnosticsModule.PoolAction.Create, Request.viewType, 1, 0, 1)
							end
						end
						table.insert(Data.acquired, Entry)
					end
					local Capacity1 = p7.capacity
					
					if Capacity1 ~= nil then
						for _, Value2 in Tbl do
							trimPoolExcess(Value2, Capacity1, List1, T8)
						end
					end
					local List2 = {}
					
					for _, CreateResult in CreateResults do
						table.insert(List2, CreateResult)
					end
					local FinalizeResult3, FinalizeResult2_2 = finalize(T8, List1, List2)
					Flag1 = false
					
					if not FinalizeResult3 then
						error(FinalizeResult2_2, 0)
					end
					return Data
				else
					local Frozen1 = Frozen
					local Capacity2 = p7.capacity
					
					if Capacity2 ~= nil then
						Frozen1 = {}
						
						for _, Value1 in Tbl do
							trimPoolExcess(Value1, Capacity2, Frozen1, T)
						end
					end
					Flag1 = true
					local FinalizeResult1, FinalizeResult2_1 = finalize(T, Frozen1, nil)
					Flag1 = false
					
					if not FinalizeResult1 then
						error(FinalizeResult2_1, 0)
					end
					return ExchangeWithoutCreationResult
				end
			else
				local Capacity3 = p7.capacity
				
				if Capacity3 ~= nil then
					local T = {}
					local T1 = if p1.onPoolChanged == nil then nil else {}
					
					for _, Value in Tbl do
						trimPoolExcess(Value, Capacity3, T, T1)
					end
					if #T > 0 then
						Flag1 = true
						local FinalizeResult, FinalizeResult2 = finalize(T1, T, nil)
						Flag1 = false
						
						if not FinalizeResult then
							error(FinalizeResult2, 0)
						end
					end
				end
				return UniformDirectReuseResult
			end
		end,
		dispose = function()
			-- upvalues: Flag (ref), Flag1 (ref), p1 (copy), Tbl1 (copy), Tbl (copy), DiagnosticsModule (upval), finalize (copy), appendChange (upval)
			if Flag then return end
			assert(not Flag1, "RecyclingScope: cannot dispose during bind")
			Flag = true
			local List = {}
			local T = if p1.onPoolChanged == nil then nil else {}
			
			for i, Value in Tbl1 do
				table.insert(List, i)
				
				if T ~= nil then
					table.insert(T, { viewType = Value.viewType, occupied = Value.active })
				end
			end
			table.clear(Tbl1)
			table.clear(Tbl)
			local Buffer = if T == nil then nil else table.create(#List)
			
			if Buffer ~= nil then
				for _, Value in T do
					appendChange(Buffer, DiagnosticsModule.PoolAction.Evict, Value.viewType, if Value.occupied then -1 else 0, if Value.occupied then 0 else -1, -1)
				end
			end
			local FinalizeResult, FinalizeResult2 = finalize(Buffer, List, nil)
			
			if not FinalizeResult then
				error(FinalizeResult2, 0)
			end
		end
	}
end