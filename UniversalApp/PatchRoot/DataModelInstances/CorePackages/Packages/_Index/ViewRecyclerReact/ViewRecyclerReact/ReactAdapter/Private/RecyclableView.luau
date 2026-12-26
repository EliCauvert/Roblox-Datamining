-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 26.0ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local _ = require(ViewRecyclerReact.Parent.ViewRecycler)
local DestinationModule = require(script.Parent.Destination)
local ViewRecyclerRobloxModule = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
local HostPresentationPhase = ViewRecyclerRobloxModule.HostPresentationPhase
local PlacementKindModule = require(script.Parent.PlacementKind)
local ReactModule = require(ViewRecyclerReact.Parent.React)
local RecyclableViewReadinessModule = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local RecyclableViewRegistryModule = require(script.Parent.RecyclableViewRegistry)
local ReparentableHost = if FFlagViewRecyclerReact084 then nil elseif FFlagViewRecyclerReact08 then nil else ViewRecyclerRobloxModule.ReparentableHost
local SignalsModule = require(ViewRecyclerReact.Parent.Signals)
local SignalsExperimentalModule = require(ViewRecyclerReact.Parent.SignalsExperimental)
local SignalsSchedulerModule = require(ViewRecyclerReact.Parent.SignalsScheduler)

return if FFlagViewRecyclerReact084 then function(Id, ItemViewType, p1, p2)
	-- upvalues: RecyclableViewRegistryModule (copy), SignalsModule (copy), ReactModule (copy), RecyclableViewReadinessModule (copy), DestinationModule (copy), HostPresentationPhase (copy), SignalsSchedulerModule (copy), SignalsExperimentalModule (copy)
	local Metadata = RecyclableViewRegistryModule.getMetadata(ItemViewType)
	assert(Metadata ~= nil, "RecyclableView: unknown Recyclable view type")
	local Readiness = Metadata.readiness
	local HideWhilePending = Metadata.hideWhilePending
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(p1)
	local Signal4, Signal2_3 = SignalsModule.createSignal(p1 ~= nil)
	local Binding, Binding2 = ReactModule.createBinding(false)
	local A: number = if p1 == nil then 0 else 1
	local Signal2_4 = nil
	local Signal5 = nil
	
	if Readiness == RecyclableViewReadinessModule.ReadyOnCommit then
		Signal5, Signal2_4 = SignalsModule.createSignal(A)
	else
		Signal5 = function(_)
			-- upvalues: A (ref)
			return A
		end
		
		Signal2_4 = function(_) end
	end
	local Frame = Instance.new("Frame")
	Frame.Name = `ListItemViewFrame{Id}`
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new()
	Frame.Size = UDim2.new()
	local DestroyingConnection = Frame.Destroying:Connect(function() end)
	local v1 = nil
	local v2 = nil
	local List = DestinationModule.Kind.List
	local IsReadyOnAssignmentMatch = true
	local ContentMounted = false
	local v3 = nil
	local v4 = nil
	local Flag = false
	local Flag1 = false
	local v5 = nil
	local v6 = nil
	
	local function detachState(p3) --[[ Line: 145 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DestinationModule (upval), v6 (ref), Frame (copy)
		if p3 ~= nil then
			local Destination = p3.destination
			DestinationModule.behaviors[Destination.kind].detach(v6, Frame, Destination)
		end
	end
	
	local function resolvePhase() --[[ Line: 152 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v2 (ref), HostPresentationPhase (upval), ContentMounted (ref), Readiness (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), HideWhilePending (copy)
		return if v2 == nil then HostPresentationPhase.Hidden elseif ContentMounted then if Readiness == RecyclableViewReadinessModule.ReadyOnAssignment or IsReadyOnAssignmentMatch then HostPresentationPhase.Presented elseif HideWhilePending then HostPresentationPhase.Hidden else HostPresentationPhase.Pending else HostPresentationPhase.Hidden
	end
	
	local function publish(p3, p4)
		-- upvalues: DestinationModule (upval), v6 (ref), Frame (copy), v3 (ref), v4 (ref)
		local Destination = p3.destination
		DestinationModule.behaviors[Destination.kind].present(v6, Frame, Destination, p4)
		v3 = p3
		v4 = p4
	end
	
	v5 = function()
		-- upvalues: Flag1 (ref), v2 (ref), Flag (ref), HostPresentationPhase (upval), ContentMounted (ref), Readiness (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), HideWhilePending (copy), v3 (ref), v4 (ref), DestinationModule (upval), v6 (ref), Frame (copy), resolvePhase (copy)
		Flag1 = false
		local v7 = v2
		
		if v7 == nil or Flag then return end
		local ResolvePhaseResult = resolvePhase()
		
		if v3 ~= v7 or v4 ~= ResolvePhaseResult then
			local Destination = v7.destination
			DestinationModule.behaviors[Destination.kind].present(v6, Frame, Destination, ResolvePhaseResult)
			v3 = v7
			v4 = ResolvePhaseResult
		end
	end
	
	local function requestPublication() --[[ Line: 185 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref)
		if not Flag1 then
			Flag1 = true
			SignalsSchedulerModule.schedule(v5)
		end
	end
	
	local function sameDestinationOwner(Destination, Destination1) --[[ Line: 217 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: DestinationModule (upval)
		return Destination.kind == Destination1.kind and DestinationModule.behaviors[Destination.kind].sameOwner(Destination, Destination1)
	end
	
	v6 = {
		id = Id,
		viewType = ItemViewType,
		itemViewType = ItemViewType,
		signal = Signal,
		indexSignal = Signal1,
		itemSignal = function(p3)
			-- upvalues: Signal3 (copy), DestinationModule (upval), List (ref)
			local SignalResult = Signal3(p3)
			assert(SignalResult ~= nil, "RecyclableView: item read before first Assignment")
			
			return DestinationModule.behaviors[List].readItem(SignalResult.value, p3)
		end,
		itemKeySignal = function(p3)
			-- upvalues: Signal3 (copy)
			local SignalResult = Signal3(p3)
			assert(SignalResult ~= nil, "RecyclableView: item key read before first Assignment")
			
			return SignalResult.key
		end,
		hasItem = Signal4,
		transition = function(p3)
			-- upvalues: Flag (ref), v2 (ref), DestinationModule (upval), v6 (ref), Frame (copy), v3 (ref), v4 (ref), v1 (ref), HostPresentationPhase (upval), List (ref), Readiness (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), A (ref), SignalsExperimentalModule (upval), Signal2_2 (copy), Signal4 (copy), Signal2_3 (copy), Signal2_4 (ref), Signal2_1 (copy), Signal2 (copy), Binding2 (copy), Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref), detachState (copy), sameDestinationOwner (copy)
			if Flag then
				assert(p3 == nil, "RecyclableView: cannot transition an occupied state after destroy")
				
				return
			end
			local v7 = v2
			local Assignment = if v7 == nil then nil else v7.assignment
			local Assignment1 = if p3 == nil then nil else p3.assignment
			local Destination = if v7 == nil then nil else v7.destination
			local Destination1 = if p3 == nil then nil else p3.destination
			
			if Destination ~= nil and (Destination1 == nil or not sameDestinationOwner(Destination, Destination1)) then
				detachState(v7)
				v3 = nil
				v4 = nil
			end
			if Assignment ~= nil and Assignment ~= Assignment1 then
				local v8 = v1
				
				if v8 ~= nil then
					v8.clearSelection()
				end
			end
			v2 = p3
			
			if Destination1 ~= nil then
				DestinationModule.behaviors[Destination1.kind].attach(Frame, Destination1)
			end
			if p3 ~= nil and v3 == nil then
				local Hidden = HostPresentationPhase.Hidden
				local Destination2 = p3.destination
				DestinationModule.behaviors[Destination2.kind].present(v6, Frame, Destination2, Hidden)
				v3 = p3
				v4 = Hidden
			end
			local Kind = if p3 == nil then nil else p3.destination.kind
			local IsNotAssignmentMatch: boolean = Assignment1 ~= nil and (Assignment ~= Assignment1 or List ~= Kind)
			local IsNotAssignmentMatch1: boolean = Readiness == RecyclableViewReadinessModule.ReadyOnCommit and (Assignment1 ~= nil and (Assignment ~= Assignment1 or not IsReadyOnAssignmentMatch))
			
			if IsNotAssignmentMatch1 then
				A += 1
			end
			IsReadyOnAssignmentMatch = Assignment1 ~= nil and (Readiness == RecyclableViewReadinessModule.ReadyOnAssignment or not IsNotAssignmentMatch1 and IsReadyOnAssignmentMatch)
			SignalsExperimentalModule.batch(function()
				-- upvalues: IsNotAssignmentMatch (copy), List (upval), Kind (copy), Signal2_2 (upval), Assignment1 (copy), Signal4 (upval), Signal2_3 (upval), IsNotAssignmentMatch1 (copy), Signal2_4 (upval), A (upval), Signal2_1 (upval), p3 (copy), Signal2 (upval), Readiness (upval), RecyclableViewReadinessModule (upval), Binding2 (upval), Flag1 (upval), SignalsSchedulerModule (upval), v5 (upval)
				if IsNotAssignmentMatch then
					List = Kind
					Signal2_2(Assignment1)
					
					if not Signal4(false) then
						Signal2_3(true)
					end
				end
				if IsNotAssignmentMatch1 then
					Signal2_4(A)
				end
				Signal2_1(if p3 == nil then nil else p3.index)
				Signal2(Assignment1)
				
				if Readiness == RecyclableViewReadinessModule.ReadyOnCommit and (Assignment1 == nil or IsNotAssignmentMatch1) then
					Binding2(Assignment1 ~= nil)
				end
				if p3 ~= nil and not Flag1 then
					Flag1 = true
					SignalsSchedulerModule.schedule(v5)
				end
			end)
		end,
		pending = Binding,
		contentRevision = Signal5,
		commitContent = function(p3): boolean
			-- upvalues: Flag (ref), Readiness (copy), RecyclableViewReadinessModule (upval), v2 (ref), A (ref), IsReadyOnAssignmentMatch (ref), SignalsExperimentalModule (upval), Binding2 (copy), Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref), requestPublication (copy)
			if Flag or Readiness ~= RecyclableViewReadinessModule.ReadyOnCommit or v2 == nil or p3 ~= A then
				return false
			else
				IsReadyOnAssignmentMatch = true
				SignalsExperimentalModule.batch(function()
					-- upvalues: Binding2 (upval), Flag1 (upval), SignalsSchedulerModule (upval), v5 (upval), requestPublication (upval)
					Binding2(false)
					requestPublication()
				end)
				
				return true
			end
		end,
		setContentMounted = function(Value)
			-- upvalues: Flag (ref), ContentMounted (ref), v2 (ref), SignalsExperimentalModule (upval), requestPublication (copy)
			if Flag or ContentMounted == Value then return end
			ContentMounted = Value
			
			if Value and v2 ~= nil then
				SignalsExperimentalModule.batch(requestPublication)
			end
		end,
		isReadyOnAssignment = function(): boolean
			-- upvalues: Flag (ref), ContentMounted (ref), Readiness (copy), RecyclableViewReadinessModule (upval)
			return not Flag and (ContentMounted and Readiness == RecyclableViewReadinessModule.ReadyOnAssignment)
		end,
		compositionPlacement = function(_)
			-- upvalues: p2 (copy)
			return p2
		end,
		portalFrame = function(_)
			-- upvalues: Flag (ref), Frame (copy)
			return if Flag then nil else Frame
		end,
		bindHost = function(p3)
			-- upvalues: Flag (ref), v1 (ref)
			assert(not Flag, "RecyclableView: cannot bind a destroyed host")
			assert(v1 == nil, "RecyclableView: host is already bound")
			v1 = p3
			local Flag1 = true
			
			return function()
				-- upvalues: Flag1 (ref), v1 (upval), p3 (copy)
				if Flag1 and v1 == p3 then
					Flag1 = false
					v1 = nil
				end
			end
		end,
		isHostDestroyed = function()
			-- upvalues: Flag (ref), DestroyingConnection (copy)
			return Flag or not DestroyingConnection.Connected
		end,
		destroy = function()
			-- upvalues: Flag (ref), v2 (ref), DestinationModule (upval), v6 (ref), Frame (copy), v1 (ref), Binding2 (copy), DestroyingConnection (copy), detachState (copy)
			if Flag then return end
			Flag = true
			local v7 = v2
			detachState(v7)
			v2 = nil
			v1 = nil
			Binding2(false)
			DestroyingConnection:Disconnect()
			Frame.Parent = nil
			Frame:Destroy()
		end
	}
	
	return v6
end elseif FFlagViewRecyclerReact08 then function(Id, ItemViewType, p1, p2)
	-- upvalues: RecyclableViewRegistryModule (copy), SignalsModule (copy), ReactModule (copy), RecyclableViewReadinessModule (copy), DestinationModule (copy), HostPresentationPhase (copy), SignalsSchedulerModule (copy), SignalsExperimentalModule (copy)
	local Metadata = RecyclableViewRegistryModule.getMetadata(ItemViewType)
	assert(Metadata ~= nil, "RecyclableView: unknown Recyclable view type")
	local Readiness = Metadata.readiness
	local HideWhilePending = Metadata.hideWhilePending
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(p1)
	local Signal4, Signal2_3 = SignalsModule.createSignal(p1 ~= nil)
	local Binding, Binding2 = ReactModule.createBinding(false)
	local A: number = if p1 == nil then 0 else 1
	local Signal2_4 = nil
	local Signal5 = nil
	
	if Readiness == RecyclableViewReadinessModule.ReadyOnCommit then
		Signal5, Signal2_4 = SignalsModule.createSignal(A)
	else
		Signal5 = function(_)
			-- upvalues: A (ref)
			return A
		end
		
		Signal2_4 = function(_) end
	end
	local Frame = Instance.new("Frame")
	Frame.Name = `ListItemViewFrame{Id}`
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new()
	Frame.Size = UDim2.new()
	local DestroyingConnection = Frame.Destroying:Connect(function() end)
	local v1 = nil
	local v2 = nil
	local List = DestinationModule.Kind.List
	local IsReadyOnAssignmentMatch = true
	local ContentMounted = false
	local v3 = nil
	local v4 = nil
	local Flag = false
	local Flag1 = false
	local v5 = nil
	local v6 = nil
	
	local function detachState(p3) --[[ Line: 416 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DestinationModule (upval), v6 (ref), Frame (copy)
		if p3 ~= nil then
			local Destination = p3.destination
			DestinationModule.behaviors[Destination.kind].detach(v6, Frame, Destination)
		end
	end
	
	local function resolvePhase() --[[ Line: 423 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v2 (ref), HostPresentationPhase (upval), ContentMounted (ref), Readiness (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), HideWhilePending (copy)
		return if v2 == nil then HostPresentationPhase.Hidden elseif ContentMounted then if Readiness == RecyclableViewReadinessModule.ReadyOnAssignment or IsReadyOnAssignmentMatch then HostPresentationPhase.Presented elseif HideWhilePending then HostPresentationPhase.Hidden else HostPresentationPhase.Pending else HostPresentationPhase.Hidden
	end
	
	local function publish(p3, p4)
		-- upvalues: DestinationModule (upval), v6 (ref), Frame (copy), v3 (ref), v4 (ref)
		local Destination = p3.destination
		DestinationModule.behaviors[Destination.kind].present(v6, Frame, Destination, p4)
		v3 = p3
		v4 = p4
	end
	
	v5 = function()
		-- upvalues: Flag1 (ref), v2 (ref), Flag (ref), HostPresentationPhase (upval), ContentMounted (ref), Readiness (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), HideWhilePending (copy), v3 (ref), v4 (ref), DestinationModule (upval), v6 (ref), Frame (copy), resolvePhase (copy)
		Flag1 = false
		local v7 = v2
		
		if v7 == nil or Flag then return end
		local ResolvePhaseResult = resolvePhase()
		
		if v3 ~= v7 or v4 ~= ResolvePhaseResult then
			local Destination = v7.destination
			DestinationModule.behaviors[Destination.kind].present(v6, Frame, Destination, ResolvePhaseResult)
			v3 = v7
			v4 = ResolvePhaseResult
		end
	end
	
	local function requestPublication() --[[ Line: 456 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref)
		if not Flag1 then
			Flag1 = true
			SignalsSchedulerModule.schedule(v5)
		end
	end
	
	local function sameDestinationOwner(Destination, Destination1) --[[ Line: 488 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: DestinationModule (upval)
		return Destination.kind == Destination1.kind and DestinationModule.behaviors[Destination.kind].sameOwner(Destination, Destination1)
	end
	
	v6 = {
		id = Id,
		viewType = ItemViewType,
		itemViewType = ItemViewType,
		signal = Signal,
		indexSignal = Signal1,
		itemSignal = function(p3)
			-- upvalues: Signal3 (copy), DestinationModule (upval), List (ref)
			local SignalResult = Signal3(p3)
			assert(SignalResult ~= nil, "RecyclableView: item read before first Assignment")
			
			return DestinationModule.behaviors[List].readItem(SignalResult.value, p3)
		end,
		itemKeySignal = function(p3)
			-- upvalues: Signal3 (copy)
			local SignalResult = Signal3(p3)
			assert(SignalResult ~= nil, "RecyclableView: item key read before first Assignment")
			
			return SignalResult.key
		end,
		hasItem = Signal4,
		transition = function(p3)
			-- upvalues: Flag (ref), v2 (ref), DestinationModule (upval), v6 (ref), Frame (copy), v3 (ref), v4 (ref), v1 (ref), HostPresentationPhase (upval), List (ref), Readiness (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), A (ref), SignalsExperimentalModule (upval), Signal2_2 (copy), Signal4 (copy), Signal2_3 (copy), Signal2_4 (ref), Signal2_1 (copy), Signal2 (copy), Binding2 (copy), Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref), detachState (copy), sameDestinationOwner (copy)
			if Flag then
				assert(p3 == nil, "RecyclableView: cannot transition an occupied state after destroy")
				
				return
			end
			local v7 = v2
			local Assignment = if v7 == nil then nil else v7.assignment
			local Assignment1 = if p3 == nil then nil else p3.assignment
			local Destination = if v7 == nil then nil else v7.destination
			local Destination1 = if p3 == nil then nil else p3.destination
			
			if Destination ~= nil and (Destination1 == nil or not sameDestinationOwner(Destination, Destination1)) then
				detachState(v7)
				v3 = nil
				v4 = nil
			end
			if Assignment ~= nil and Assignment ~= Assignment1 then
				local v8 = v1
				
				if v8 ~= nil then
					v8.clearSelection()
				end
			end
			v2 = p3
			
			if Destination1 ~= nil then
				DestinationModule.behaviors[Destination1.kind].attach(Frame, Destination1)
			end
			if p3 ~= nil and v3 == nil then
				local Hidden = HostPresentationPhase.Hidden
				local Destination2 = p3.destination
				DestinationModule.behaviors[Destination2.kind].present(v6, Frame, Destination2, Hidden)
				v3 = p3
				v4 = Hidden
			end
			local Kind = if p3 == nil then nil else p3.destination.kind
			local IsNotAssignmentMatch: boolean = Assignment1 ~= nil and (Assignment ~= Assignment1 or List ~= Kind)
			local IsNotAssignmentMatch1: boolean = Readiness == RecyclableViewReadinessModule.ReadyOnCommit and (Assignment1 ~= nil and (Assignment ~= Assignment1 or not IsReadyOnAssignmentMatch))
			
			if IsNotAssignmentMatch1 then
				A += 1
			end
			IsReadyOnAssignmentMatch = Assignment1 ~= nil and (Readiness == RecyclableViewReadinessModule.ReadyOnAssignment or not IsNotAssignmentMatch1 and IsReadyOnAssignmentMatch)
			SignalsExperimentalModule.batch(function()
				-- upvalues: IsNotAssignmentMatch (copy), List (upval), Kind (copy), Signal2_2 (upval), Assignment1 (copy), Signal4 (upval), Signal2_3 (upval), IsNotAssignmentMatch1 (copy), Signal2_4 (upval), A (upval), Signal2_1 (upval), p3 (copy), Signal2 (upval), Readiness (upval), RecyclableViewReadinessModule (upval), Binding2 (upval), Flag1 (upval), SignalsSchedulerModule (upval), v5 (upval)
				if IsNotAssignmentMatch then
					List = Kind
					Signal2_2(Assignment1)
					
					if not Signal4(false) then
						Signal2_3(true)
					end
				end
				if IsNotAssignmentMatch1 then
					Signal2_4(A)
				end
				Signal2_1(if p3 == nil then nil else p3.index)
				Signal2(Assignment1)
				
				if Readiness == RecyclableViewReadinessModule.ReadyOnCommit and (Assignment1 == nil or IsNotAssignmentMatch1) then
					Binding2(Assignment1 ~= nil)
				end
				if p3 ~= nil and not Flag1 then
					Flag1 = true
					SignalsSchedulerModule.schedule(v5)
				end
			end)
		end,
		pending = Binding,
		contentRevision = Signal5,
		commitContent = function(p3): boolean
			-- upvalues: Flag (ref), Readiness (copy), RecyclableViewReadinessModule (upval), v2 (ref), A (ref), IsReadyOnAssignmentMatch (ref), SignalsExperimentalModule (upval), Binding2 (copy), Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref), requestPublication (copy)
			if Flag or Readiness ~= RecyclableViewReadinessModule.ReadyOnCommit or v2 == nil or p3 ~= A then
				return false
			else
				IsReadyOnAssignmentMatch = true
				SignalsExperimentalModule.batch(function()
					-- upvalues: Binding2 (upval), Flag1 (upval), SignalsSchedulerModule (upval), v5 (upval), requestPublication (upval)
					Binding2(false)
					requestPublication()
				end)
				
				return true
			end
		end,
		setContentMounted = function(Value)
			-- upvalues: Flag (ref), ContentMounted (ref), v2 (ref), SignalsExperimentalModule (upval), requestPublication (copy)
			if Flag or ContentMounted == Value then return end
			ContentMounted = Value
			
			if Value and v2 ~= nil then
				SignalsExperimentalModule.batch(requestPublication)
			end
		end,
		compositionPlacement = function(_)
			-- upvalues: p2 (copy)
			return p2
		end,
		portalFrame = function(_)
			-- upvalues: Flag (ref), Frame (copy)
			return if Flag then nil else Frame
		end,
		bindHost = function(p3)
			-- upvalues: Flag (ref), v1 (ref)
			assert(not Flag, "RecyclableView: cannot bind a destroyed host")
			assert(v1 == nil, "RecyclableView: host is already bound")
			v1 = p3
			local Flag1 = true
			
			return function()
				-- upvalues: Flag1 (ref), v1 (upval), p3 (copy)
				if Flag1 and v1 == p3 then
					Flag1 = false
					v1 = nil
				end
			end
		end,
		isHostDestroyed = function()
			-- upvalues: Flag (ref), DestroyingConnection (copy)
			return Flag or not DestroyingConnection.Connected
		end,
		destroy = function()
			-- upvalues: Flag (ref), v2 (ref), DestinationModule (upval), v6 (ref), Frame (copy), v1 (ref), Binding2 (copy), DestroyingConnection (copy), detachState (copy)
			if Flag then return end
			Flag = true
			local v7 = v2
			detachState(v7)
			v2 = nil
			v1 = nil
			Binding2(false)
			DestroyingConnection:Disconnect()
			Frame.Parent = nil
			Frame:Destroy()
		end
	}
	
	return v6
end else function(Id, ItemViewType, p1, p2, p3)
	-- upvalues: RecyclableViewRegistryModule (copy), SignalsModule (copy), ReactModule (copy), RecyclableViewReadinessModule (copy), ReparentableHost (ref), PlacementKindModule (copy), HostPresentationPhase (copy), SignalsSchedulerModule (copy), SignalsExperimentalModule (copy)
	local Metadata = RecyclableViewRegistryModule.getMetadata(ItemViewType)
	assert(Metadata ~= nil, "RecyclableView: unknown Recyclable view type")
	local p4 = p2 or Metadata.readiness
	local HideWhilePending = if p3 == nil then Metadata.hideWhilePending else p3
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(p1)
	local Signal4, Signal2_3 = SignalsModule.createSignal(p1 ~= nil)
	local Signal5, Signal2_4 = SignalsModule.createSignal(nil)
	local Binding, Binding2 = ReactModule.createBinding(false)
	local A: number = if p1 == nil then 0 else 1
	local Signal2_5 = nil
	local Signal6 = nil
	
	if p4 == RecyclableViewReadinessModule.ReadyOnCommit then
		Signal6, Signal2_5 = SignalsModule.createSignal(A)
	else
		Signal6 = function(_)
			-- upvalues: A (ref)
			return A
		end
		
		Signal2_5 = function(_) end
	end
	local Frame = Instance.new("Frame")
	Frame.Name = `ListItemViewFrame{Id}`
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new()
	Frame.Size = UDim2.new()
	local v1 = nil
	local v2 = nil
	local Composition = nil
	local IsReadyOnAssignmentMatch = true
	local ContentMounted = false
	local v3 = nil
	local v4 = nil
	local Flag = false
	local Flag1 = false
	local v5 = nil
	
	local function resetCompositionHost() --[[ Line: 682 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: ReparentableHost (upval), Frame (copy)
		ReparentableHost.detach(Frame)
		Frame.AnchorPoint = Vector2.zero
		Frame.Position = UDim2.new()
		Frame.Size = UDim2.new()
		Frame.AutomaticSize = Enum.AutomaticSize.None
	end
	
	local function detachState(p5) --[[ Line: 690 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: PlacementKindModule (upval), ReparentableHost (upval), Frame (copy), resetCompositionHost (copy)
		if p5 == nil then return end
		local Destination = p5.destination
		
		if Destination.kind == PlacementKindModule.List then
			Destination.sink.apply(nil)
		else
			resetCompositionHost()
		end
	end
	
	local function resolvePhase() --[[ Line: 702 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v2 (ref), HostPresentationPhase (upval), ContentMounted (ref), p4 (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), HideWhilePending (copy)
		return if v2 == nil then HostPresentationPhase.Hidden elseif ContentMounted then if p4 == RecyclableViewReadinessModule.ReadyOnAssignment or IsReadyOnAssignmentMatch then HostPresentationPhase.Presented elseif HideWhilePending then HostPresentationPhase.Hidden else HostPresentationPhase.Pending else HostPresentationPhase.Hidden
	end
	
	local function publish(p5, Phase)
		-- upvalues: PlacementKindModule (upval), Frame (copy), ReparentableHost (upval), HostPresentationPhase (upval), v3 (ref), v4 (ref)
		local Destination = p5.destination
		
		if Destination.kind == PlacementKindModule.List then
			Destination.sink.apply({ host = Frame, phase = Phase, state = Destination.state })
		else
			if Frame.Parent ~= Destination.placeholder or Frame.AutomaticSize ~= Destination.automaticSize then
				ReparentableHost.place(Frame, Destination)
			end
			Frame.Visible = Phase ~= HostPresentationPhase.Hidden
		end
		v3 = p5
		v4 = Phase
	end
	
	v5 = function()
		-- upvalues: Flag1 (ref), v2 (ref), Flag (ref), HostPresentationPhase (upval), ContentMounted (ref), p4 (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), HideWhilePending (copy), v3 (ref), v4 (ref), publish (copy), resolvePhase (copy)
		Flag1 = false
		local v6 = v2
		
		if v6 == nil or Flag then return end
		local ResolvePhaseResult = resolvePhase()
		
		if v3 ~= v6 or v4 ~= ResolvePhaseResult then
			publish(v6, ResolvePhaseResult)
		end
	end
	
	local function requestPublication() --[[ Line: 751 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref)
		if not Flag1 then
			Flag1 = true
			SignalsSchedulerModule.schedule(v5)
		end
	end
	
	return {
		id = Id,
		viewType = ItemViewType,
		itemViewType = ItemViewType,
		signal = Signal,
		indexSignal = Signal1,
		itemSignal = function(p5)
			-- upvalues: Signal3 (copy), Composition (ref), PlacementKindModule (upval)
			local SignalResult = Signal3(p5)
			assert(SignalResult ~= nil, "RecyclableView: item read before first Assignment")
			
			return if Composition == PlacementKindModule.Composition then SignalResult.value(p5) else SignalResult.value
		end,
		itemKeySignal = function(p5)
			-- upvalues: Signal3 (copy)
			local SignalResult = Signal3(p5)
			assert(SignalResult ~= nil, "RecyclableView: item key read before first Assignment")
			
			return SignalResult.key
		end,
		hasItem = Signal4,
		transition = function(p5)
			-- upvalues: Flag (ref), v2 (ref), PlacementKindModule (upval), ReparentableHost (upval), Frame (copy), v3 (ref), v4 (ref), v1 (ref), publish (copy), HostPresentationPhase (upval), Composition (ref), p4 (copy), RecyclableViewReadinessModule (upval), IsReadyOnAssignmentMatch (ref), A (ref), SignalsExperimentalModule (upval), Signal2_2 (copy), Signal4 (copy), Signal2_3 (copy), Signal2_5 (ref), Signal2_1 (copy), Signal2 (copy), Signal2_4 (copy), Binding2 (copy), Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref), resetCompositionHost (copy), detachState (copy)
			if Flag then
				assert(p5 == nil, "RecyclableView: cannot transition an occupied state after destroy")
				
				return
			end
			local v6 = v2
			local Assignment = if v6 == nil then nil else v6.assignment
			local Assignment1 = if p5 == nil then nil else p5.assignment
			local Destination = if v6 == nil then nil else v6.destination
			local Destination1 = if p5 == nil then nil else p5.destination
			
			if Destination ~= nil and (Destination1 == nil or (Destination.kind ~= Destination1.kind or (Destination.kind == PlacementKindModule.List and Destination.sink ~= Destination1.sink or Destination.kind == PlacementKindModule.Composition and Destination.placementId ~= Destination1.placementId))) then
				detachState(v6)
				v3 = nil
				v4 = nil
			end
			if Assignment ~= nil and Assignment ~= Assignment1 then
				local v7 = v1
				
				if v7 ~= nil then
					v7.clearSelection()
				end
			end
			v2 = p5
			
			if p5 ~= nil and v3 == nil then
				publish(p5, HostPresentationPhase.Hidden)
			end
			local Kind = if p5 == nil then nil else p5.destination.kind
			local IsNotAssignmentMatch: boolean = Assignment1 ~= nil and (Assignment ~= Assignment1 or Composition ~= Kind)
			local IsNotAssignmentMatch1: boolean = p4 == RecyclableViewReadinessModule.ReadyOnCommit and (Assignment1 ~= nil and (Assignment ~= Assignment1 or not IsReadyOnAssignmentMatch))
			
			if IsNotAssignmentMatch1 then
				A += 1
			end
			IsReadyOnAssignmentMatch = Assignment1 ~= nil and (p4 == RecyclableViewReadinessModule.ReadyOnAssignment or not IsNotAssignmentMatch1 and IsReadyOnAssignmentMatch)
			SignalsExperimentalModule.batch(function()
				-- upvalues: IsNotAssignmentMatch (copy), Composition (upval), Kind (copy), Signal2_2 (upval), Assignment1 (copy), Signal4 (upval), Signal2_3 (upval), IsNotAssignmentMatch1 (copy), Signal2_5 (upval), A (upval), Signal2_1 (upval), p5 (copy), Signal2 (upval), Signal2_4 (upval), p4 (upval), RecyclableViewReadinessModule (upval), Binding2 (upval), Flag1 (upval), SignalsSchedulerModule (upval), v5 (upval)
				if IsNotAssignmentMatch then
					Composition = Kind
					Signal2_2(Assignment1)
					
					if not Signal4(false) then
						Signal2_3(true)
					end
				end
				if IsNotAssignmentMatch1 then
					Signal2_5(A)
				end
				Signal2_1(if p5 == nil then nil else p5.index)
				Signal2(Assignment1)
				Signal2_4(if p5 == nil then nil else p5.destination.compositionPlacement)
				
				if p4 == RecyclableViewReadinessModule.ReadyOnCommit and (Assignment1 == nil or IsNotAssignmentMatch1) then
					Binding2(Assignment1 ~= nil)
				end
				if p5 ~= nil and not Flag1 then
					Flag1 = true
					SignalsSchedulerModule.schedule(v5)
				end
			end)
		end,
		pending = Binding,
		contentRevision = Signal6,
		commitContent = function(p5): boolean
			-- upvalues: Flag (ref), p4 (copy), RecyclableViewReadinessModule (upval), v2 (ref), A (ref), IsReadyOnAssignmentMatch (ref), SignalsExperimentalModule (upval), Binding2 (copy), Flag1 (ref), SignalsSchedulerModule (upval), v5 (ref), requestPublication (copy)
			if Flag or p4 ~= RecyclableViewReadinessModule.ReadyOnCommit or v2 == nil or p5 ~= A then
				return false
			else
				IsReadyOnAssignmentMatch = true
				SignalsExperimentalModule.batch(function()
					-- upvalues: Binding2 (upval), Flag1 (upval), SignalsSchedulerModule (upval), v5 (upval), requestPublication (upval)
					Binding2(false)
					requestPublication()
				end)
				
				return true
			end
		end,
		setContentMounted = function(Value)
			-- upvalues: Flag (ref), ContentMounted (ref), v2 (ref), SignalsExperimentalModule (upval), requestPublication (copy)
			if Flag or ContentMounted == Value then return end
			ContentMounted = Value
			
			if Value and v2 ~= nil then
				SignalsExperimentalModule.batch(requestPublication)
			end
		end,
		readiness = p4,
		hideWhilePending = HideWhilePending,
		compositionPlacement = Signal5,
		portalFrame = function(_)
			-- upvalues: Flag (ref), Frame (copy)
			return if Flag then nil else Frame
		end,
		bindHost = function(p5)
			-- upvalues: Flag (ref), v1 (ref)
			assert(not Flag, "RecyclableView: cannot bind a destroyed host")
			assert(v1 == nil, "RecyclableView: host is already bound")
			v1 = p5
			local Flag1 = true
			
			return function()
				-- upvalues: Flag1 (ref), v1 (upval), p5 (copy)
				if Flag1 and v1 == p5 then
					Flag1 = false
					v1 = nil
				end
			end
		end,
		clearSelection = function()
			-- upvalues: v1 (ref)
			local v6 = v1
			
			if v6 ~= nil then
				v6.clearSelection()
			end
		end,
		detachFromPlaceholder = function(p5)
			-- upvalues: v1 (ref)
			local v6 = v1
			
			if v6 ~= nil then
				v6.detachFromPlaceholder(p5)
			end
		end,
		destroy = function()
			-- upvalues: Flag (ref), v2 (ref), PlacementKindModule (upval), ReparentableHost (upval), Frame (copy), v1 (ref), Binding2 (copy), resetCompositionHost (copy), detachState (copy)
			if Flag then return end
			Flag = true
			local v6 = v2
			detachState(v6)
			v2 = nil
			v1 = nil
			Binding2(false)
			Frame.Parent = nil
			Frame:Destroy()
		end
	}
end