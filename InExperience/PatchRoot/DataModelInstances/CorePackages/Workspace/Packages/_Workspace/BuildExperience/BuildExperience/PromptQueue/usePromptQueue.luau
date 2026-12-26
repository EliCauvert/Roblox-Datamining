-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 28.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local PromptQueueLogModule = require(script.Parent.PromptQueueLog)
local _ = require(script.Parent.PromptQueueSenderTypes)
local _ = require(script.Parent.PromptQueueTypes)
local _ = require(script.Parent.PromptQueueUiTypes)
local CreateServerQueuePersistenceModule = require(script.Parent.createServerQueuePersistence)
local CreateServerQueueSendNowModule = require(script.Parent.createServerQueueSendNow)
local ResolvePromptQueueUserIdModule = require(script.Parent.resolvePromptQueueUserId)
local ServerQueueItemsModule = require(script.Parent.serverQueueItems)
local ServerQueueStoreRegistryModule = require(script.Parent.serverQueueStoreRegistry)
local UsePromptQueueComposerBridgeModule = require(script.Parent.usePromptQueueComposerBridge)
local CreateServerQueueTelemetryModule = require(BuildExperience.Telemetry.createServerQueueTelemetry)
local FFlagBuildExperiencePromptQueueEditModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueueEdit)
local FFlagBuildExperiencePromptQueueSteerModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueueSteer)
local ServerQueueMode = CreatorAgentChatModule.ServerQueue.serverQueueMode
local Config = {
	edit = "Couldn't edit. Try again.",
	send_now = "Couldn't send now. Try again.",
	resume = "Couldn't resume. Try again."
}
local Signal = SignalsModule.createSignal(nil)
local Signal1 = SignalsModule.createSignal(nil)

local function defaultDelay(Delay, p1)
	local DelayedThread = task.delay(Delay, p1)
	
	return function()
		-- upvalues: DelayedThread (copy)
		pcall(task.cancel, DelayedThread)
	end
end

local function useExpiringFlag(A, Callback)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), UseRefResult1 (copy)
		UseRefResult2.current = true
		
		return function()
			-- upvalues: UseRefResult2 (upval), UseRefResult1 (upval)
			UseRefResult2.current = false
			
			if UseRefResult1.current ~= nil then
				UseRefResult1.current()
				UseRefResult1.current = nil
			end
		end
	end, {})
	
	return UseStateResult, (ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseStateResult2 (copy), Callback (copy), A (copy)
		UseRefResult.current += 1
		local Current = UseRefResult.current
		
		if UseRefResult1.current ~= nil then
			UseRefResult1.current()
			UseRefResult1.current = nil
		end
		if not UseRefResult2.current then return end
		UseStateResult2(p1)
		
		if p1 then
			UseRefResult1.current = Callback(A, function()
				-- upvalues: UseRefResult (upval), Current (copy), UseRefResult2 (upval), UseRefResult1 (upval), UseStateResult2 (upval)
				if UseRefResult.current == Current and UseRefResult2.current then
					UseRefResult1.current = nil
					UseStateResult2(false)
				end
			end)
		end
	end, { A, Callback }))
end

local function trimMessage(Text: string): string --[[ Line: 167 | Recovered 3 calls inlined by the compiler ]]
	return (string.gsub(Text, "^%s*(.-)%s*$", "%1"))
end

local function defaultCreateStore(p1, p2)
	-- upvalues: CreateServerQueuePersistenceModule (copy), CreatorAgentChatModule (copy)
	return function(UserId, SessionId)
		-- upvalues: CreateServerQueuePersistenceModule (upval), p2 (copy), CreatorAgentChatModule (upval), p1 (copy)
		local Persistence = CreateServerQueuePersistenceModule({ userId = UserId, sessionId = SessionId, log = p2 })
		
		return {
			store = CreatorAgentChatModule.ServerQueue.createServerQueueStore({
				transport = CreatorAgentChatModule.ServerQueue.createQueueTransport(p1, { application = "build-on-mobile", sessionId = SessionId }),
				persistence = Persistence,
				log = p2
			}),
			persistence = Persistence
		}
	end
end

local function toRestoredItem(Item, ClientCopy)
	-- upvalues: ServerQueueItemsModule (copy)
	local QueueItem = ServerQueueItemsModule.toQueueItem({
		id = Item.id,
		text = Item.text,
		resources = Item.resources,
		images = Item.images
	})
	
	if ClientCopy ~= nil then
		QueueItem.images = if #ClientCopy.images > 0 then ClientCopy.images else nil
		QueueItem.resourceAttachments = if #ClientCopy.resourceAttachments > 0 then ClientCopy.resourceAttachments else nil
	end
	return QueueItem
end

return function(p1, p2)
	-- upvalues: SignalsReactModule (copy), ServerQueueMode (copy), ReactModule (copy), ResolvePromptQueueUserIdModule (copy), PromptQueueLogModule (copy), ServerQueueStoreRegistryModule (copy), CreatorAgentChatModule (copy), CreateServerQueueTelemetryModule (copy), CreateServerQueuePersistenceModule (copy), Signal (copy), defaultDelay (copy), Signal1 (copy), UsePromptQueueComposerBridgeModule (copy), CreateServerQueueSendNowModule (copy), toRestoredItem (copy), ServerQueueItemsModule (copy), useExpiringFlag (copy), Config (copy), FFlagBuildExperiencePromptQueueEditModule (copy), FFlagBuildExperiencePromptQueueSteerModule (copy), trimMessage (copy)
	SignalsReactModule.useSignalState(ServerQueueMode.getUnavailableReason)
	local IsActive = if p2.enabled == nil then ServerQueueMode.isActive(p1.serverQueueCapability, false) else p2.enabled
	local PromptQueueSender = p1.promptQueueSender
	local CasSessionId = if IsActive and PromptQueueSender ~= nil then PromptQueueSender.casSessionId else nil
	
	if CasSessionId == "" then
		CasSessionId = nil
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p2 (copy), ResolvePromptQueueUserIdModule (upval)
		return p2.userId or ResolvePromptQueueUserIdModule()
	end, { p2.userId })
	local Log = p2.log or PromptQueueLogModule.print
	local Registry = p2.registry or ServerQueueStoreRegistryModule.default
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: IsActive (copy), p2 (copy), CreatorAgentChatModule (upval)
		return if IsActive then if p2.getRpcStore == nil then CreatorAgentChatModule.getCreatorAgentChatStore() else p2.getRpcStore() else nil
	end, { IsActive, p2.getRpcStore })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: p2 (copy), CreateServerQueueTelemetryModule (upval), CasSessionId (ref)
		return p2.telemetry or CreateServerQueueTelemetryModule({
			universeId = p2.universeId,
			conversationId = function()
				-- upvalues: CasSessionId (upval)
				return CasSessionId
			end
		})
	end, { p2.telemetry, p2.universeId, CasSessionId })
	local UseRefResult = ReactModule.useRef(UseMemoResult2)
	UseRefResult.current = UseMemoResult2
	local UseRefResult1 = ReactModule.useRef(IsActive)
	UseRefResult1.current = IsActive
	
	local function track(Lowered, p3) --[[ Line: 252 | Recovered 15 calls inlined by the compiler ]]
		-- upvalues: UseRefResult (copy)
		UseRefResult.current.track(Lowered, p3)
	end
	
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: CasSessionId (ref), UseMemoResult1 (copy), UseStateResult2 (copy), p2 (copy), Log (copy), CreateServerQueuePersistenceModule (upval), CreatorAgentChatModule (upval), Registry (copy), UseMemoResult (copy), UseRefResult (copy), UseRefResult1 (copy), track (copy)
		if CasSessionId == nil or UseMemoResult1 == nil then
			UseStateResult2(nil)
			
			return
		end
		local CasSessionId1 = CasSessionId
		local CreateStore = p2.createStore or function(UserId, SessionId)
			-- upvalues: CreateServerQueuePersistenceModule (upval), Log (copy), CreatorAgentChatModule (upval), UseMemoResult1 (copy)
			local Persistence = CreateServerQueuePersistenceModule({ userId = UserId, sessionId = SessionId, log = Log })
			
			return {
				store = CreatorAgentChatModule.ServerQueue.createServerQueueStore({
					transport = CreatorAgentChatModule.ServerQueue.createQueueTransport(UseMemoResult1, { application = "build-on-mobile", sessionId = SessionId }),
					persistence = Persistence,
					log = Log
				}),
				persistence = Persistence
			}
		end
		local AcquireResult = Registry.acquire(UseMemoResult, CasSessionId1, function()
			-- upvalues: CreateStore (copy), UseMemoResult (upval), CasSessionId1 (copy)
			local Store = CreateStore(UseMemoResult, CasSessionId1)
			
			return Store.store, Store
		end)
		UseStateResult2(AcquireResult)
		
		return function()
			-- upvalues: AcquireResult (copy), UseRefResult (upval), Registry (upval), UseStateResult2 (upval), UseRefResult1 (upval), track (upval)
			local IsHoldersMatch = AcquireResult.holders == 1
			
			if IsHoldersMatch then
				local State = AcquireResult.store.getState(false)
				
				if State.outboxCount > 0 or #State.items > 0 then
					track("abandoned", {
						count = tostring(#State.items),
						unsent = tostring(State.outboxCount)
					})
				end
			end
			Registry.release(AcquireResult)
			UseStateResult2(nil)
			
			if IsHoldersMatch and not UseRefResult1.current then
				local OutboxCount: number = AcquireResult.store.getState(false).outboxCount
				
				if OutboxCount > 0 then
					track("abandoned", { reason = "queue_off", unsent = tostring(OutboxCount) })
				end
				AcquireResult.extra.persistence.save({})
			end
		end
	end, {
		Registry, UseMemoResult, CasSessionId, UseMemoResult1, p2.createStore, Log,
		UseStateResult2
	})
	local Store = if UseStateResult == nil then nil else UseStateResult.store
	ReactModule.useRef(Store).current = Store
	local UseSignalStateResult = SignalsReactModule.useSignalState(if Store == nil then Signal else Store.getState)
	local UseRefResult2 = ReactModule.useRef(PromptQueueSender)
	UseRefResult2.current = PromptQueueSender
	local UseRefResult3 = ReactModule.useRef(p1.isAssistantResponding)
	UseRefResult3.current = p1.isAssistantResponding
	local Current: boolean = UseSignalStateResult ~= nil and (#UseSignalStateResult.items > 0 or (UseSignalStateResult.inflight ~= nil or UseSignalStateResult.outboxCount > 0))
	local UseRefResult4 = ReactModule.useRef(Current)
	UseRefResult4.current = Current
	local AppLifecycle = p2.appLifecycle or game:GetService("AppLifecycleObserverService")
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(true)
	ReactModule.useEffect(function()
		-- upvalues: Store (copy), AppLifecycle (copy), UseStateResult2_1 (copy)
		if Store == nil then return end
		local OnHideConnection = AppLifecycle.OnHide:Connect(function()
			-- upvalues: UseStateResult2_1 (upval)
			UseStateResult2_1(false)
		end)
		local OnUnhideConnection = AppLifecycle.OnUnhide:Connect(function()
			-- upvalues: UseStateResult2_1 (upval), Store (upval)
			UseStateResult2_1(true)
			Store.retryNow("unhide")
		end)
		Store.retryNow("mount")
		
		return function()
			-- upvalues: OnHideConnection (copy), OnUnhideConnection (copy)
			OnHideConnection:Disconnect()
			OnUnhideConnection:Disconnect()
		end
	end, { Store, AppLifecycle })
	local IsIsVisible: boolean = UseStateResult1 and p2.isVisible ~= false
	local IsAssistantResponding = p1.isAssistantResponding
	ReactModule.useEffect(function()
		-- upvalues: Store (copy), IsIsVisible (copy), IsAssistantResponding (copy)
		if Store ~= nil then
			Store.setPollContext({
				visible = IsIsVisible,
				turnRunning = IsAssistantResponding
			})
		end
	end, { Store, IsIsVisible, IsAssistantResponding })
	local UseRefResult5 = ReactModule.useRef(IsAssistantResponding)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult5 (copy), IsAssistantResponding (copy), Store (copy), UseRefResult4 (copy), p2 (copy), defaultDelay (upval)
		local Callback = nil
		
		if UseRefResult5.current and not IsAssistantResponding and Store ~= nil then
			Store.refresh("turn_end")
			
			if UseRefResult4.current then
				Callback = (p2.delay or defaultDelay)(2, function()
					-- upvalues: Store (upval)
					Store.refresh("turn_end_follow_up")
				end)
			end
		end
		UseRefResult5.current = IsAssistantResponding
		
		return function()
			-- upvalues: Callback (ref)
			if Callback ~= nil then
				Callback()
			end
		end
	end, { Store, IsAssistantResponding, p2.delay })
	local UseRefResult6 = ReactModule.useRef(IsAssistantResponding)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult6 (copy), IsAssistantResponding (copy), Store (copy), UseRefResult4 (copy), p2 (copy), defaultDelay (upval)
		local Callback = nil
		
		if not UseRefResult6.current and IsAssistantResponding and Store ~= nil and UseRefResult4.current then
			Store.refresh("turn_start")
			Callback = (p2.delay or defaultDelay)(1.5, function()
				-- upvalues: Store (upval)
				Store.refresh("turn_start_follow_up")
			end)
		end
		UseRefResult6.current = IsAssistantResponding
		
		return function()
			-- upvalues: Callback (ref)
			if Callback ~= nil then
				Callback()
			end
		end
	end, { Store, IsAssistantResponding, p2.delay })
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(if UseMemoResult1 == nil or UseMemoResult1.getRtnConnectionState == nil then Signal1 else UseMemoResult1.getRtnConnectionState)
	local UseRefResult7 = ReactModule.useRef(UseSignalStateResult1)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult7 (copy), UseSignalStateResult1 (copy), Store (copy), UseRefResult2 (copy)
		local Current = UseRefResult7.current
		UseRefResult7.current = UseSignalStateResult1
		
		if Store ~= nil and UseSignalStateResult1 == "Connected" and Current ~= nil and Current ~= "Connected" then
			Store.retryNow("rtn_reconnect")
			local Current1 = UseRefResult2.current
			
			if Current1 ~= nil and Current1.refreshHistory ~= nil then
				Current1.refreshHistory()
			end
		end
	end, { Store, UseSignalStateResult1 })
	local UsePromptQueueComposerBridgeModuleResult = UsePromptQueueComposerBridgeModule(p1)
	local PutBackInComposerFunction = UsePromptQueueComposerBridgeModuleResult.putBackInComposer
	local UseRefResult8 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: Store (copy), CasSessionId (ref), CreateServerQueueSendNowModule (upval), UseRefResult2 (copy), CreatorAgentChatModule (upval), UseRefResult (copy), p2 (copy), Log (copy), UseRefResult8 (copy), track (copy)
		if Store == nil or CasSessionId == nil then return end
		local ServerQueueSendNowModule = CreateServerQueueSendNowModule({
			store = Store,
			getSender = function()
				-- upvalues: UseRefResult2 (upval)
				return UseRefResult2.current
			end,
			onQueueOff = function(p3)
				-- upvalues: CreatorAgentChatModule (upval), UseRefResult (upval), track (upval)
				CreatorAgentChatModule.ServerQueue.serverQueueMode.markUnavailable(`claim_{p3}`)
				track("unavailable", { reason = `claim_{p3}` })
			end,
			delay = p2.delay,
			emit = function(Text: string, p3)
				-- upvalues: UseRefResult (upval), track (upval)
				track(string.lower((string.gsub(Text, "^QUEUE_", ""))), p3)
			end,
			log = Log
		})
		UseRefResult8.current = ServerQueueSendNowModule
		
		return function()
			-- upvalues: ServerQueueSendNowModule (copy), UseRefResult8 (upval)
			ServerQueueSendNowModule.destroy()
			
			if UseRefResult8.current == ServerQueueSendNowModule then
				UseRefResult8.current = nil
			end
		end
	end, { Store, CasSessionId, p2.delay, Log })
	local Current1: number = if UseSignalStateResult == nil then 0 else #UseSignalStateResult.items + (if UseSignalStateResult.inflight == nil then 0 else 1)
	local UseRefResult9 = ReactModule.useRef(Current1)
	local UseRefResult10 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult9 (copy), Current1 (copy), UseRefResult10 (copy), UseRefResult2 (copy), UseRefResult3 (copy), Log (copy)
		local Current = UseRefResult9.current
		UseRefResult9.current = Current1
		
		if Current <= Current1 then return end
		if UseRefResult10.current then
			UseRefResult10.current = false
			
			return
		end
		local Current2 = UseRefResult2.current
		
		if Current2 ~= nil and Current2.refreshHistory ~= nil and not UseRefResult3.current then
			Log("[ServerQueue] the server took a prompt: reading the history")
			Current2.refreshHistory()
		end
	end, { Current1, Log })
	ReactModule.useEffect(function()
		-- upvalues: Store (copy), toRestoredItem (upval), PutBackInComposerFunction (copy), Log (copy), UseRefResult (copy), CreatorAgentChatModule (upval), track (copy)
		if Store == nil then return end
		return Store.subscribeEvents(function(p3)
			-- upvalues: toRestoredItem (upval), PutBackInComposerFunction (upval), Log (upval), UseRefResult (upval), CreatorAgentChatModule (upval), track (upval)
			if p3.kind == "rejected" and p3.item ~= nil then
				task.defer(PutBackInComposerFunction, { (toRestoredItem(p3.item, p3.clientCopy)) })
				Log(`[ServerQueue] restored_rejected outcome={p3.outcome or "unknown"}`)
				track("enqueued", { rejected = p3.outcome or "unknown" })
				
				return
			end
			if p3.kind == "disabled" then
				CreatorAgentChatModule.ServerQueue.serverQueueMode.markUnavailable(p3.reason or "disabled")
				track("unavailable", { reason = p3.reason or "disabled" })
				
				return
			end
			if p3.kind == "outbox_dropped" then
				Log(`[ServerQueue] outbox_dropped outcome={p3.outcome or "unknown"}`)
				track("outbox_dropped", { outcome = p3.outcome or "unknown" })
			end
		end)
	end, { Store, PutBackInComposerFunction, Log })
	local UseRefResult11 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(p3): boolean
		-- upvalues: Store (copy), UsePromptQueueComposerBridgeModuleResult (copy), ServerQueueItemsModule (upval), Log (copy), UseRefResult11 (copy), UseRefResult (copy), track (copy)
		if Store == nil then
			return false
		end
		local Prompt = UsePromptQueueComposerBridgeModuleResult.readPrompt(p3)
		
		if Prompt == nil then
			return false
		end
		local State = Store.getState(false)
		local IsOutboxCountMatch: boolean = State.paused and (#State.items == 0 and State.inflight == nil and State.outboxCount == 0)
		local EnqueueResult, EnqueueResult2 = Store.enqueue(ServerQueueItemsModule.toNewItem(Prompt.text, Prompt.images, Prompt.resourceAttachments))
		
		if not EnqueueResult then
			Log(`[ServerQueue] queue_rejected reason={EnqueueResult2 or "unknown"}`)
			
			return false
		end
		UsePromptQueueComposerBridgeModuleResult.clearComposer()
		
		if IsOutboxCountMatch then
			Store.resume()
		end
		local Current = UseRefResult11.current
		UseRefResult11.current = nil
		
		if Current ~= nil and EnqueueResult2 ~= nil then
			Store.move(EnqueueResult2, Current.index)
			
			if Current.resumeAfter then
				Store.resumeInOrder()
			end
		end
		track("enqueued", { pending = tostring(#Store.getState(false).items) })
		
		return true
	end, {
		Store,
		UsePromptQueueComposerBridgeModuleResult.readPrompt,
		UsePromptQueueComposerBridgeModuleResult.clearComposer,
		Log
	})
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(0)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), Store (copy), UseStateResult2_2 (copy)
		local SetQueueRefusalHandlerFunction: (any) -> () = p1.setQueueRefusalHandler
		
		if SetQueueRefusalHandlerFunction == nil or Store == nil then return end
		SetQueueRefusalHandlerFunction(function()
			-- upvalues: Store (upval), UseStateResult2_2 (upval)
			Store.refresh("queue_nonempty")
			UseStateResult2_2(function(A: number): number
				return A + 1
			end)
		end)
		
		return function()
			-- upvalues: SetQueueRefusalHandlerFunction (copy)
			SetQueueRefusalHandlerFunction(nil)
		end
	end, { Store, p1.setQueueRefusalHandler })
	local UseRefResult12 = ReactModule.useRef(0)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult3 (copy), UseRefResult12 (copy), UseResult (copy), p1 (copy), trimMessage (upval)
		if UseStateResult3 ~= UseRefResult12.current then
			UseRefResult12.current = UseStateResult3
			UseResult(trimMessage(p1.composerText:getValue()))
		end
	end, { UseStateResult3, UseResult, p1.composerText })
	local CanSendWhileResponding = p1.canSendWhileResponding
	local UseRefResult13 = ReactModule.useRef(false)
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult13 (copy)
		return UseRefResult13.current
	end, {})
	local UseResult2 = ReactModule.useCallback(function(p3)
		-- upvalues: UseRefResult13 (copy), CanSendWhileResponding (copy), p1 (copy), IsAssistantResponding (copy), Current (copy), UseResult (copy), trimMessage (upval)
		UseRefResult13.current = false
		
		if CanSendWhileResponding then
			return p1.sendMessage(p3)
		elseif IsAssistantResponding or Current then
			local UseResultResult = UseResult(trimMessage(p1.composerText:getValue()))
			UseRefResult13.current = UseResultResult
			
			return UseResultResult
		else
			return p1.sendMessage(p3)
		end
	end, {
		p1.composerText, p1.sendMessage, CanSendWhileResponding, IsAssistantResponding,
		Current, UseResult
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), p1 (copy), trimMessage (upval)
		return UseResult(trimMessage(p1.composerText:getValue()))
	end, { UseResult, p1.composerText })
	local UseResult4 = ReactModule.useCallback(function(p3)
		-- upvalues: Store (copy), UseRefResult10 (copy), UseRefResult (copy), track (copy)
		if Store ~= nil then
			UseRefResult10.current = true
			Store.remove(p3)
			track("removed", {})
		end
	end, { Store })
	local UseResult5 = ReactModule.useCallback(function(p3, p4)
		-- upvalues: Store (copy), UseRefResult (copy), track (copy)
		if Store ~= nil then
			Store.move(p3, p4)
			track("reordered", {})
		end
	end, { Store })
	local UseRefResult14 = ReactModule.useRef(nil)
	local UseRefResult15 = ReactModule.useRef(false)
	local UseExpiringFlagResult, UseExpiringFlagResult2 = useExpiringFlag(4, p2.delay or defaultDelay)
	local UseRefResult16 = ReactModule.useRef(nil)
	local UseResult6 = ReactModule.useCallback(function(p3)
		-- upvalues: UseRefResult16 (copy), Config (upval), UseExpiringFlagResult2 (copy)
		UseRefResult16.current = Config[p3]
		UseExpiringFlagResult2(true)
	end, { UseExpiringFlagResult2 })
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(nil)
	local UseRefResult17 = ReactModule.useRef(0)
	local UseRefResult18 = ReactModule.useRef(nil)
	local UseRefResult19 = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult19 (copy), UseRefResult18 (copy)
		UseRefResult19.current = true
		
		return function()
			-- upvalues: UseRefResult19 (upval), UseRefResult18 (upval)
			UseRefResult19.current = false
			
			if UseRefResult18.current ~= nil then
				UseRefResult18.current()
				UseRefResult18.current = nil
			end
		end
	end, {})
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult17 (copy), UseRefResult18 (copy), UseRefResult19 (copy), UseStateResult2_3 (copy)
		UseRefResult17.current += 1
		
		if UseRefResult18.current ~= nil then
			UseRefResult18.current()
			UseRefResult18.current = nil
		end
		if UseRefResult19.current then
			UseStateResult2_3(nil)
		end
	end, {})
	local UseResult8 = ReactModule.useCallback(function(Kind, ItemId)
		-- upvalues: UseRefResult17 (copy), UseRefResult18 (copy), UseStateResult2_3 (copy), p2 (copy), defaultDelay (upval), UseRefResult8 (copy), UseRefResult14 (copy), UseResult6 (copy), UseResult7 (copy)
		UseRefResult17.current += 1
		local Current = UseRefResult17.current
		
		if UseRefResult18.current ~= nil then
			UseRefResult18.current()
		end
		UseStateResult2_3({ kind = Kind, itemId = ItemId })
		
		local function arm()
			-- upvalues: UseRefResult18 (upval), p2 (upval), defaultDelay (upval), UseRefResult17 (upval), Current (copy), UseRefResult8 (upval), Kind (copy), arm (copy), UseRefResult14 (upval), UseResult6 (upval), UseResult7 (upval)
			UseRefResult18.current = (p2.delay or defaultDelay)(15, function()
				-- upvalues: UseRefResult17 (upval), Current (upval), UseRefResult8 (upval), Kind (upval), arm (upval), UseRefResult14 (upval), UseResult6 (upval), UseResult7 (upval)
				if UseRefResult17.current ~= Current then return end
				local Current1 = UseRefResult8.current
				
				if Kind == "send_now" and Current1 ~= nil and Current1.isInFlight() then
					arm()
					
					return
				end
				if Kind == "send_now" then
					UseRefResult14.current = nil
				end
				UseResult6(Kind)
				UseResult7()
			end)
		end
		
		UseRefResult18.current = (p2.delay or defaultDelay)(15, function()
			-- upvalues: UseRefResult17 (upval), Current (copy), UseRefResult8 (upval), Kind (copy), arm (copy), UseRefResult14 (upval), UseResult6 (upval), UseResult7 (upval)
			if UseRefResult17.current ~= Current then return end
			local Current1 = UseRefResult8.current
			
			if Kind == "send_now" and Current1 ~= nil and Current1.isInFlight() then
				arm()
				
				return
			end
			if Kind == "send_now" then
				UseRefResult14.current = nil
			end
			UseResult6(Kind)
			UseResult7()
		end)
	end, { UseResult7, UseResult6, p2.delay })
	local UseExpiringFlagResult1, UseExpiringFlagResult2_1 = useExpiringFlag(20, p2.delay or defaultDelay)
	local UseRefResult20 = ReactModule.useRef(nil)
	local UseRefResult21 = ReactModule.useRef(false)
	local UseExpiringFlagResult3, UseExpiringFlagResult2_2 = useExpiringFlag(8, p2.delay or defaultDelay)
	local UseRefResult22 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseExpiringFlagResult2_1 (copy), UseExpiringFlagResult2_2 (copy), UseExpiringFlagResult2 (copy), UseRefResult20 (copy), UseRefResult11 (copy), UseRefResult14 (copy), UseResult7 (copy)
		return function()
			-- upvalues: UseExpiringFlagResult2_1 (upval), UseExpiringFlagResult2_2 (upval), UseExpiringFlagResult2 (upval), UseRefResult20 (upval), UseRefResult11 (upval), UseRefResult14 (upval), UseResult7 (upval)
			UseExpiringFlagResult2_1(false)
			UseExpiringFlagResult2_2(false)
			UseExpiringFlagResult2(false)
			UseRefResult20.current = nil
			UseRefResult11.current = nil
			UseRefResult14.current = nil
			UseResult7()
		end
	end, {
		Store,
		UseExpiringFlagResult2_1,
		UseExpiringFlagResult2_2,
		UseExpiringFlagResult2,
		UseResult7
	})
	local FFlagBuildExperiencePromptQueueEditModule1 = if p2.editEnabled == nil then FFlagBuildExperiencePromptQueueEditModule else p2.editEnabled
	local IsComposerFilled = UsePromptQueueComposerBridgeModuleResult.isComposerFilled
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult11 (copy), IsComposerFilled (copy)
		local Current = UseRefResult11.current
		
		if Current == nil then return end
		if IsComposerFilled then
			Current.sawComposerFilled = true
			
			return
		end
		if Current.sawComposerFilled then
			UseRefResult11.current = nil
		end
	end, { IsComposerFilled })
	local UseResult9 = ReactModule.useCallback(function(Id)
		-- upvalues: Store (copy), IsComposerFilled (copy), Log (copy), UseResult8 (copy), UseResult7 (copy), UseResult6 (copy), PutBackInComposerFunction (copy), toRestoredItem (upval), UseRefResult11 (copy), UseRefResult (copy), UsePromptQueueComposerBridgeModuleResult (copy), track (copy)
		if Store == nil then return end
		if IsComposerFilled then
			Log(`[ServerQueue] edit_refused id={Id} reason=composer_filled`)
			
			return
		end
		UseResult8("edit", Id)
		local State = Store.getState(false)
		local Index = 1
		
		for i, Item in State.items do
			if Item.id == Id then
				Index = i
			end
		end
		local NoPaused = not State.paused
		
		local function take()
			-- upvalues: Store (upval), Id (copy), UseResult7 (upval), Log (upval), UseResult6 (upval), NoPaused (copy), PutBackInComposerFunction (upval), toRestoredItem (upval), State (copy), UseRefResult11 (upval), Index (ref), UseRefResult (upval), UsePromptQueueComposerBridgeModuleResult (upval), track (upval)
			Store.takeForEdit(Id, function(p3, p4)
				-- upvalues: UseResult7 (upval), Log (upval), Id (upval), UseResult6 (upval), NoPaused (upval), Store (upval), PutBackInComposerFunction (upval), toRestoredItem (upval), State (upval), UseRefResult11 (upval), Index (upval), UseRefResult (upval), UsePromptQueueComposerBridgeModuleResult (upval), track (upval)
				UseResult7()
				
				if p3 == nil then
					Log(`[ServerQueue] edit_refused id={Id} outcome={p4}`)
					UseResult6("edit")
					
					if NoPaused then
						Store.resume()
					end
				else
					PutBackInComposerFunction({ (toRestoredItem(p3, (Store.getClientCopy(Id)))) })
					
					if #State.items <= 1 then
						if NoPaused then
							Store.resume()
						end
					else
						UseRefResult11.current = {
							sawComposerFilled = false,
							index = Index,
							resumeAfter = NoPaused
						}
					end
					track("edited", {})
					UsePromptQueueComposerBridgeModuleResult.focusComposer()
				end
			end)
		end
		
		if NoPaused then
			Store.pause("stopped", function(_)
				-- upvalues: Store (upval), Id (copy), UseResult7 (upval), Log (upval), UseResult6 (upval), NoPaused (copy), PutBackInComposerFunction (upval), toRestoredItem (upval), State (copy), UseRefResult11 (upval), Index (ref), UseRefResult (upval), UsePromptQueueComposerBridgeModuleResult (upval)
				Store.takeForEdit(Id, function(p3, p4)
					-- upvalues: UseResult7 (upval), Log (upval), Id (upval), UseResult6 (upval), NoPaused (upval), Store (upval), PutBackInComposerFunction (upval), toRestoredItem (upval), State (upval), UseRefResult11 (upval), Index (upval), UseRefResult (upval), UsePromptQueueComposerBridgeModuleResult (upval)
					UseResult7()
					
					if p3 == nil then
						Log(`[ServerQueue] edit_refused id={Id} outcome={p4}`)
						UseResult6("edit")
						
						if NoPaused then
							Store.resume()
						end
					else
						PutBackInComposerFunction({ (toRestoredItem(p3, (Store.getClientCopy(Id)))) })
						
						if #State.items <= 1 then
							if NoPaused then
								Store.resume()
							end
						else
							UseRefResult11.current = {
								sawComposerFilled = false,
								index = Index,
								resumeAfter = NoPaused
							}
						end
						track("edited", {})
						UsePromptQueueComposerBridgeModuleResult.focusComposer()
					end
				end)
			end)
		else
			Store.takeForEdit(Id, function(p3, p4)
				-- upvalues: UseResult7 (upval), Log (upval), Id (copy), UseResult6 (upval), NoPaused (copy), Store (upval), PutBackInComposerFunction (upval), toRestoredItem (upval), State (copy), UseRefResult11 (upval), Index (ref), UseRefResult (upval), UsePromptQueueComposerBridgeModuleResult (upval)
				UseResult7()
				
				if p3 == nil then
					Log(`[ServerQueue] edit_refused id={Id} outcome={p4}`)
					UseResult6("edit")
					
					if NoPaused then
						Store.resume()
					end
				else
					PutBackInComposerFunction({ (toRestoredItem(p3, (Store.getClientCopy(Id)))) })
					
					if #State.items <= 1 then
						if NoPaused then
							Store.resume()
						end
					else
						UseRefResult11.current = {
							sawComposerFilled = false,
							index = Index,
							resumeAfter = NoPaused
						}
					end
					track("edited", {})
					UsePromptQueueComposerBridgeModuleResult.focusComposer()
				end
			end)
		end
	end, {
		Store, IsComposerFilled, PutBackInComposerFunction,
		UsePromptQueueComposerBridgeModuleResult.focusComposer, Log, UseResult8,
		UseResult7, UseResult6
	})
	local Paused = UseSignalStateResult ~= nil and UseSignalStateResult.paused
	local IsCanStop: boolean = PromptQueueSender ~= nil and (PromptQueueSender.stop ~= nil and PromptQueueSender.canStop == true)
	local IsCanStop1: boolean = (if p2.steerEnabled == nil then FFlagBuildExperiencePromptQueueSteerModule else p2.steerEnabled) and (Store ~= nil and (PromptQueueSender ~= nil and (not CanSendWhileResponding and (IsAssistantResponding and IsCanStop or Paused and not IsAssistantResponding))))
	local _ = nil
	
	local function v109(Current, A: number)
		-- upvalues: UseRefResult14 (copy), UseRefResult8 (copy), UseRefResult15 (copy), p2 (copy), defaultDelay (upval), v109 (ref)
		if UseRefResult14.current ~= Current then return end
		local Current1 = UseRefResult8.current
		
		if Current1 ~= nil and Current1.send(Current, UseRefResult15.current) then
			UseRefResult14.current = nil
			
			return
		end
		if A >= 20 then
			UseRefResult14.current = nil
		else
			(p2.delay or defaultDelay)(0.5, function()
				-- upvalues: v109 (upval), Current (copy), A (copy)
				v109(Current, A + 1)
			end)
		end
	end
	
	local UseResult10 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult2 (copy), IsCanStop1 (copy), Store (copy), UseRefResult3 (copy), Log (copy), UseResult8 (copy), UseRefResult15 (copy), UseRefResult14 (copy), UseRefResult20 (copy), UseRefResult21 (copy), UseRefResult22 (copy), UseExpiringFlagResult2_1 (copy), UseRefResult (copy), v109 (ref), track (copy)
		local Current1 = UseRefResult2.current
		
		if not IsCanStop1 or Store == nil or Current1 == nil then return end
		local Current2 = UseRefResult3.current
		
		if Current2 and Current1.stop == nil then return end
		local IsNotIsPending = false
		
		for _, Item in Store.getState(false).items do
			if Item.id == Current then
				IsNotIsPending = Item.isPending ~= true
				break
			end
		end
		if not IsNotIsPending then
			Log(`[ServerQueue] send_now_refused id={Current} reason=not_confirmed`)
			
			return
		end
		UseResult8("send_now", Current)
		Store.move(Current, 1)
		UseRefResult15.current = not Store.getState(false).paused
		UseRefResult14.current = Current
		
		if Current2 and UseRefResult15.current then
			UseRefResult20.current = Current
			UseRefResult21.current = false
			UseRefResult22.current = false
			UseExpiringFlagResult2_1(true)
		end
		track("send_now", {})
		
		if Current2 then
			Current1.stop()
		else
			v109(Current, 1)
		end
	end, {
		IsCanStop1,
		Store,
		UseResult8,
		UseExpiringFlagResult2_1,
		Log
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult14 (copy), IsAssistantResponding (copy), v109 (ref)
		local Current = UseRefResult14.current
		
		if Current ~= nil and not IsAssistantResponding then
			v109(Current, 1)
		end
	end, { IsAssistantResponding, Store })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult4 (copy), UseSignalStateResult (copy), UseRefResult8 (copy), UseRefResult14 (copy), UseResult6 (copy), UseResult7 (copy), UseRefResult3 (copy), UseExpiringFlagResult2_2 (copy)
		if UseStateResult4 == nil then return end
		if UseStateResult4.kind == "send_now" then
			local HasUseSignalStateResult: boolean = UseStateResult4.itemId ~= nil and UseSignalStateResult ~= nil
			
			if HasUseSignalStateResult and UseSignalStateResult ~= nil then
				for _, Item in UseSignalStateResult.items do
					if Item.id == UseStateResult4.itemId then
						HasUseSignalStateResult = false
						break
					end
				end
			end
			local Current = UseRefResult8.current
			local NoCurrent: boolean = UseRefResult14.current == nil and (Current == nil or not Current.isInFlight())
			
			if HasUseSignalStateResult or NoCurrent then
				if not HasUseSignalStateResult then
					UseResult6("send_now")
				end
				UseResult7()
			end
		elseif UseStateResult4.kind == "resume" and UseSignalStateResult ~= nil and not UseSignalStateResult.paused then
			UseResult7()
			
			if #UseSignalStateResult.items > 0 and UseSignalStateResult.inflight == nil and not UseRefResult3.current then
				UseExpiringFlagResult2_2(true)
			end
		end
	end, {
		UseStateResult4,
		UseSignalStateResult,
		UseResult7,
		UseExpiringFlagResult2_2,
		UseResult6
	})
	ReactModule.useEffect(function()
		-- upvalues: UseExpiringFlagResult3 (copy), UseSignalStateResult (copy), IsAssistantResponding (copy), UseExpiringFlagResult2_2 (copy)
		if not UseExpiringFlagResult3 then return end
		if UseSignalStateResult == nil or UseSignalStateResult.inflight ~= nil or IsAssistantResponding or #UseSignalStateResult.items == 0 or UseSignalStateResult.paused then
			UseExpiringFlagResult2_2(false)
		end
	end, {
		UseExpiringFlagResult3,
		UseSignalStateResult,
		IsAssistantResponding,
		UseExpiringFlagResult2_2
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult20 (copy), UseExpiringFlagResult1 (copy), UseSignalStateResult (copy), UseExpiringFlagResult2_1 (copy), UseRefResult21 (copy), IsAssistantResponding (copy), UseRefResult22 (copy), UseRefResult8 (copy), UseRefResult14 (copy)
		local Current = UseRefResult20.current
		
		if not UseExpiringFlagResult1 or Current == nil or UseSignalStateResult == nil then return end
		if UseSignalStateResult.paused then
			if UseSignalStateResult.pauseReason ~= "stopped" then
				UseExpiringFlagResult2_1(false)
				
				return
			end
			UseRefResult21.current = true
		elseif UseRefResult21.current then
			UseExpiringFlagResult2_1(false)
			
			return
		end
		local Flag = false
		
		for _, Item in UseSignalStateResult.items do
			if Item.id == Current then
				Flag = true
				break
			end
		end
		if Flag then
			local Current1 = UseRefResult8.current
			
			if UseRefResult14.current == nil and (Current1 == nil or not Current1.isInFlight()) then
				UseExpiringFlagResult2_1(false)
			end
		elseif IsAssistantResponding then
			UseRefResult22.current = true
		else
			if UseRefResult22.current then
				UseExpiringFlagResult2_1(false)
			end
		end
	end, {
		UseExpiringFlagResult1,
		UseSignalStateResult,
		IsAssistantResponding,
		UseExpiringFlagResult2_1
	})
	local UseResult11 = ReactModule.useCallback(function()
		-- upvalues: Store (copy), UseResult8 (copy), UseRefResult (copy), track (copy)
		if Store ~= nil then
			UseResult8("resume", nil)
			Store.resume()
			track("resumed", {})
		end
	end, { Store, UseResult8 })
	local PauseReason = if UseSignalStateResult == nil or not UseSignalStateResult.paused then nil else UseSignalStateResult.pauseReason or "unknown"
	local UseRefResult23 = ReactModule.useRef(PauseReason)
	ReactModule.useEffect(function()
		-- upvalues: PauseReason (copy), UseRefResult23 (copy), UseRefResult (copy), track (copy)
		if PauseReason ~= nil and UseRefResult23.current ~= PauseReason then
			track("paused", { reason = PauseReason })
		end
		UseRefResult23.current = PauseReason
	end, { PauseReason })
	ReactModule.useEffect(function()
		-- upvalues: Store (copy), UseRefResult (copy), track (copy)
		if Store ~= nil then
			track("mode", { mode = "server" })
		end
	end, { Store })
	
	if PromptQueueSender == nil or Store == nil or UseSignalStateResult == nil then
		return nil
	end
	local Inverted: boolean = PauseReason ~= nil and not (UseExpiringFlagResult1 and PauseReason == "stopped")
	local Items = {}
	
	for Number, Item in UseSignalStateResult.items do
		table.insert(Items, {
			id = Item.id,
			number = Number,
			text = Item.text,
			attachmentCount = ServerQueueItemsModule.countAttachments(Item),
			isPending = if Item.isPending then true else nil
		})
	end
	return {
		items = Items,
		onRemove = UseResult4,
		queuesWhileResponding = not CanSendWhileResponding,
		onQueue = if IsAssistantResponding or Current then if CanSendWhileResponding then nil else UseResult3 else nil,
		onEdit = if FFlagBuildExperiencePromptQueueEditModule1 then UseResult9 else nil,
		isEditDisabled = FFlagBuildExperiencePromptQueueEditModule1 and IsComposerFilled,
		onSteer = if IsCanStop1 then UseResult10 else nil,
		onMove = UseResult5,
		onSend = UseResult2,
		wasLastSendQueued = UseResult1,
		paused = if Inverted then { reason = UseSignalStateResult.pauseReason } else nil,
		onResume = if Inverted then UseResult11 else nil,
		busy = UseStateResult4,
		notice = if UseExpiringFlagResult then UseRefResult16.current else nil,
		isDispatching = UseSignalStateResult.inflight ~= nil or UseExpiringFlagResult3 or nil
	}
end