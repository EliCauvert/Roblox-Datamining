-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 19.6ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecyclerModule = require(ViewRecyclerReact.Parent.ViewRecycler)
local DestinationModule = require(script.Parent.Destination)
local PlacementModule = require(script.Parent.Placement)
local PlacementKindModule = require(script.Parent.PlacementKind)
local _ = require(ViewRecyclerReact.Parent.React)
local _ = require(script.Parent.RecyclableView)
local _ = require(script.Parent.RecyclableViewRegistry)
local SignalsModule = require(ViewRecyclerReact.Parent.Signals)
local VacantHosts = if FFlagViewRecyclerReact084 then require(ViewRecyclerReact.Parent.ViewRecyclerRoblox).Internal.VacantHosts else nil

local function compositeKey(Key, PlacementId): string --[[ Line: 116 | Recovered 3 calls inlined by the compiler ]]
	return `{#Key}:{Key}:{PlacementId}`
end

return {
	new = function(RecyclingScope)
		-- upvalues: FFlagViewRecyclerReact084 (copy), PlacementModule (copy), VacantHosts (ref), FFlagViewRecyclerReact08 (copy), ViewRecyclerModule (copy), DestinationModule (copy), PlacementKindModule (copy), SignalsModule (copy), compositeKey (copy)
		local NewPlacement = nil
		local ForScopeResult = nil
		local SlotBinder = nil
		
		if FFlagViewRecyclerReact084 then
			NewPlacement = PlacementModule.new(RecyclingScope, { name = "CompositionPlacement", namespace = "composition" })
			ForScopeResult = VacantHosts.forScope(RecyclingScope)
		else
			NewPlacement = nil
			SlotBinder = nil
			
			if FFlagViewRecyclerReact08 then
				NewPlacement = PlacementModule.new(RecyclingScope, { name = "CompositionPlacement", namespace = "composition" })
			else
				SlotBinder = ViewRecyclerModule.Adapter.createSlotBinder({
					recyclingScope = RecyclingScope,
					prepareDesiredAssignment = function(p1)
						-- upvalues: compositeKey (upval)
						local Value = p1.value
						local Key = Value.parentAssignment.key
						
						return {
							key = compositeKey(Key, tonumber(p1.key)),
							value = Value.itemSignal
						}
					end
				})
			end
		end
		local Tbl = {}
		local Frozens = nil
		local Tbl1 = nil
		local v1 = nil
		
		if FFlagViewRecyclerReact084 then
			Frozens = {}
			Tbl1 = {}
		else
			Frozens = nil
			Tbl1 = nil
			v1 = nil
			
			if FFlagViewRecyclerReact08 then
				Frozens = {}
				Tbl1 = {}
			else
				v1 = {}
			end
		end
		local Meta = setmetatable({}, { __mode = "k" })
		local Count = 1
		local Tbl2 = {}
		local Flag = false
		local Count1 = 0
		local Flag1 = if FFlagViewRecyclerReact084 then nil elseif FFlagViewRecyclerReact08 then nil else false
		local Flag2 = false
		local v2 = nil
		local v3 = nil
		local v4 = nil
		local CompositionPlacement = nil
		local slotFor = nil
		local Callback1: ((any) -> any)? = nil
		local Callback: ((any, any) -> any)? = nil
		
		if FFlagViewRecyclerReact084 then
			slotFor = function(PlacementId)
				-- upvalues: Tbl (copy), Frozens (ref), DestinationModule (upval), ForScopeResult (ref), Tbl1 (ref), compositeKey (upval)
				local Entry = Tbl[PlacementId]
				
				if Entry == nil then
					return nil
				end
				local ParentSignalResult = Entry.parentSignal(false)
				local ViewTypeResult = Entry.viewType(false)
				local Placeholder = Entry.placeholder
				
				if ViewTypeResult == nil or ParentSignalResult == nil or Placeholder == nil then
					return nil
				end
				local Frozen = Frozens[PlacementId]
				
				if Frozen == nil or Frozen.placeholder ~= Placeholder then
					Frozen = table.freeze({
						kind = DestinationModule.Kind.Composition,
						placementId = PlacementId,
						placeholder = Placeholder,
						automaticSize = Enum.AutomaticSize.XY,
						vacantHosts = ForScopeResult
					})
					Frozens[PlacementId] = Frozen
				end
				local Entry1 = Tbl1[PlacementId]
				local Key = ParentSignalResult.key
				
				return {
					key = tostring(PlacementId),
					viewType = ViewTypeResult,
					value = Entry.itemSignal,
					assignmentKey = compositeKey(Key, PlacementId),
					changed = Entry1 ~= nil and Entry1 ~= ParentSignalResult,
					destination = Frozen
				}, ParentSignalResult
			end
		else
			slotFor = nil
			Callback1 = nil
			Callback = nil
			
			if FFlagViewRecyclerReact08 then
				slotFor = function(PlacementId)
					-- upvalues: Tbl (copy), Frozens (ref), DestinationModule (upval), Tbl1 (ref), compositeKey (upval)
					local Entry = Tbl[PlacementId]
					
					if Entry == nil then
						return nil
					end
					local ParentSignalResult = Entry.parentSignal(false)
					local ViewTypeResult = Entry.viewType(false)
					local Placeholder = Entry.placeholder
					
					if ViewTypeResult == nil or ParentSignalResult == nil or Placeholder == nil then
						return nil
					end
					local Frozen = Frozens[PlacementId]
					
					if Frozen == nil or Frozen.placeholder ~= Placeholder then
						Frozen = table.freeze({
							kind = DestinationModule.Kind.Composition,
							placementId = PlacementId,
							placeholder = Placeholder,
							automaticSize = Enum.AutomaticSize.XY
						})
						Frozens[PlacementId] = Frozen
					end
					local Entry1 = Tbl1[PlacementId]
					local Key = ParentSignalResult.key
					
					return {
						key = tostring(PlacementId),
						viewType = ViewTypeResult,
						value = Entry.itemSignal,
						assignmentKey = compositeKey(Key, PlacementId),
						changed = Entry1 ~= nil and Entry1 ~= ParentSignalResult,
						destination = Frozen
					}, ParentSignalResult
				end
			else
				Callback1 = function(PlacementId)
					-- upvalues: Tbl (copy)
					local Entry = Tbl[PlacementId]
					
					if Entry == nil then
						return nil
					else
						local ParentSignalResult = Entry.parentSignal(false)
						local ActiveFunction = Entry.active
						local NoActiveFunction = ActiveFunction == nil or (if type(ActiveFunction) == "function" then ActiveFunction(false) else ActiveFunction)
						
						return if NoActiveFunction and ParentSignalResult ~= nil and Entry.placeholder ~= nil then {
							placementId = PlacementId,
							placement = Entry,
							parentAssignment = ParentSignalResult,
							placeholder = Entry.placeholder
						} else nil
					end
				end
				
				Callback = function(p1, Assignment)
					-- upvalues: PlacementKindModule (upval), CompositionPlacement (ref)
					return table.freeze({
						index = nil,
						assignment = Assignment,
						destination = table.freeze({
							kind = PlacementKindModule.Composition,
							placementId = p1.placementId,
							placeholder = p1.placeholder,
							automaticSize = Enum.AutomaticSize.XY,
							compositionPlacement = CompositionPlacement
						})
					})
				end
			end
		end
		local function reconcileDirty()
			-- upvalues: Tbl2 (copy), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), slotFor (ref), Frozens (ref), Callback1 (ref), v1 (ref), NewPlacement (ref), SlotBinder (ref), Tbl1 (ref), Flag1 (ref), Callback (ref)
			local List = {}
			
			for i in Tbl2 do
				table.insert(List, i)
			end
			table.sort(List)
			local T = if FFlagViewRecyclerReact084 then nil elseif FFlagViewRecyclerReact08 then nil else {}
			local List1 = {}
			local List2 = {}
			local T1 = if FFlagViewRecyclerReact084 then {} elseif FFlagViewRecyclerReact08 then {} else nil
			
			for _, PlacementId in List do
				local SlotForResult2 = nil
				local SlotForResult = nil
				if FFlagViewRecyclerReact084 then
					SlotForResult, SlotForResult2 = slotFor(PlacementId)
				else
					SlotForResult = nil
					SlotForResult2 = nil
				end
				if if FFlagViewRecyclerReact084 then SlotForResult ~= nil else FFlagViewRecyclerReact08 then
					if FFlagViewRecyclerReact084 then
						table.insert(List2, SlotForResult)
						T1[PlacementId] = SlotForResult2
					else
						local SlotForResult1, SlotForResult2_1 = slotFor(PlacementId)
						
						if SlotForResult1 == nil then
							Frozens[PlacementId] = nil
							table.insert(List1, (tostring(PlacementId)))
						else
							table.insert(List2, SlotForResult1)
							T1[PlacementId] = SlotForResult2_1
						end
					end
				elseif FFlagViewRecyclerReact084 then
					Frozens[PlacementId] = nil
					table.insert(List1, (tostring(PlacementId)))
				else
					local CallbackResult = Callback1(PlacementId)
					local v5 = v1[PlacementId]
					
					if CallbackResult ~= nil then
						T[PlacementId] = CallbackResult
						table.insert(List2, {
							key = tostring(PlacementId),
							value = if v5 == nil or v5.source.parentAssignment ~= CallbackResult.parentAssignment or v5.source.itemSignal ~= CallbackResult.placement.itemSignal then table.freeze({
								parentAssignment = CallbackResult.parentAssignment,
								itemSignal = CallbackResult.placement.itemSignal
							}) else v5.source,
							viewType = CallbackResult.placement.viewType,
							placementId = PlacementId
						})
					elseif v5 ~= nil then
						table.insert(List1, (tostring(PlacementId)))
					end
				end
			end
			table.clear(Tbl2)
			local v6 = nil
			local v7 = nil
			local Success = nil
			local Result = nil
			
			if FFlagViewRecyclerReact084 then
				Success, Result = pcall(NewPlacement.exchange, List1, List2)
			else
				Success = nil
				Result = nil
				v6 = nil
				v7 = nil
				
				if FFlagViewRecyclerReact08 then
					Success, Result = pcall(NewPlacement.exchange, List1, List2)
				else
					v6, v75 = pcall(SlotBinder.apply, List1, List2)
				end
			end
			if not (if FFlagViewRecyclerReact084 then Success elseif FFlagViewRecyclerReact08 then Success else v6) then
				for _, Value1 in List do
					Tbl2[Value1] = true
				end
				error(if FFlagViewRecyclerReact084 then Result elseif FFlagViewRecyclerReact08 then Result else v7, 0)
			end
			for _, Value3 in List do
				if FFlagViewRecyclerReact084 then
					Tbl1[Value3] = T1[Value3]
				elseif FFlagViewRecyclerReact08 then
					Tbl1[Value3] = T1[Value3]
				elseif T[Value3] == nil then
					v1[Value3] = nil
				end
			end
			if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
				local T2 = {}
				
				for _, Value in v7.entered do
					v1[Value.placementId] = { state = nil, view = Value.view, source = Value.value }
					T2[Value.view] = true
				end
				for _, Value2 in v7.updated do
					v1[Value2.placementId].source = Value2.value
				end
				Flag1 = true
				
				for _, Value4 in v7.departed do
					Value4.transition(nil)
				end
				for _, Value5 in List do
					local Entry = T[Value5]
					local v8 = v1[Value5]
					
					if Entry ~= nil and v8 ~= nil then
						local Assignment = SlotBinder.get((tostring(Value5))).assignment
						local State = v8.state
						
						if T2[v8.view] or State == nil or State.assignment ~= Assignment or State.destination.placeholder ~= Entry.placeholder then
							local CallbackResult = Callback(Entry, Assignment)
							v8.state = CallbackResult
							v8.view.transition(CallbackResult)
						end
					end
				end
				Flag1 = false
			end
		end
		
		v2 = function()
			-- upvalues: Flag2 (ref), Flag (ref), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), Flag1 (ref), Tbl2 (copy), reconcileDirty (copy)
			if Flag2 or Flag then return end
			if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
				assert(not Flag1, "CompositionPlacement: cannot flush after a publication failure")
			end
			Flag = true
			local Success, Result = pcall(function()
				-- upvalues: Tbl2 (upval), reconcileDirty (upval)
				while next(Tbl2) ~= nil do
					reconcileDirty()
				end
			end)
			Flag = false
			
			if not Success then
				error(Result, 0)
			end
		end
		
		v3 = function()
			-- upvalues: Flag2 (ref), Tbl2 (copy), Count1 (ref), Flag (ref), v2 (ref)
			if not Flag2 and next(Tbl2) ~= nil and Count1 == 0 and not Flag then
				v2()
			end
		end
		
		local function markDirty(Key) --[[ Line: 481 | Recovered 17 calls inlined by the compiler ]]
			-- upvalues: Flag2 (ref), Tbl2 (copy), v3 (ref)
			if not Flag2 then
				Tbl2[Key] = true
				v3()
			end
		end
		
		local MarkDirtyOnChange = nil
		MarkDirtyOnChange = if FFlagViewRecyclerReact084 then function(p1, Callback)
			-- upvalues: SignalsModule (upval), Flag2 (ref), Tbl2 (copy), v3 (ref), markDirty (copy)
			local v9 = nil
			local Flag = false
			
			return SignalsModule.createEffect(function(p2)
				-- upvalues: Callback (copy), Flag (ref), v9 (ref), p1 (copy), Flag2 (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
				local CallbackResult = Callback(p2)
				
				if not Flag or v9 ~= CallbackResult then
					Flag = true
					v9 = CallbackResult
					markDirty(p1)
				end
			end)
		end elseif FFlagViewRecyclerReact08 then function(p1, Callback)
			-- upvalues: SignalsModule (upval), Flag2 (ref), Tbl2 (copy), v3 (ref), markDirty (copy)
			local v9 = nil
			local Flag = false
			
			return SignalsModule.createEffect(function(p2)
				-- upvalues: Callback (copy), Flag (ref), v9 (ref), p1 (copy), Flag2 (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
				local CallbackResult = Callback(p2)
				
				if not Flag or v9 ~= CallbackResult then
					Flag = true
					v9 = CallbackResult
					markDirty(p1)
				end
			end)
		end else nil
		
		v4 = function(p1)
			-- upvalues: Count1 (ref), v3 (ref)
			Count1 += 1
			local Packed = table.pack(pcall(p1))
			Count1 -= 1
			
			if not Packed[1] then
				error(Packed[2], 0)
			end
			v3()
			
			return table.unpack(Packed, 2, Packed.n)
		end
		
		CompositionPlacement = {
			register = if FFlagViewRecyclerReact084 then function(ViewType, p1, ParentSignal, ItemSignal, Placeholder)
				-- upvalues: v4 (ref), Flag2 (ref), Meta (copy), Count (ref), Tbl (copy), MarkDirtyOnChange (ref), Tbl2 (copy), v3 (ref), markDirty (copy)
				return v4(function()
					-- upvalues: Flag2 (upval), Meta (upval), p1 (copy), Count (upval), Tbl (upval), ViewType (copy), ParentSignal (copy), ItemSignal (copy), Placeholder (copy), MarkDirtyOnChange (upval), Tbl2 (upval), v3 (upval), v4 (upval), markDirty (upval)
					assert(not Flag2, "CompositionPlacement: cannot register after destroy")
					local Entry = Meta[p1]
					
					if Entry == nil then
						Entry = Count
						Count += 1
						Meta[p1] = Entry
					end
					assert(Tbl[Entry] == nil, "CompositionPlacement: placement is already registered")
					local Data = {
						disposeViewTypeEffect = nil,
						disposeParentAssignmentEffect = nil,
						viewType = ViewType,
						parentSignal = ParentSignal,
						itemSignal = ItemSignal,
						placeholder = Placeholder
					}
					Tbl[Entry] = Data
					Data.disposeViewTypeEffect = MarkDirtyOnChange(Entry, ViewType)
					Data.disposeParentAssignmentEffect = MarkDirtyOnChange(Entry, ParentSignal)
					local Entry1: number = Entry
					markDirty(Entry1)
					local Flag = true
					
					return {
						setViewType = function(ViewType)
							-- upvalues: v4 (upval), Flag (ref), Flag2 (upval), Data (copy), MarkDirtyOnChange (upval), Entry (ref)
							v4(function()
								-- upvalues: Flag (upval), Flag2 (upval), Data (upval), ViewType (copy), MarkDirtyOnChange (upval), Entry (upval)
								if not Flag or Flag2 or Data.viewType == ViewType then return end
								if Data.disposeViewTypeEffect ~= nil then
									Data.disposeViewTypeEffect()
								end
								Data.viewType = ViewType
								Data.disposeViewTypeEffect = MarkDirtyOnChange(Entry, ViewType)
							end)
						end,
						setPlaceholder = function(Placeholder)
							-- upvalues: v4 (upval), Flag (ref), Flag2 (upval), Data (copy), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag (upval), Flag2 (upval), Data (upval), Placeholder (copy), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if Flag and not Flag2 and Data.placeholder ~= Placeholder then
									Data.placeholder = Placeholder
									local Entry1 = Entry
									markDirty(Entry1)
								end
							end)
						end,
						setItemSignal = function(ItemSignal)
							-- upvalues: v4 (upval), Flag (ref), Flag2 (upval), Data (copy), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag (upval), Flag2 (upval), Data (upval), ItemSignal (copy), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if Flag and not Flag2 and Data.itemSignal ~= ItemSignal then
									Data.itemSignal = ItemSignal
									local Entry1 = Entry
									markDirty(Entry1)
								end
							end)
						end,
						unregister = function()
							-- upvalues: v4 (upval), Flag (ref), Flag2 (upval), Data (copy), Tbl (upval), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag (upval), Flag2 (upval), Data (upval), Tbl (upval), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if not Flag then return end
								Flag = false
								
								if Flag2 then return end
								if Data.disposeViewTypeEffect ~= nil then
									Data.disposeViewTypeEffect()
								end
								if Data.disposeParentAssignmentEffect ~= nil then
									Data.disposeParentAssignmentEffect()
								end
								Tbl[Entry] = nil
								local Entry1 = Entry
								markDirty(Entry1)
							end)
						end
					}
				end)
			end elseif FFlagViewRecyclerReact08 then function(ViewType, p1, ParentSignal, ItemSignal, Placeholder)
				-- upvalues: v4 (ref), Flag2 (ref), Meta (copy), Count (ref), Tbl (copy), MarkDirtyOnChange (ref), Tbl2 (copy), v3 (ref), markDirty (copy)
				return v4(function()
					-- upvalues: Flag2 (upval), Meta (upval), p1 (copy), Count (upval), Tbl (upval), ViewType (copy), ParentSignal (copy), ItemSignal (copy), Placeholder (copy), MarkDirtyOnChange (upval), Tbl2 (upval), v3 (upval), v4 (upval), markDirty (upval)
					assert(not Flag2, "CompositionPlacement: cannot register after destroy")
					local Entry = Meta[p1]
					
					if Entry == nil then
						Entry = Count
						Count += 1
						Meta[p1] = Entry
					end
					assert(Tbl[Entry] == nil, "CompositionPlacement: placement is already registered")
					local Data = {
						disposeViewTypeEffect = nil,
						disposeParentAssignmentEffect = nil,
						viewType = ViewType,
						parentSignal = ParentSignal,
						itemSignal = ItemSignal,
						placeholder = Placeholder
					}
					Tbl[Entry] = Data
					Data.disposeViewTypeEffect = MarkDirtyOnChange(Entry, ViewType)
					Data.disposeParentAssignmentEffect = MarkDirtyOnChange(Entry, ParentSignal)
					local Entry1: number = Entry
					markDirty(Entry1)
					local Flag = true
					
					return {
						setViewType = function(ViewType)
							-- upvalues: v4 (upval), Flag (ref), Flag2 (upval), Data (copy), MarkDirtyOnChange (upval), Entry (ref)
							v4(function()
								-- upvalues: Flag (upval), Flag2 (upval), Data (upval), ViewType (copy), MarkDirtyOnChange (upval), Entry (upval)
								if not Flag or Flag2 or Data.viewType == ViewType then return end
								if Data.disposeViewTypeEffect ~= nil then
									Data.disposeViewTypeEffect()
								end
								Data.viewType = ViewType
								Data.disposeViewTypeEffect = MarkDirtyOnChange(Entry, ViewType)
							end)
						end,
						setPlaceholder = function(Placeholder)
							-- upvalues: v4 (upval), Flag (ref), Flag2 (upval), Data (copy), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag (upval), Flag2 (upval), Data (upval), Placeholder (copy), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if Flag and not Flag2 and Data.placeholder ~= Placeholder then
									Data.placeholder = Placeholder
									local Entry1 = Entry
									markDirty(Entry1)
								end
							end)
						end,
						setItemSignal = function(ItemSignal)
							-- upvalues: v4 (upval), Flag (ref), Flag2 (upval), Data (copy), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag (upval), Flag2 (upval), Data (upval), ItemSignal (copy), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if Flag and not Flag2 and Data.itemSignal ~= ItemSignal then
									Data.itemSignal = ItemSignal
									local Entry1 = Entry
									markDirty(Entry1)
								end
							end)
						end,
						unregister = function()
							-- upvalues: v4 (upval), Flag (ref), Flag2 (upval), Data (copy), Tbl (upval), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag (upval), Flag2 (upval), Data (upval), Tbl (upval), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if not Flag then return end
								Flag = false
								
								if Flag2 then return end
								if Data.disposeViewTypeEffect ~= nil then
									Data.disposeViewTypeEffect()
								end
								if Data.disposeParentAssignmentEffect ~= nil then
									Data.disposeParentAssignmentEffect()
								end
								Tbl[Entry] = nil
								local Entry1 = Entry
								markDirty(Entry1)
							end)
						end
					}
				end)
			end else function(ViewType, p1, Callback, ItemSignal, Placeholder, Active)
				-- upvalues: v4 (ref), Flag2 (ref), Meta (copy), Count (ref), Tbl (copy), SignalsModule (upval), Tbl2 (copy), v3 (ref), markDirty (copy)
				return v4(function()
					-- upvalues: Flag2 (upval), Meta (upval), p1 (copy), Count (upval), Tbl (upval), ViewType (copy), Callback (copy), ItemSignal (copy), Placeholder (copy), Active (copy), SignalsModule (upval), Tbl2 (upval), v3 (upval), v4 (upval), markDirty (upval)
					assert(not Flag2, "CompositionPlacement: cannot register after destroy")
					local Entry = Meta[p1]
					
					if Entry == nil then
						Entry = Count
						Count += 1
						Meta[p1] = Entry
					end
					assert(Tbl[Entry] == nil, "CompositionPlacement: placement is already registered")
					local Data = {
						disposeActiveEffect = nil,
						disposeParentAssignmentEffect = nil,
						viewType = ViewType,
						parentSignal = Callback,
						itemSignal = ItemSignal,
						placeholder = Placeholder,
						active = Active
					}
					Tbl[Entry] = Data
					
					local function subscribeActive() --[[ Line: 720 | Recovered 2 calls inlined by the compiler ]]
						-- upvalues: Data (copy), SignalsModule (upval), Entry (ref), Flag2 (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
						if type(Data.active) == "function" then
							Data.disposeActiveEffect = SignalsModule.createEffect(function(p2)
								-- upvalues: Data (upval), Entry (upval), Flag2 (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								Data.active(p2)
								local Entry1 = Entry
								markDirty(Entry1)
							end)
						end
					end
					
					
					subscribeActive()
					local v9 = nil
					local Flag = false
					Data.disposeParentAssignmentEffect = SignalsModule.createEffect(function(p2)
						-- upvalues: Callback (upval), Flag (ref), v9 (ref), Entry (ref), Flag2 (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
						local CallbackResult = Callback(p2)
						
						if not Flag or v9 ~= CallbackResult then
							Flag = true
							v9 = CallbackResult
							local Entry1 = Entry
							markDirty(Entry1)
						end
					end)
					local Entry1: number = Entry
					markDirty(Entry1)
					local Flag1 = true
					
					return {
						setActive = function(Active)
							-- upvalues: v4 (upval), Flag1 (ref), Flag2 (upval), Data (copy), SignalsModule (upval), Entry (ref), Tbl2 (upval), v3 (upval), subscribeActive (copy), markDirty (upval)
							v4(function()
								-- upvalues: Flag1 (upval), Flag2 (upval), Data (upval), Active (copy), SignalsModule (upval), Entry (upval), Tbl2 (upval), v3 (upval), subscribeActive (upval), markDirty (upval)
								if not Flag1 or Flag2 or Data.active == Active then return end
								if Data.disposeActiveEffect ~= nil then
									Data.disposeActiveEffect()
									Data.disposeActiveEffect = nil
								end
								Data.active = Active
								subscribeActive()
								local Entry1 = Entry
								markDirty(Entry1)
							end)
						end,
						setPlaceholder = function(Placeholder)
							-- upvalues: v4 (upval), Flag1 (ref), Flag2 (upval), Data (copy), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag1 (upval), Flag2 (upval), Data (upval), Placeholder (copy), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if Flag1 and not Flag2 and Data.placeholder ~= Placeholder then
									Data.placeholder = Placeholder
									local Entry1 = Entry
									markDirty(Entry1)
								end
							end)
						end,
						setItemSignal = function(ItemSignal)
							-- upvalues: v4 (upval), Flag1 (ref), Flag2 (upval), Data (copy), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag1 (upval), Flag2 (upval), Data (upval), ItemSignal (copy), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if Flag1 and not Flag2 and Data.itemSignal ~= ItemSignal then
									Data.itemSignal = ItemSignal
									local Entry1 = Entry
									markDirty(Entry1)
								end
							end)
						end,
						unregister = function()
							-- upvalues: v4 (upval), Flag1 (ref), Flag2 (upval), Data (copy), Tbl (upval), Entry (ref), Tbl2 (upval), v3 (upval), markDirty (upval)
							v4(function()
								-- upvalues: Flag1 (upval), Flag2 (upval), Data (upval), Tbl (upval), Entry (upval), Tbl2 (upval), v3 (upval), markDirty (upval)
								if not Flag1 then return end
								Flag1 = false
								
								if Flag2 then return end
								if Data.disposeActiveEffect ~= nil then
									Data.disposeActiveEffect()
								end
								if Data.disposeParentAssignmentEffect ~= nil then
									Data.disposeParentAssignmentEffect()
								end
								Tbl[Entry] = nil
								local Entry1 = Entry
								markDirty(Entry1)
							end)
						end
					}
				end)
			end,
			destroy = function()
				-- upvalues: Flag2 (ref), Tbl2 (copy), FFlagViewRecyclerReact084 (upval), Tbl (copy), NewPlacement (ref), FFlagViewRecyclerReact08 (upval), v1 (ref), SlotBinder (ref), Frozens (ref), Tbl1 (ref)
				if Flag2 then return end
				Flag2 = true
				table.clear(Tbl2)
				
				if FFlagViewRecyclerReact084 then
					for _, Value in Tbl do
						if Value.disposeViewTypeEffect ~= nil then
							Value.disposeViewTypeEffect()
						end
						if Value.disposeParentAssignmentEffect ~= nil then
							Value.disposeParentAssignmentEffect()
						end
					end
					NewPlacement.destroy()
				elseif FFlagViewRecyclerReact08 then
					for _, Value in Tbl do
						if Value.disposeViewTypeEffect ~= nil then
							Value.disposeViewTypeEffect()
						end
						if Value.disposeParentAssignmentEffect ~= nil then
							Value.disposeParentAssignmentEffect()
						end
					end
					NewPlacement.destroy()
				else
					for _, Value in Tbl do
						if Value.disposeActiveEffect ~= nil then
							Value.disposeActiveEffect()
						end
						if Value.disposeParentAssignmentEffect ~= nil then
							Value.disposeParentAssignmentEffect()
						end
					end
					for _, Value in v1 do
						Value.view.transition(nil)
					end
					SlotBinder.destroy()
				end
				table.clear(Tbl)
				table.clear(if FFlagViewRecyclerReact084 then Frozens elseif FFlagViewRecyclerReact08 then Frozens else v1)
				
				if FFlagViewRecyclerReact084 then
					table.clear(Tbl1)
					
					return
				end
				if FFlagViewRecyclerReact08 then
					table.clear(Tbl1)
				end
			end,
			flush = if FFlagViewRecyclerReact084 then nil elseif FFlagViewRecyclerReact08 then nil else v2
		}
		
		return CompositionPlacement
	end
}