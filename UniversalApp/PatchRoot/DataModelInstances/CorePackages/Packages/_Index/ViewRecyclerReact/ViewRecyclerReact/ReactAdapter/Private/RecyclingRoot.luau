-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.6ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecyclerModule = require(ViewRecyclerReact.Parent.ViewRecycler)
local CompositionPlacementModule = require(script.Parent.CompositionPlacement)
local ReactModule = require(ViewRecyclerReact.Parent.React)
local RecyclableViewModule = require(script.Parent.RecyclableView)
local RecyclableViewHostModule = require(ViewRecyclerReact.ReactAdapter.RecyclableViewHost)
local RecyclableViewRegistryModule = require(script.Parent.RecyclableViewRegistry)
local SignalsExperimentalModule = require(ViewRecyclerReact.Parent.SignalsExperimental)
local VacantHosts = if FFlagViewRecyclerReact084 then require(ViewRecyclerReact.Parent.ViewRecyclerRoblox).Internal.VacantHosts else nil
local CreateElementFunction = ReactModule.createElement
local T = {}

if FFlagViewRecyclerReact084 then
	function T.new(Callback, MaxPoolSize)
		-- upvalues: ViewRecyclerModule (copy), VacantHosts (ref), RecyclableViewRegistryModule (copy), RecyclableViewModule (copy), CreateElementFunction (copy), RecyclableViewHostModule (copy), SignalsExperimentalModule (copy), CompositionPlacementModule (copy)
		local Tbl = {}
		local Count = 1
		local Flag = false
		local v1 = nil
		local MaxPoolSize1 = MaxPoolSize
		local List = {}
		local T = {}
		local Methods = {
			onPoolChanged = function(p1)
				-- upvalues: List (copy), ViewRecyclerModule (upval)
				if #List == 0 then return end
				local Data = {
					kind = ViewRecyclerModule.Diagnostics.EventKind.PoolChanged,
					action = p1.action,
					itemViewType = p1.viewType,
					occupiedDelta = p1.occupiedDelta,
					vacantDelta = p1.vacantDelta,
					totalDelta = p1.totalDelta
				}
				
				for _, Value in table.clone(List) do
					Value(Data)
				end
			end
		}
		local NewResult = nil
		local NewVacantHosts = VacantHosts.new()
		
		local function notifyChanged()
			-- upvalues: Flag (ref), Callback (copy)
			if not Flag then
				Callback()
			end
		end
		
		local Methods1 = nil
		Methods1 = {
			allocateId = function(): number
				-- upvalues: Flag (ref), Count (ref)
				assert(not Flag, "RecyclingRoot: cannot allocate after destroy")
				local Count1: number = Count
				Count += 1
				
				return Count1
			end,
			addHosts = function(List, Callback1, Callback2)
				-- upvalues: Flag (ref), Tbl (copy), Callback (copy)
				assert(not Flag, "RecyclingRoot: cannot add hosts after destroy")
				local Flag1 = false
				
				for _, Value in List do
					assert(Tbl[Value] == nil, "RecyclingRoot: resource host is already registered")
					Tbl[Value] = { key = Callback1(Value), render = Callback2(Value) }
					Flag1 = true
				end
				if Flag1 and not Flag then
					Callback()
				end
			end,
			removeHosts = function(List)
				-- upvalues: Tbl (copy), Flag (ref), Callback (copy)
				local Flag1 = false
				
				for _, Value in List do
					if Tbl[Value] ~= nil then
						Tbl[Value] = nil
						Flag1 = true
					end
				end
				if Flag1 and not Flag then
					Callback()
				end
			end
		}
		
		return {
			getScope = function()
				-- upvalues: Flag (ref), v1 (ref), Methods (copy), RecyclableViewRegistryModule (upval), RecyclableViewModule (upval), Methods1 (ref), NewResult (ref), CreateElementFunction (upval), RecyclableViewHostModule (upval), SignalsExperimentalModule (upval), ViewRecyclerModule (upval), MaxPoolSize1 (ref), VacantHosts (upval), NewVacantHosts (copy), CompositionPlacementModule (upval)
				assert(not Flag, "RecyclingRoot: cannot get a Recycling scope after destroy")
				
				if v1 == nil then
					Methods.adapter = {
						create = function(p2)
							-- upvalues: RecyclableViewRegistryModule (upval), RecyclableViewModule (upval), Methods1 (upval), NewResult (upval)
							assert(RecyclableViewRegistryModule.isRegistered(p2), "RecyclingScope: cannot create an unregistered Recyclable view type")
							
							return RecyclableViewModule(Methods1.allocateId(), p2, nil, NewResult)
						end,
						destroy = function(p2)
							p2.destroy()
						end,
						onCreated = function(p2)
							-- upvalues: Methods1 (upval), CreateElementFunction (upval), RecyclableViewHostModule (upval)
							Methods1.addHosts(p2, function(p3): string
								return `RecyclableView{p3.id}`
							end, function(ItemView)
								-- upvalues: CreateElementFunction (upval), RecyclableViewHostModule (upval)
								return function(CreatePortal)
									-- upvalues: CreateElementFunction (upval), RecyclableViewHostModule (upval), ItemView (copy)
									return CreateElementFunction(RecyclableViewHostModule, { itemView = ItemView, createPortal = CreatePortal })
								end
							end)
						end,
						onEvicted = function(p2)
							-- upvalues: Methods1 (upval)
							Methods1.removeHosts(p2)
						end,
						batch = SignalsExperimentalModule.batch,
						isDestroyed = function(p2)
							return p2.isHostDestroyed()
						end
					}
					local RecyclingScope = ViewRecyclerModule.Adapter.createRecyclingScope(Methods)
					local Data = {
						bind = function(Tbl)
							-- upvalues: MaxPoolSize1 (upval), RecyclingScope (copy)
							local Copy = table.clone(Tbl)
							Copy.capacity = MaxPoolSize1
							
							return RecyclingScope.bind(Copy)
						end,
						dispose = RecyclingScope.dispose
					}
					v1 = Data
					VacantHosts.register(Data, NewVacantHosts)
					NewResult = CompositionPlacementModule.new(Data)
					
					return v1
				else
					return v1
				end
			end,
			setMaxPoolSize = function(Value)
				-- upvalues: MaxPoolSize1 (ref), v1 (ref)
				if Value == MaxPoolSize1 then return end
				MaxPoolSize1 = Value
				
				if v1 ~= nil then
					v1.bind({ releases = {}, requests = {} })
				end
			end,
			observePool = function(Value)
				-- upvalues: T (copy), List (copy)
				local Entry = T[Value]
				
				if Entry == nil then
					table.insert(List, Value)
				end
				T[Value] = (Entry or 0) + 1
				local Flag = true
				
				return function()
					-- upvalues: Flag (ref), T (upval), Value (copy), List (upval)
					if not Flag then return end
					Flag = false
					local EntryDelta = T[Value] - 1
					
					if EntryDelta > 0 then
						T[Value] = EntryDelta
					else
						T[Value] = nil
						table.remove(List, (table.find(List, Value)))
					end
				end
			end,
			getPortalChildren = function(p2)
				-- upvalues: Tbl (copy)
				local RenderResults = {}
				
				for _, Value in Tbl do
					RenderResults[Value.key] = Value.render(p2)
				end
				return RenderResults
			end,
			setVacantHostParent = function(p3)
				-- upvalues: Flag (ref), NewVacantHosts (copy)
				if not Flag then
					NewVacantHosts.setParent(p3)
				end
			end,
			destroy = function()
				-- upvalues: Flag (ref), NewResult (ref), v1 (ref), NewVacantHosts (copy), Tbl (copy)
				if Flag then return end
				Flag = true
				
				if NewResult ~= nil then
					NewResult.destroy()
				end
				NewResult = nil
				
				if v1 ~= nil then
					v1.dispose()
				end
				v1 = nil
				NewVacantHosts.destroy()
				table.clear(Tbl)
			end
		}
	end
elseif FFlagViewRecyclerReact08 then
	function T.new(Callback, MaxPoolSize)
		-- upvalues: ViewRecyclerModule (copy), RecyclableViewRegistryModule (copy), RecyclableViewModule (copy), CreateElementFunction (copy), RecyclableViewHostModule (copy), SignalsExperimentalModule (copy), CompositionPlacementModule (copy)
		local Tbl = {}
		local Count = 1
		local Flag = false
		local v2 = nil
		local MaxPoolSize1 = MaxPoolSize
		local List = {}
		local T = {}
		local Methods = {
			onPoolChanged = function(p2)
				-- upvalues: List (copy), ViewRecyclerModule (upval)
				if #List == 0 then return end
				local Data = {
					kind = ViewRecyclerModule.Diagnostics.EventKind.PoolChanged,
					action = p2.action,
					itemViewType = p2.viewType,
					occupiedDelta = p2.occupiedDelta,
					vacantDelta = p2.vacantDelta,
					totalDelta = p2.totalDelta
				}
				
				for _, Value in table.clone(List) do
					Value(Data)
				end
			end
		}
		local NewResult = nil
		
		local function notifyChanged()
			-- upvalues: Flag (ref), Callback (copy)
			if not Flag then
				Callback()
			end
		end
		
		local Methods1 = nil
		Methods1 = {
			allocateId = function(): number
				-- upvalues: Flag (ref), Count (ref)
				assert(not Flag, "RecyclingRoot: cannot allocate after destroy")
				local Count1: number = Count
				Count += 1
				
				return Count1
			end,
			addHosts = function(List, Callback1, Callback2)
				-- upvalues: Flag (ref), Tbl (copy), Callback (copy)
				assert(not Flag, "RecyclingRoot: cannot add hosts after destroy")
				local Flag1 = false
				
				for _, Value in List do
					assert(Tbl[Value] == nil, "RecyclingRoot: resource host is already registered")
					Tbl[Value] = { key = Callback1(Value), render = Callback2(Value) }
					Flag1 = true
				end
				if Flag1 and not Flag then
					Callback()
				end
			end,
			removeHosts = function(List)
				-- upvalues: Tbl (copy), Flag (ref), Callback (copy)
				local Flag1 = false
				
				for _, Value in List do
					if Tbl[Value] ~= nil then
						Tbl[Value] = nil
						Flag1 = true
					end
				end
				if Flag1 and not Flag then
					Callback()
				end
			end
		}
		
		return {
			getScope = function()
				-- upvalues: Flag (ref), v2 (ref), Methods (copy), RecyclableViewRegistryModule (upval), RecyclableViewModule (upval), Methods1 (ref), NewResult (ref), CreateElementFunction (upval), RecyclableViewHostModule (upval), SignalsExperimentalModule (upval), ViewRecyclerModule (upval), MaxPoolSize1 (ref), CompositionPlacementModule (upval)
				assert(not Flag, "RecyclingRoot: cannot get a Recycling scope after destroy")
				
				if v2 == nil then
					Methods.adapter = {
						create = function(p3)
							-- upvalues: RecyclableViewRegistryModule (upval), RecyclableViewModule (upval), Methods1 (upval), NewResult (upval)
							assert(RecyclableViewRegistryModule.isRegistered(p3), "RecyclingScope: cannot create an unregistered Recyclable view type")
							
							return RecyclableViewModule(Methods1.allocateId(), p3, nil, NewResult)
						end,
						destroy = function(p3)
							p3.destroy()
						end,
						onCreated = function(p3)
							-- upvalues: Methods1 (upval), CreateElementFunction (upval), RecyclableViewHostModule (upval)
							Methods1.addHosts(p3, function(p4): string
								return `RecyclableView{p4.id}`
							end, function(ItemView)
								-- upvalues: CreateElementFunction (upval), RecyclableViewHostModule (upval)
								return function(CreatePortal)
									-- upvalues: CreateElementFunction (upval), RecyclableViewHostModule (upval), ItemView (copy)
									return CreateElementFunction(RecyclableViewHostModule, { itemView = ItemView, createPortal = CreatePortal })
								end
							end)
						end,
						onEvicted = function(p3)
							-- upvalues: Methods1 (upval)
							Methods1.removeHosts(p3)
						end,
						batch = SignalsExperimentalModule.batch,
						isDestroyed = function(p3)
							return p3.isHostDestroyed()
						end
					}
					local RecyclingScope = ViewRecyclerModule.Adapter.createRecyclingScope(Methods)
					local Data = {
						bind = function(Tbl)
							-- upvalues: MaxPoolSize1 (upval), RecyclingScope (copy)
							local Copy = table.clone(Tbl)
							Copy.capacity = MaxPoolSize1
							
							return RecyclingScope.bind(Copy)
						end,
						dispose = RecyclingScope.dispose
					}
					v2 = Data
					NewResult = CompositionPlacementModule.new(Data)
					
					return v2
				else
					return v2
				end
			end,
			setMaxPoolSize = function(Value)
				-- upvalues: MaxPoolSize1 (ref), v2 (ref)
				if Value == MaxPoolSize1 then return end
				MaxPoolSize1 = Value
				
				if v2 ~= nil then
					v2.bind({ releases = {}, requests = {} })
				end
			end,
			observePool = function(Value)
				-- upvalues: T (copy), List (copy)
				local Entry = T[Value]
				
				if Entry == nil then
					table.insert(List, Value)
				end
				T[Value] = (Entry or 0) + 1
				local Flag = true
				
				return function()
					-- upvalues: Flag (ref), T (upval), Value (copy), List (upval)
					if not Flag then return end
					Flag = false
					local EntryDelta = T[Value] - 1
					
					if EntryDelta > 0 then
						T[Value] = EntryDelta
					else
						T[Value] = nil
						table.remove(List, (table.find(List, Value)))
					end
				end
			end,
			getPortalChildren = function(p3)
				-- upvalues: Tbl (copy)
				local RenderResults = {}
				
				for _, Value in Tbl do
					RenderResults[Value.key] = Value.render(p3)
				end
				return RenderResults
			end,
			destroy = function()
				-- upvalues: Flag (ref), NewResult (ref), v2 (ref), Tbl (copy)
				if Flag then return end
				Flag = true
				
				if NewResult ~= nil then
					NewResult.destroy()
				end
				NewResult = nil
				
				if v2 ~= nil then
					v2.dispose()
				end
				v2 = nil
				table.clear(Tbl)
			end
		}
	end
else
	function T.new(Callback, _)
		-- upvalues: ViewRecyclerModule (copy), RecyclableViewRegistryModule (copy), RecyclableViewModule (copy), CreateElementFunction (copy), RecyclableViewHostModule (copy), SignalsExperimentalModule (copy)
		local Tbl = {}
		local Count = 1
		local Flag = false
		local Data = nil
		
		local function notifyChanged()
			-- upvalues: Flag (ref), Callback (copy)
			if not Flag then
				Callback()
			end
		end
		
		local Methods = nil
		Methods = {
			allocateId = function(): number
				-- upvalues: Flag (ref), Count (ref)
				assert(not Flag, "RecyclingRoot: cannot allocate after destroy")
				local Count1: number = Count
				Count += 1
				
				return Count1
			end,
			addHosts = function(List, Callback1, Callback2)
				-- upvalues: Flag (ref), Tbl (copy), Callback (copy)
				assert(not Flag, "RecyclingRoot: cannot add hosts after destroy")
				local Flag1 = false
				
				for _, Value in List do
					assert(Tbl[Value] == nil, "RecyclingRoot: resource host is already registered")
					Tbl[Value] = { key = Callback1(Value), render = Callback2(Value) }
					Flag1 = true
				end
				if Flag1 and not Flag then
					Callback()
				end
			end,
			removeHosts = function(List)
				-- upvalues: Tbl (copy), Flag (ref), Callback (copy)
				local Flag1 = false
				
				for _, Value in List do
					if Tbl[Value] ~= nil then
						Tbl[Value] = nil
						Flag1 = true
					end
				end
				if Flag1 and not Flag then
					Callback()
				end
			end
		}
		
		return {
			getScope = function(p3)
				-- upvalues: Flag (ref), Data (ref), ViewRecyclerModule (upval), RecyclableViewRegistryModule (upval), RecyclableViewModule (upval), Methods (ref), CreateElementFunction (upval), RecyclableViewHostModule (upval), SignalsExperimentalModule (upval)
				assert(not Flag, "RecyclingRoot: cannot get a Recycling scope after destroy")
				
				if Data == nil then
					local MaxPoolSize = p3.maxPoolSize
					local RecyclingScope = ViewRecyclerModule.Adapter.createRecyclingScope({
						onPoolChanged = if p3.diagnostics == nil then nil else function(p4)
							-- upvalues: p3 (copy), ViewRecyclerModule (upval)
							p3.diagnostics({
								kind = ViewRecyclerModule.Diagnostics.EventKind.PoolChanged,
								action = p4.action,
								itemViewType = p4.viewType,
								occupiedDelta = p4.occupiedDelta,
								vacantDelta = p4.vacantDelta,
								totalDelta = p4.totalDelta
							})
						end,
						adapter = {
							create = function(p4)
								-- upvalues: RecyclableViewRegistryModule (upval), RecyclableViewModule (upval), Methods (upval)
								local Metadata = RecyclableViewRegistryModule.getMetadata(p4)
								assert(Metadata ~= nil, "RecyclingScope: cannot create an unregistered Recyclable view type")
								
								return RecyclableViewModule(Methods.allocateId(), p4, nil, Metadata.readiness, Metadata.hideWhilePending)
							end,
							destroy = function(p4)
								p4.destroy()
							end,
							onCreated = function(p4)
								-- upvalues: Methods (upval), CreateElementFunction (upval), RecyclableViewHostModule (upval)
								Methods.addHosts(p4, function(p5): string
									return `RecyclableView{p5.id}`
								end, function(ItemView)
									-- upvalues: CreateElementFunction (upval), RecyclableViewHostModule (upval)
									return function(CreatePortal)
										-- upvalues: CreateElementFunction (upval), RecyclableViewHostModule (upval), ItemView (copy)
										return CreateElementFunction(RecyclableViewHostModule, { itemView = ItemView, createPortal = CreatePortal })
									end
								end)
							end,
							onEvicted = function(p4)
								-- upvalues: Methods (upval)
								Methods.removeHosts(p4)
							end,
							batch = SignalsExperimentalModule.batch
						}
					})
					Data = {
						bind = function(Tbl)
							-- upvalues: MaxPoolSize (ref), RecyclingScope (copy)
							local Copy = table.clone(Tbl)
							
							if Copy.updateCapacity then
								MaxPoolSize = Copy.capacity
								Copy.updateCapacity = nil
							elseif Copy.capacity == nil then
								Copy.capacity = MaxPoolSize
							else
								MaxPoolSize = Copy.capacity
							end
							return RecyclingScope.bind(Copy)
						end,
						dispose = RecyclingScope.dispose
					}
					
					return Data
				else
					return Data
				end
			end,
			getPortalChildren = function(p3)
				-- upvalues: Tbl (copy)
				local RenderResults = {}
				
				for _, Value in Tbl do
					RenderResults[Value.key] = Value.render(p3)
				end
				return RenderResults
			end,
			destroy = function()
				-- upvalues: Flag (ref), Data (ref), Tbl (copy)
				if Flag then return end
				Flag = true
				
				if Data ~= nil then
					Data.dispose()
				end
				Data = nil
				table.clear(Tbl)
			end
		}
	end
end
return T