-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.8ms ]]

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
local Parent = NotificationsOrchestrator.Parent
local _ = require(Parent.Signals)
local CreateSessionScopedSignalFunction = require(Parent.SignalsUtils).createSessionScopedSignal
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local OrchestratorDebugLoggerModule = require(NotificationsOrchestrator.Internal.OrchestratorDebugLogger)
local ExposureTrackerModule = require(NotificationsOrchestrator.Internal.ExposureTracker)
local FFlagEnableNotificationsOrchestratorUnifiedLoggingModule = require(NotificationsOrchestrator.Flags.FFlagEnableNotificationsOrchestratorUnifiedLogging)
local EvaluateModule = require(NotificationsOrchestrator.Internal.evaluate)
local SlotGroupBySlotIdModule = require(NotificationsOrchestrator.Config.SlotGroupBySlotId)
local SlotConfigBySlotIdModule = require(NotificationsOrchestrator.Config.SlotConfigBySlotId)
local GetSlotConfigFunction = SlotConfigBySlotIdModule.getSlotConfig
local SlotConfigBySlotId = SlotConfigBySlotIdModule.SlotConfigBySlotId
local GetSlotGroupConfigFunction = require(NotificationsOrchestrator.Config.SlotGroupConfigByGroupId).getSlotGroupConfig
local _ = require(NotificationsOrchestrator.Types)
local RunService = game:GetService("RunService")

local function sendReportLog(p1)
	-- upvalues: NotificationsOrchestrator (copy)
	pcall(function()
		-- upvalues: NotificationsOrchestrator (upval), p1 (copy)
		require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(p1)
	end)
end

local function reportLogFromEntry(Active, EventType, Reason, ActionId)
	return {
		slot = Active.slotId,
		eventType = EventType,
		reason = Reason,
		actionId = ActionId,
		handle = Active.handle,
		lifecycleKey = Active.lifecycleKey,
		source = Active.source,
		itemId = Active.itemId,
		itemType = Active.itemType
	}
end

return function()
	-- upvalues: LocalUserIdStore (copy), CreateSessionScopedSignalFunction (copy), SlotGroupBySlotIdModule (copy), SlotConfigBySlotId (copy), GetSlotGroupConfigFunction (copy), GetSlotConfigFunction (copy), EvaluateModule (copy), ExposureTrackerModule (copy), FFlagEnableNotificationsOrchestratorUnifiedLoggingModule (copy), NotificationsOrchestrator (copy), OrchestratorDebugLoggerModule (copy), RunService (copy)
	local T = {}
	local Actives = {}
	local Tbl = {}
	local Count = 0
	local SubmissionOrder = 0
	local CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
	local InExperienceShopOpen = false
	
	local function resetQueuesIfSessionChanged() --[[ Line: 125 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: LocalUserIdStore (upval), CurrentUserId (ref), Actives (copy), Tbl (copy)
		local CurrentUserId1 = LocalUserIdStore.getCurrentUserId(false)
		
		if CurrentUserId1 ~= CurrentUserId then
			CurrentUserId = CurrentUserId1
			table.clear(Actives)
			table.clear(Tbl)
		end
	end
	
	local function slotSignals(SlotId) --[[ Line: 135 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: T (copy), CreateSessionScopedSignalFunction (upval)
		local Entry = T[SlotId]
		
		if Entry == nil then
			local SessionScopedSignal, SessionScopedSignal2 = CreateSessionScopedSignalFunction(nil)
			local Data = {
				getActive = SessionScopedSignal,
				setActive = SessionScopedSignal2
			}
			T[SlotId] = Data
			
			return Data
		else
			return Entry
		end
	end
	
	local function slotGroup(p1)
		-- upvalues: SlotGroupBySlotIdModule (upval)
		return SlotGroupBySlotIdModule[p1]
	end
	
	local function queueKeyForSlot(SlotId): string --[[ Line: 158 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: SlotGroupBySlotIdModule (upval)
		local SlotGroupBySlotIdModuleEntry = SlotGroupBySlotIdModule[SlotId]
		
		return if SlotGroupBySlotIdModuleEntry == nil then `slot:{SlotId}` else `group:{SlotGroupBySlotIdModuleEntry}`
	end
	
	local function getQueue(QueueKey) --[[ Line: 167 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl (copy)
		local Entry = Tbl[QueueKey]
		
		if Entry == nil then
			local Config = { active = nil, waiting = {} }
			Tbl[QueueKey] = Config
			
			return Config
		else
			return Entry
		end
	end
	
	local function publish(Active)
		-- upvalues: T (copy), CreateSessionScopedSignalFunction (upval), slotSignals (copy)
		local Payload = Active.payload
		
		if Payload == nil then
			local SlotId = Active.slotId
			local SlotSignalsResult = slotSignals(SlotId)
			SlotSignalsResult.setActive(nil)
		else
			local SlotId = Active.slotId
			local SlotSignalsResult1 = slotSignals(SlotId)
			SlotSignalsResult1.setActive({ handle = Active.handle, payload = Payload })
		end
	end
	
	local function removeFromWaiting(List, Active)
		for i, Value in List do
			if Value == Active then
				table.remove(List, i)
				break
			end
		end
	end
	
	local function requestFrequency(p1) --[[ Line: 201 | Recovered 1 call inlined by the compiler ]]
		local LifecyclePolicy = p1.lifecyclePolicy
		
		return if LifecyclePolicy == nil then nil else LifecyclePolicy.frequency
	end
	
	local function resolveFrequency(p1)
		-- upvalues: SlotConfigBySlotId (upval), SlotGroupBySlotIdModule (upval), GetSlotGroupConfigFunction (upval), GetSlotConfigFunction (upval), requestFrequency (copy)
		local RequestFrequencyResult = requestFrequency(p1)
		
		if RequestFrequencyResult ~= nil then
			return RequestFrequencyResult
		end
		local SlotConfigBySlotIdEntry = SlotConfigBySlotId[p1.slotId]
		
		if SlotConfigBySlotIdEntry ~= nil then
			local Lifecycle = SlotConfigBySlotIdEntry.lifecycle
			local Frequency = if Lifecycle == nil then nil else Lifecycle.frequency
			
			if Frequency ~= nil then
				return Frequency
			end
		end
		local SlotGroupBySlotIdModuleEntry = SlotGroupBySlotIdModule[p1.slotId]
		
		if SlotGroupBySlotIdModuleEntry ~= nil then
			return GetSlotGroupConfigFunction(SlotGroupBySlotIdModuleEntry).frequency
		elseif SlotConfigBySlotIdEntry == nil then
			local Lifecycle = GetSlotConfigFunction(p1.slotId).lifecycle
			
			return if Lifecycle == nil then nil else Lifecycle.frequency
		else
			return nil
		end
	end
	
	local function resolveWindow(Frequency) --[[ Line: 239 | Recovered 1 call inlined by the compiler ]]
		local Window = if Frequency == nil then nil else Frequency.window
		
		return if Window == nil then "forever" else Window
	end
	
	local function isEligible(p1, p2, p3)
		-- upvalues: EvaluateModule (upval), ExposureTrackerModule (upval)
		return EvaluateModule(p2, p3, function()
			-- upvalues: ExposureTrackerModule (upval), p1 (copy), p3 (copy)
			return ExposureTrackerModule.getExposure(p1, p3)
		end, ExposureTrackerModule.now())
	end
	
	local function describeWindow(Window) --[[ Line: 253 | Recovered 3 calls inlined by the compiler ]]
		return if typeof(Window) == "table" then `rolling:{Window.seconds}s` else Window
	end
	
	local function takeHighestPriority(List)
		-- upvalues: InExperienceShopOpen (ref), Actives (copy), FFlagEnableNotificationsOrchestratorUnifiedLoggingModule (upval), NotificationsOrchestrator (upval), EvaluateModule (upval), ExposureTrackerModule (upval), OrchestratorDebugLoggerModule (upval), removeFromWaiting (copy), describeWindow (copy)
		local Active = nil
		
		for i = #List, 1, -1 do
			local Item = List[i]
			
			if InExperienceShopOpen and Item.suppressWhileInExperienceShopOpen then
				Actives[Item.handle] = nil
				table.remove(List, i)
				
				if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
					local Data = {
						eventType = "suppressed",
						reason = nil,
						actionId = nil,
						slot = Item.slotId,
						handle = Item.handle,
						lifecycleKey = Item.lifecycleKey,
						source = Item.source,
						itemId = Item.itemId,
						itemType = Item.itemType
					}
					pcall(function()
						-- upvalues: NotificationsOrchestrator (upval), Data (copy)
						require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data)
					end)
				end
			else
				local LifecycleKey = Item.lifecycleKey
				local Window = Item.window
				
				if EvaluateModule(Item.frequency, Window, function()
					-- upvalues: ExposureTrackerModule (upval), LifecycleKey (copy), Window (copy)
					return ExposureTrackerModule.getExposure(LifecycleKey, Window)
				end, ExposureTrackerModule.now()) then
					if Active == nil or (Active.priority < Item.priority or Item.priority == Active.priority and Item.submissionOrder < Active.submissionOrder) then
						Active = Item
					end
				else
					OrchestratorDebugLoggerModule.logLazy(function(): string
						-- upvalues: Item (copy), ExposureTrackerModule (upval), describeWindow (upval)
						local Frequency = Item.frequency
						local Window = Item.window
						
						return `drop ineligible: handle={Item.handle} slotId={Item.slotId} lifecycleKey={Item.lifecycleKey} count={ExposureTrackerModule.getCount(Item.lifecycleKey, Item.window)} maxImpressions={if Frequency == nil then nil else Frequency.maxImpressions} cooldownSeconds={if Frequency == nil then nil else Frequency.cooldownSeconds} window={describeWindow(Window)}`
					end)
					Actives[Item.handle] = nil
					table.remove(List, i)
					
					if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
						local Data1 = {
							eventType = "promoteDropped",
							reason = "frequency",
							actionId = nil,
							slot = Item.slotId,
							handle = Item.handle,
							lifecycleKey = Item.lifecycleKey,
							source = Item.source,
							itemId = Item.itemId,
							itemType = Item.itemType
						}
						pcall(function()
							-- upvalues: NotificationsOrchestrator (upval), Data1 (copy)
							require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data1)
						end)
					end
				end
			end
		end
		if Active == nil then
			return nil
		else
			removeFromWaiting(List, Active)
			
			return Active
		end
	end
	
	local function removeEntry(Active)
		-- upvalues: Actives (copy), Tbl (copy), OrchestratorDebugLoggerModule (upval), removeFromWaiting (copy), T (copy), CreateSessionScopedSignalFunction (upval), takeHighestPriority (copy), publish (copy), slotSignals (copy)
		Actives[Active.handle] = nil
		local Entry = Tbl[Active.queueKey]
		
		if Entry == nil then
			OrchestratorDebugLoggerModule.logLazy(function(): string
				-- upvalues: Active (copy)
				return `remove: handle={Active.handle} slotId={Active.slotId} lifecycleKey={Active.lifecycleKey} queue=missing`
			end)
			
			return
		end
		if Entry.active ~= Active then
			removeFromWaiting(Entry.waiting, Active)
			OrchestratorDebugLoggerModule.logLazy(function(): string
				-- upvalues: Active (copy)
				return `remove waiting: handle={Active.handle} slotId={Active.slotId} lifecycleKey={Active.lifecycleKey}`
			end)
			
			return
		end
		Entry.active = nil
		local SlotId = Active.slotId
		local SlotSignalsResult = slotSignals(SlotId)
		SlotSignalsResult.setActive(nil)
		local TakeHighestPriorityResult = takeHighestPriority(Entry.waiting)
		
		if TakeHighestPriorityResult == nil then
			OrchestratorDebugLoggerModule.logLazy(function(): string
				-- upvalues: Active (copy)
				return `remove active: handle={Active.handle} slotId={Active.slotId} lifecycleKey={Active.lifecycleKey} slot=empty`
			end)
		else
			OrchestratorDebugLoggerModule.logLazy(function(): string
				-- upvalues: Active (copy), TakeHighestPriorityResult (copy)
				return `remove active: handle={Active.handle} slotId={Active.slotId} lifecycleKey={Active.lifecycleKey} promote={TakeHighestPriorityResult.handle}`
			end)
			Entry.active = TakeHighestPriorityResult
			publish(TakeHighestPriorityResult)
		end
	end
	
	return {
		submit = function(Active): string?
			-- upvalues: LocalUserIdStore (upval), CurrentUserId (ref), Actives (copy), Tbl (copy), RunService (upval), OrchestratorDebugLoggerModule (upval), InExperienceShopOpen (ref), FFlagEnableNotificationsOrchestratorUnifiedLoggingModule (upval), NotificationsOrchestrator (upval), resolveFrequency (copy), EvaluateModule (upval), ExposureTrackerModule (upval), Count (ref), SubmissionOrder (ref), SlotGroupBySlotIdModule (upval), publish (copy), resetQueuesIfSessionChanged (copy), getQueue (copy), resolveWindow (copy), queueKeyForSlot (copy), describeWindow (copy)
			resetQueuesIfSessionChanged()
			if (Active.enableOnStudio == nil or not Active.enableOnStudio) and RunService:IsStudio() then
				OrchestratorDebugLoggerModule.logLazy(function(): string
					-- upvalues: Active (copy)
					return `submit discarded: slotId={Active.slotId} lifecycleKey={Active.lifecycleKey} reason=studio`
				end)
				
				return nil
			end
			if InExperienceShopOpen and Active.suppressWhileInExperienceShopOpen then
				OrchestratorDebugLoggerModule.logLazy(function(): string
					-- upvalues: Active (copy)
					return `submit discarded: slotId={Active.slotId} lifecycleKey={Active.lifecycleKey} reason=shopOpen`
				end)
				
				if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
					local Data = {
						eventType = "suppressed",
						slot = Active.slotId,
						lifecycleKey = Active.lifecycleKey,
						source = Active.source,
						itemId = Active.itemId,
						itemType = Active.itemType
					}
					pcall(function()
						-- upvalues: NotificationsOrchestrator (upval), Data (copy)
						require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data)
					end)
				end
				return nil
			else
				OrchestratorDebugLoggerModule.logLazy(function(): string
					-- upvalues: Active (copy)
					return `submit: slotId={Active.slotId} lifecycleKey={Active.lifecycleKey}`
				end)
				local ResolveFrequencyResult = resolveFrequency(Active)
				local ResolveWindowResult = resolveWindow(ResolveFrequencyResult)
				local LifecycleKey = Active.lifecycleKey
				
				if EvaluateModule(ResolveFrequencyResult, ResolveWindowResult, function()
					-- upvalues: ExposureTrackerModule (upval), LifecycleKey (copy), ResolveWindowResult (copy)
					return ExposureTrackerModule.getExposure(LifecycleKey, ResolveWindowResult)
				end, ExposureTrackerModule.now()) then
					Count += 1
					SubmissionOrder += 1
					local Text = tostring(Count)
					local SlotId = Active.slotId
					local Active1 = {
						handle = Text,
						slotId = Active.slotId,
						lifecycleKey = Active.lifecycleKey,
						window = ResolveWindowResult,
						frequency = ResolveFrequencyResult,
						priority = if Active.priority == nil then 0 else Active.priority,
						payload = Active.slotDisplayPayload,
						source = if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then Active.source else nil,
						itemId = if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then Active.itemId else nil,
						itemType = if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then Active.itemType else nil,
						submissionOrder = SubmissionOrder,
						queueKey = queueKeyForSlot(SlotId),
						suppressWhileInExperienceShopOpen = Active.suppressWhileInExperienceShopOpen
					}
					Actives[Text] = Active1
					local QueueKey = Active1.queueKey
					local Queue = getQueue(QueueKey)
					if Queue.active == nil then
						OrchestratorDebugLoggerModule.logLazy(function(): string
							-- upvalues: Text (copy), Active1 (copy)
							return `submit shown: handle={Text} slotId={Active1.slotId} lifecycleKey={Active1.lifecycleKey}`
						end)
						Queue.active = Active1
						publish(Active1)
						
						return Text
					end
					local Handle = Queue.active.handle
					OrchestratorDebugLoggerModule.logLazy(function(): string
						-- upvalues: Text (copy), Active1 (copy), Handle (copy)
						return `submit queued: handle={Text} slotId={Active1.slotId} lifecycleKey={Active1.lifecycleKey} behind={Handle}`
					end)
					table.insert(Queue.waiting, Active1)
					
					if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
						local Data2 = {
							eventType = "queued",
							reason = nil,
							actionId = nil,
							slot = Active1.slotId,
							handle = Active1.handle,
							lifecycleKey = Active1.lifecycleKey,
							source = Active1.source,
							itemId = Active1.itemId,
							itemType = Active1.itemType
						}
						pcall(function()
							-- upvalues: NotificationsOrchestrator (upval), Data2 (copy)
							require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data2)
						end)
					end
					return Text
				else
					OrchestratorDebugLoggerModule.logLazy(function(): string
						-- upvalues: ResolveFrequencyResult (copy), ExposureTrackerModule (upval), Active (copy), ResolveWindowResult (copy), describeWindow (upval)
						return `submit discarded: slotId={Active.slotId} lifecycleKey={Active.lifecycleKey} count={ExposureTrackerModule.getCount(Active.lifecycleKey, ResolveWindowResult)} maxImpressions={if ResolveFrequencyResult == nil then nil else ResolveFrequencyResult.maxImpressions} cooldownSeconds={if ResolveFrequencyResult == nil then nil else ResolveFrequencyResult.cooldownSeconds} window={describeWindow(ResolveWindowResult)}`
					end)
					
					if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
						local Data1 = {
							eventType = "submitDropped",
							reason = "frequency",
							slot = Active.slotId,
							lifecycleKey = Active.lifecycleKey,
							source = Active.source,
							itemId = Active.itemId,
							itemType = Active.itemType
						}
						pcall(function()
							-- upvalues: NotificationsOrchestrator (upval), Data1 (copy)
							require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data1)
						end)
					end
					return nil
				end
			end
		end,
		revoke = function(p1)
			-- upvalues: LocalUserIdStore (upval), CurrentUserId (ref), Actives (copy), Tbl (copy), OrchestratorDebugLoggerModule (upval), removeEntry (copy), FFlagEnableNotificationsOrchestratorUnifiedLoggingModule (upval), NotificationsOrchestrator (upval), resetQueuesIfSessionChanged (copy)
			resetQueuesIfSessionChanged()
			OrchestratorDebugLoggerModule.logLazy(function(): string
				-- upvalues: p1 (copy)
				return `revoke: handle={p1}`
			end)
			local Active = Actives[p1]
			
			if Active == nil then
				OrchestratorDebugLoggerModule.logLazy(function(): string
					-- upvalues: p1 (copy)
					return `revoke ignored: handle={p1}`
				end)
				
				return
			end
			removeEntry(Active)
			
			if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
				local Data = {
					eventType = "revoked",
					reason = nil,
					actionId = nil,
					slot = Active.slotId,
					handle = Active.handle,
					lifecycleKey = Active.lifecycleKey,
					source = Active.source,
					itemId = Active.itemId,
					itemType = Active.itemType
				}
				pcall(function()
					-- upvalues: NotificationsOrchestrator (upval), Data (copy)
					require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data)
				end)
			end
		end,
		report = function(Slot, LifecycleKey, p1)
			-- upvalues: LocalUserIdStore (upval), CurrentUserId (ref), Actives (copy), Tbl (copy), OrchestratorDebugLoggerModule (upval), FFlagEnableNotificationsOrchestratorUnifiedLoggingModule (upval), NotificationsOrchestrator (upval), ExposureTrackerModule (upval), EvaluateModule (upval), removeEntry (copy), resetQueuesIfSessionChanged (copy), describeWindow (copy)
			resetQueuesIfSessionChanged()
			OrchestratorDebugLoggerModule.logLazy(function(): string
				-- upvalues: Slot (copy), LifecycleKey (copy), p1 (copy)
				return `report: slot={Slot} key={LifecycleKey} event={p1.type}`
			end)
			
			if p1.type ~= "suppressed" then
				local Active = Actives[LifecycleKey]
				
				if Active == nil or Active.slotId ~= Slot then
					OrchestratorDebugLoggerModule.logLazy(function(): string
						-- upvalues: Slot (copy), LifecycleKey (copy), p1 (copy)
						return `report ignored: slot={Slot} key={LifecycleKey} event={p1.type}`
					end)
					
					return
				end
				local Flag = false
				
				if p1.type == "viewed" then
					ExposureTrackerModule.record(Active.lifecycleKey, Active.window)
					local Frequency = Active.frequency
					local MaxImpressions = if Frequency == nil then nil else Frequency.maxImpressions
					local NewMaxImpressions = if MaxImpressions == nil then nil else MaxImpressions + 1
					
					if NewMaxImpressions ~= nil then
						local LifecycleKey1 = Active.lifecycleKey
						local Window = Active.window
						
						if not EvaluateModule({ maxImpressions = NewMaxImpressions }, Window, function()
							-- upvalues: ExposureTrackerModule (upval), LifecycleKey1 (copy), Window (copy)
							return ExposureTrackerModule.getExposure(LifecycleKey1, Window)
						end, ExposureTrackerModule.now()) then
							OrchestratorDebugLoggerModule.logLazy(function(): string
								-- upvalues: ExposureTrackerModule (upval), Active (copy), MaxImpressions (copy), describeWindow (upval)
								local Window = Active.window
								
								return `maxImpressions reached: handle={Active.handle} slotId={Active.slotId} lifecycleKey={Active.lifecycleKey} count={ExposureTrackerModule.getCount(Active.lifecycleKey, Active.window)} maxImpressions={MaxImpressions} window={describeWindow(Window)}`
							end)
							removeEntry(Active)
							Flag = true
						end
					end
				elseif p1.type == "dismissed" then
					removeEntry(Active)
				end
				if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
					local Reason = nil
					local ActionId = nil
					
					if p1.type == "dismissed" then
						Reason = p1.reason
					elseif p1.type == "activated" then
						ActionId = p1.actionId
					end
					local Data1 = {
						slot = Active.slotId,
						eventType = p1.type,
						reason = Reason,
						actionId = ActionId,
						handle = Active.handle,
						lifecycleKey = Active.lifecycleKey,
						source = Active.source,
						itemId = Active.itemId,
						itemType = Active.itemType
					}
					pcall(function()
						-- upvalues: NotificationsOrchestrator (upval), Data1 (copy)
						require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data1)
					end)
					
					if Flag then
						local Data2 = {
							eventType = "capReached",
							reason = nil,
							actionId = nil,
							slot = Active.slotId,
							handle = Active.handle,
							lifecycleKey = Active.lifecycleKey,
							source = Active.source,
							itemId = Active.itemId,
							itemType = Active.itemType
						}
						pcall(function()
							-- upvalues: NotificationsOrchestrator (upval), Data2 (copy)
							require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data2)
						end)
					end
				end
			elseif FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
				local Data = {
					eventType = "suppressed",
					slot = Slot,
					lifecycleKey = LifecycleKey
				}
				pcall(function()
					-- upvalues: NotificationsOrchestrator (upval), Data (copy)
					require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data)
				end)
			end
		end,
		getActiveForSlot = function(p1)
			-- upvalues: T (copy), CreateSessionScopedSignalFunction (upval), slotSignals (copy)
			local SlotSignalsResult = slotSignals(p1)
			return SlotSignalsResult.getActive
		end,
		setInExperienceShopOpen = function(Value)
			-- upvalues: LocalUserIdStore (upval), CurrentUserId (ref), Actives (copy), Tbl (copy), InExperienceShopOpen (ref), removeEntry (copy), FFlagEnableNotificationsOrchestratorUnifiedLoggingModule (upval), NotificationsOrchestrator (upval), resetQueuesIfSessionChanged (copy)
			resetQueuesIfSessionChanged()
			if InExperienceShopOpen == Value then return end
			InExperienceShopOpen = Value
			
			if not Value then return end
			local List = {}
			
			for _, Active in Actives do
				if Active.suppressWhileInExperienceShopOpen then
					table.insert(List, Active)
				end
			end
			for _, Active in List do
				if Actives[Active.handle] ~= nil then
					removeEntry(Active)
					
					if FFlagEnableNotificationsOrchestratorUnifiedLoggingModule then
						local Data = {
							eventType = "suppressed",
							reason = nil,
							actionId = nil,
							slot = Active.slotId,
							handle = Active.handle,
							lifecycleKey = Active.lifecycleKey,
							source = Active.source,
							itemId = Active.itemId,
							itemType = Active.itemType
						}
						pcall(function()
							-- upvalues: NotificationsOrchestrator (upval), Data (copy)
							require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(Data)
						end)
					end
				end
			end
		end
	}
end