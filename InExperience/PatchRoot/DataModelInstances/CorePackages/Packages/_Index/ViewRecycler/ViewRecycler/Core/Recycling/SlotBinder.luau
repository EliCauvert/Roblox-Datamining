-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local _ = require(script:FindFirstAncestor("ViewRecycler").Core.Recycling.RecyclingScope)
local Frozen = table.freeze({})
local Frozen1 = table.freeze({ entered = Frozen, updated = Frozen, departed = Frozen })

return function(p1)
	-- upvalues: FFlagViewRecyclerReact084 (copy), FFlagViewRecyclerReact08 (copy), Frozen1 (copy), Frozen (copy)
	local RecyclingScope = p1.recyclingScope
	local PrepareDesiredAssignmentFunction = p1.prepareDesiredAssignment
	local Name = nil
	Name = if FFlagViewRecyclerReact084 then p1.name or "SlotBinder" elseif FFlagViewRecyclerReact08 then p1.name or "SlotBinder" else nil
	local Tbl = {}
	local Frozens = {}
	local Flag = false
	local Tbl1 = {}
	local Tbl2 = {}
	local Tbl3 = {}
	local MakeAssignment = nil
	MakeAssignment = if FFlagViewRecyclerReact084 then function(p2)
		-- upvalues: PrepareDesiredAssignmentFunction (copy)
		if PrepareDesiredAssignmentFunction == nil then
			return table.freeze({ key = p2.key, value = p2.value })
		else
			local PrepareDesiredAssignmentResult = PrepareDesiredAssignmentFunction(p2)
			
			return table.freeze({
				key = PrepareDesiredAssignmentResult.key,
				value = PrepareDesiredAssignmentResult.value
			})
		end
	end elseif FFlagViewRecyclerReact08 then function(p2)
		-- upvalues: PrepareDesiredAssignmentFunction (copy)
		if PrepareDesiredAssignmentFunction == nil then
			return table.freeze({ key = p2.key, value = p2.value })
		else
			local PrepareDesiredAssignmentResult = PrepareDesiredAssignmentFunction(p2)
			
			return table.freeze({
				key = PrepareDesiredAssignmentResult.key,
				value = PrepareDesiredAssignmentResult.value
			})
		end
	end else function(Key, Value)
		-- upvalues: PrepareDesiredAssignmentFunction (copy)
		if PrepareDesiredAssignmentFunction == nil then
			return table.freeze({ key = Key, value = Value })
		else
			local PrepareDesiredAssignmentResult = PrepareDesiredAssignmentFunction({ key = Key, value = Value })
			
			return table.freeze({
				key = PrepareDesiredAssignmentResult.key,
				value = PrepareDesiredAssignmentResult.value
			})
		end
	end
	
	local function requestFor(ViewType) --[[ Line: 122 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Frozens (copy)
		local Frozen = Frozens[ViewType]
		
		if Frozen == nil then
			Frozen = table.freeze({ viewType = ViewType })
			Frozens[ViewType] = Frozen
		end
		return Frozen
	end
	
	local function apply(List2, List3)
		-- upvalues: Flag (ref), Tbl (copy), Tbl1 (copy), Tbl2 (copy), FFlagViewRecyclerReact084 (upval), Name (ref), FFlagViewRecyclerReact08 (upval), Frozens (copy), Frozen1 (upval), Frozen (upval), RecyclingScope (copy), MakeAssignment (ref), Tbl3 (copy), requestFor (copy)
		assert(not Flag, "SlotBinder: cannot apply after destruction")
		local Views = {}
		local Flag1 = false
		
		for _, Value in List2 do
			local Entry = Tbl[Value]
			
			if Entry ~= nil then
				table.insert(Views, Entry.view)
				Tbl1[Value] = true
				Flag1 = true
			end
		end
		local Requests = {}
		local List4 = {}
		local List1 = nil
		local Enabled = #List3 > 1
		
		for _, Value in List3 do
			local Key = Value.key
			
			if Enabled then
				if Tbl2[Key] then
					table.clear(Tbl2)
					table.clear(Tbl1)
					error(if FFlagViewRecyclerReact084 then `{Name}: duplicate key "{Key}"` elseif FFlagViewRecyclerReact08 then `{Name}: duplicate key "{Key}"` else `Virtualizer: duplicate key "{Key}"`, 0)
				end
				Tbl2[Key] = true
			end
			local Entry = Tbl[Key]
			local Inverted: boolean = Entry ~= nil and not (Flag1 and Tbl1[Key])
			
			if not Inverted or Entry.viewType ~= Value.viewType then
				if Inverted then
					table.insert(Views, Entry.view)
				end
				table.insert(List4, Value)
				local ViewType = Value.viewType
				table.insert(Requests, requestFor(ViewType))
			elseif Value.changed or Entry.value ~= Value.value then
				List1 = List1 or {}
				table.insert(List1, Value)
			end
		end
		if Enabled then
			table.clear(Tbl2)
		end
		if #Views == 0 and #Requests == 0 and List1 == nil then
			return Frozen1
		end
		local Acquired = Frozen
		
		if #Views > 0 or #Requests > 0 then
			local Success, Result = pcall(RecyclingScope.bind, { releases = Views, requests = Requests })
			
			if not Success then
				table.clear(Tbl1)
				error(Result, 0)
			end
			Acquired = Result.acquired
		end
		if Flag1 then
			for i in Tbl1 do
				Tbl[i] = nil
			end
			table.clear(Tbl1)
		end
		local Enabled1: boolean = #Views > 0 and #List4 > 0
		
		for i1, Value in List4 do
			local AcquiredEntry = Acquired[i1]
			Value.view = AcquiredEntry
			
			if FFlagViewRecyclerReact084 then
				Value.assignment = MakeAssignment(Value)
			elseif FFlagViewRecyclerReact08 then
				Value.assignment = MakeAssignment(Value)
			else
				Value.assignment = MakeAssignment(Value.key, Value.value)
			end
			Tbl[Value.key] = Value
			
			if Enabled1 then
				Tbl3[AcquiredEntry] = true
			end
		end
		local Buffer = Frozen
		
		if List1 ~= nil then
			Buffer = table.create(#List1)
			
			for i2, Value in List1 do
				local Entry = Tbl[Value.key]
				Entry.value = Value.value
				
				if FFlagViewRecyclerReact084 then
					Entry.assignment = MakeAssignment(Value)
				elseif FFlagViewRecyclerReact08 then
					Entry.assignment = MakeAssignment(Value)
				else
					Entry.assignment = MakeAssignment(Value.key, Value.value)
				end
				Buffer[i2] = Entry
			end
		end
		local List = Frozen
		
		if #Views > 0 then
			if Enabled1 then
				List = {}
				
				for _, View in Views do
					if not Tbl3[View] then
						table.insert(List, View)
					end
				end
				table.clear(Tbl3)
			else
				List = Views
			end
		end
		return {
			entered = if #List4 == 0 then Frozen else List4,
			updated = Buffer,
			departed = List
		}
	end
	
	local function releaseAll()
		-- upvalues: Tbl (copy), RecyclingScope (copy)
		local Releases = {}
		
		for _, Value in Tbl do
			table.insert(Releases, Value.view)
		end
		table.clear(Tbl)
		
		if #Releases > 0 then
			RecyclingScope.bind({ releases = Releases, requests = {} })
		end
		return Releases
	end
	
	return {
		apply = apply,
		sync = function(List)
			-- upvalues: Tbl (copy), apply (copy)
			local T = {}
			
			for _, Value in List do
				T[Value.key] = true
			end
			local List1 = {}
			
			for i in Tbl do
				if not T[i] then
					table.insert(List1, i)
				end
			end
			return (apply(List1, List))
		end,
		get = function(p2)
			-- upvalues: Tbl (copy)
			return Tbl[p2]
		end,
		releaseAll = function()
			-- upvalues: Flag (ref), releaseAll (copy)
			assert(not Flag, "SlotBinder: cannot release after destruction")
			
			return (releaseAll())
		end,
		destroy = function()
			-- upvalues: Flag (ref), releaseAll (copy)
			if not Flag then
				releaseAll()
				Flag = true
			end
		end
	}
end