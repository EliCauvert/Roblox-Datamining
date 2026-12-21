local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CheckRouteParametersModule = require(script.Parent.checkRouteParameters)
local CreateEntryScopeModule = require(script.Parent.createEntryScope)
local IsOpaqueModule = require(script.Parent.isOpaque)
local ReportShellErrorModule = require(script.Parent.reportShellError)
local ResolveNavigationModule = require(script.Parent.resolveNavigation)
local ShownSubtabsOfModule = require(script.Parent.shownSubtabsOf)
local ShellHealthTelemetryModule = require(script.Parent.Generated.ShellHealthTelemetry)
local TransientRoutesModule = require(script.Parent.transientRoutes)
local AppShellErrorsModule = require(script.Parent.Generated.AppShellErrors)
local AppShell = require(Parent.Host.createLogger)("AppShell")
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})
local Frozen2 = table.freeze({ kind = "lateral" })
local Frozen3 = table.freeze({ kind = "sequential", direction = "forward" })
local Frozen4 = table.freeze({ kind = "sequential", direction = "backward" })
local Frozen5 = table.freeze({ kind = "contextual" })

local function _(Context)
	local PageStackEntry = Context.pageStack[#Context.pageStack]
	local SubtabState = Context.subtabStates[PageStackEntry.key]
	
	return if SubtabState then SubtabState.selected else PageStackEntry
end

local function routedStackOf(Context)
	-- upvalues: Frozen1 (copy)
	local SubtabStates = Context.subtabStates
	
	if SubtabStates == Frozen1 then
		return Context.pageStack
	end
	local Copy = table.clone(Context.pageStack)
	
	for i, value in Copy do
		local SubtabState = SubtabStates[value.key]
		
		if SubtabState then
			Copy[i] = SubtabState.selected
		end
	end
	return table.freeze(Copy)
end

return function(p1, p2, p3)
	-- upvalues: SignalsModule (copy), ReportShellErrorModule (copy), CreateEntryScopeModule (copy), TypedTutilsModule (copy), TransientRoutesModule (copy), Frozen (copy), IsOpaqueModule (copy), Frozen1 (copy), ShownSubtabsOfModule (copy), ShellHealthTelemetryModule (copy), Frozen4 (copy), Frozen5 (copy), Frozen2 (copy), CheckRouteParametersModule (copy), ResolveNavigationModule (copy), Frozen3 (copy), routedStackOf (copy), AppShell (copy), AppShellErrorsModule (copy)
	local StructureFunction = p2.structure
	local LookupFunction = p2.lookup
	local Index = p2.index
	local AppGate = if p3 then p3.appGate else nil
	local Clock = if p3 then p3.clock else nil
	local BeforeApply = if p3 then p3.beforeApply else nil
	local BeforeNavigation = if p3 then p3.beforeNavigation else nil
	local IsShouldOpenPagesInWindows: boolean = p3 ~= nil and p3.shouldOpenPagesInWindows == true
	local IsSubtabVisible = if p3 and p3.isSubtabVisible then p3.isSubtabVisible else function(): boolean
		return true
	end
	local Flag = false
	local Count = 0
	local List = {}
	local List1 = {}
	local List2 = {}
	local t = {}
	local t1 = {}
	
	local function v40() end
	
	local Tbl = {}
	local Keys = {}
	local t2 = {}
	local t3 = {}
	local t4 = {}
	local t5 = {}
	local t6 = {}
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local v1 = nil
	local List3 = {}
	local t7 = {}
	local t8 = {}
	local t9 = {}
	local t10 = {}
	local Tbl1 = {}
	local v2 = nil
	local List4 = {}
	
	local function _(p4, Reason)
		-- upvalues: List4 (copy)
		local OnDismissed = p4.onDismissed
		
		if OnDismissed ~= nil then
			p4.onDismissed = nil
			table.insert(List4, { onDismissed = OnDismissed, reason = Reason })
			
			return
		end
	end
	
	local function flushDismissed()
		-- upvalues: v2 (ref), List4 (copy), ReportShellErrorModule (upval)
		local v3 = v2
		v2 = nil
		while #List4 > 0 do
			local Removed = table.remove(List4, 1)
			local Success, Result = pcall(Removed.onDismissed, Removed.reason)
			
			if not Success then
				ReportShellErrorModule(Result, { source = "AppShell", handler = "onDismissed" })
			end
		end
		v2 = v3
	end
	
	local _ = function(p4, Key, p5)
		-- upvalues: t2 (copy)
		if t2[Key] == nil then
			return function() end
		else
			p4[Key] = p5
			
			return function()
				-- upvalues: p4 (copy), Key (copy), p5 (copy)
				if p4[Key] == p5 then
					p4[Key] = nil
				end
			end
		end
	end
	
	local _ = function()
		-- upvalues: Clock (copy)
		return if Clock then Clock.now() else 0
	end
	
	local _ = function(p4)
		-- upvalues: LookupFunction (copy)
		return LookupFunction(false).viewContainers[p4]
	end
	
	local _ = function(p4): boolean
		-- upvalues: LookupFunction (copy)
		local ViewContainer = LookupFunction(false).viewContainers[p4]
		
		return ViewContainer ~= nil and LookupFunction(false).bar[ViewContainer] ~= nil
	end
	
	local function startingSubtabOf(p4, Tbl)
		-- upvalues: StructureFunction (copy), LookupFunction (copy), p1 (copy), ReportShellErrorModule (upval)
		local Subtab = if Tbl then Tbl.subtab else nil
		
		if Subtab == nil or StructureFunction(false).containers[p4.name] == nil then
			return nil, Tbl
		end
		local Copy = table.clone(Tbl)
		Copy.subtab = nil
		local GetResult = if type(Subtab) == "string" and LookupFunction(false).viewContainers[Subtab] == p4.name then p1.get(Subtab) else nil
		
		if GetResult == nil then
			ReportShellErrorModule(`{p4.name}: subtab {tostring(Subtab)} is not one of its views (unknown, or hidden by the app policy); it shows its initial subtab`, { source = "AppShell", route = p4.name })
		end
		if next(Copy) == nil then
			return GetResult, nil
		else
			return GetResult, Copy
		end
	end
	
	local function isGlobal(Initial): boolean
		-- upvalues: LookupFunction (copy)
		return LookupFunction(false).bar[Initial] ~= nil
	end
	
	local _ = function(p4): boolean
		-- upvalues: StructureFunction (copy)
		local Route = StructureFunction(false).routes[p4]
		
		return Route ~= nil and Route.contextual == true
	end
	
	local _ = function(p4): boolean
		return p4 == "navigate" or p4 == "tab-press"
	end
	
	local function queuePreload(GetResult, PageStackEntry, Cause, p4)
		-- upvalues: Flag (ref), List (ref), Clock (copy), List1 (ref)
		if Cause ~= "navigate" and Cause ~= "tab-press" then return end
		local Preload = GetResult.preload
		
		if Preload and not Flag then
			table.insert(List, {
				entry = PageStackEntry,
				preload = Preload,
				at = if Clock then Clock.now() else 0
			})
			
			return
		end
		if not p4 then
			table.insert(List1, {
				key = PageStackEntry.key,
				at = if Clock then Clock.now() else 0
			})
		end
	end
	
	local function runQueuedFor(Key)
		-- upvalues: List (ref), ReportShellErrorModule (upval), List2 (ref), t2 (copy)
		local t = {}
		local t11 = {}
		
		for _, value in List do
			table.insert(if value.entry.key == Key then t else t11, value)
		end
		List = t11
		
		for _, value1 in t do
			local Success, Result = pcall(value1.preload, value1.entry, value1.at)
			
			if not Success then
				ReportShellErrorModule(Result, {
					source = "AppShell",
					hook = "preload",
					route = value1.entry.name
				})
			end
		end
		local t12 = {}
		local t13 = {}
		
		for _, value2 in List2 do
			table.insert(if value2.key == Key then t12 else t13, value2)
		end
		List2 = t13
		
		for _, value3 in t12 do
			local NoEntry = t12[Key] == nil
			local Result1 = nil
			
			if not NoEntry then
				local Success1
				Success1, Result1 = pcall(value3.open)
				NoEntry = Success1
			end
			if not NoEntry then
				ReportShellErrorModule(Result1, { source = "AppShell", hook = "whenOpened", entry = Key })
			end
		end
	end
	
	local function runPreloads()
		-- upvalues: List (ref), ReportShellErrorModule (upval), List2 (ref), t12 (copy), List1 (ref), t (copy)
		local List3 = List
		List = {}
		
		for _, value in List3 do
			local Success, Result = pcall(value.preload, value.entry, value.at)
			
			if not Success then
				ReportShellErrorModule(Result, {
					source = "AppShell",
					hook = "preload",
					route = value.entry.name
				})
			end
		end
		local List4 = List2
		List2 = {}
		
		for _, value1 in List4 do
			local NoEntry = t12[value1.key] == nil
			local Result1 = nil
			
			if not NoEntry then
				local Success1
				Success1, Result1 = pcall(value1.open)
				NoEntry = Success1
			end
			if not NoEntry then
				ReportShellErrorModule(Result1, {
					source = "AppShell",
					hook = "whenOpened",
					entry = value1.key
				})
			end
		end
		local List5 = List1
		List1 = {}
		
		for _, value2 in List5 do
			local Entry = t[value2.key]
			
			if Entry then
				local Success2, Result2 = pcall(Entry, value2.at)
				
				if not Success2 then
					ReportShellErrorModule(Result2, {
						source = "AppShell",
						hook = "onReentered",
						entry = value2.key
					})
				end
			end
		end
	end
	
	local function headerControl(p4)
		-- upvalues: t6 (copy), Signal2 (copy), Signal (copy)
		local function record(Value)
			-- upvalues: t6 (upval), p4 (copy), Signal2 (upval), Signal (upval)
			local Entry = t6[p4.key]
			
			if Entry ~= nil then
				table.insert(Entry, Value)
				Signal2(Signal(false) + 1)
				p4.scope.onDispose(function()
					-- upvalues: Entry (copy), Value (copy)
					local FoundIndex: number? = table.find(Entry, Value)
					
					if FoundIndex then
						table.remove(Entry, FoundIndex)
					end
				end)
				
				return
			end
		end
		
		return {
			addAction = function(Action, p5)
				-- upvalues: record (copy)
				record({
					kind = "add",
					action = Action,
					before = if p5 then p5.before else nil,
					after = if p5 then p5.after else nil
				})
			end,
			removeAction = function(Id)
				-- upvalues: record (copy)
				record({ kind = "remove", id = Id })
			end
		}
	end
	
	local function buildViewModel(Frozen, Route, Callback, p4)
		-- upvalues: t12 (copy), SignalsModule (upval), t5 (copy), t8 (copy), t9 (copy), t10 (copy), t (copy), List2 (ref), headerControl (copy), LookupFunction (copy), t4 (copy), ReportShellErrorModule (upval)
		local ViewModel = Route.viewModel
		
		if ViewModel == nil or t12[Frozen.key] == nil then return end
		local Key = Frozen.key
		local Signal, Signal2 = SignalsModule.createSignal(Frozen.routeParameters)
		t5[Key] = Signal2
		local CallbackResult = Callback(Frozen, Route)
		local Success, Result = pcall(ViewModel, Frozen, {
			routeParameters = Signal,
			setBackHandler = function(p5)
				-- upvalues: t8 (upval), Key (copy), t12 (upval)
				if t12[Key] == nil then
					return function() end
				else
					t8[Key] = p5
					
					return function()
						-- upvalues: t8 (copy), Key (copy), p5 (copy)
						if t8[Key] == p5 then
							t8[Key] = nil
						end
					end
				end
			end,
			setDismissHandler = function(p5)
				-- upvalues: t9 (upval), Key (copy), t12 (upval)
				if t12[Key] == nil then
					return function() end
				else
					t9[Key] = p5
					
					return function()
						-- upvalues: t9 (copy), Key (copy), p5 (copy)
						if t9[Key] == p5 then
							t9[Key] = nil
						end
					end
				end
			end,
			holdReveal = function(p5)
				-- upvalues: t10 (upval), Key (copy), t12 (upval)
				if t12[Key] == nil then
					return function() end
				else
					t10[Key] = p5
					
					return function()
						-- upvalues: t10 (copy), Key (copy), p5 (copy)
						if t10[Key] == p5 then
							t10[Key] = nil
						end
					end
				end
			end,
			onReentered = function(p5)
				-- upvalues: t (upval), Key (copy), t12 (upval)
				if t12[Key] == nil then
					return function() end
				else
					t[Key] = p5
					
					return function()
						-- upvalues: t (copy), Key (copy), p5 (copy)
						if t[Key] == p5 then
							t[Key] = nil
						end
					end
				end
			end,
			whenOpened = function(Callback: () -> ())
				-- upvalues: p4 (copy), List2 (upval), Key (copy)
				if p4 then
					table.insert(List2, { key = Key, open = Callback })
					
					return
				else
					Callback()
				end
			end,
			presentation = CallbackResult.presentation,
			tethered = CallbackResult.tethered,
			focusFrames = CallbackResult.focusFrames,
			companion = CallbackResult.companion,
			header = headerControl(Frozen),
			attached = CallbackResult.attached,
			isEntryActive = CallbackResult.isEntryActive,
			isView = LookupFunction(false).viewContainers[Frozen.name] ~= nil,
			defaultFocusRef = CallbackResult.defaultFocusRef,
			navPlacement = CallbackResult.navPlacement,
			chromeLayout = CallbackResult.chromeLayout,
			paneBounds = CallbackResult.paneBounds,
			width = CallbackResult.width,
			margin = CallbackResult.margin,
			height = CallbackResult.height,
			waitsForData = CallbackResult.waitsForData,
			subtabs = CallbackResult.subtabs
		})
		
		if Success then
			t4[Key] = Result
			
			return
		else
			ReportShellErrorModule(Result, {
				source = "AppShell",
				hook = "viewModel",
				route = Frozen.name
			})
		end
	end
	
	local function createEntry(Route, Parameters, OpenCause, Enabled, Callback, IsWindow)
		-- upvalues: Count (ref), CreateEntryScopeModule (upval), t12 (copy), t13 (copy), Clock (copy), t6 (copy), v1 (ref), buildViewModel (copy), List3 (ref), Flag (ref), List (ref)
		Count += 1
		local Text: string = `{Route.name}-{Count}`
		local EntryScopeModule, EntryScopeModule2 = CreateEntryScopeModule()
		t12[Text] = EntryScopeModule2
		
		if IsWindow then
			t13[Text] = true
		end
		if Callback ~= nil then
			EntryScopeModule.onDispose(Callback(Text))
		end
		local Frozen = table.freeze({
			key = Text,
			name = Route.name,
			kind = Route.kind,
			element = if Route.kind == "transient" then Route.element else nil,
			routeParameters = table.freeze(table.clone(Parameters or {})),
			scope = EntryScopeModule,
			openedAt = if Clock then Clock.now() else 0,
			openCause = OpenCause
		})
		t6[Text] = {}
		local v4 = v1
		
		if v4 then
			buildViewModel(Frozen, Route, v4, true)
		elseif Route.viewModel ~= nil then
			table.insert(List3, { entry = Frozen, route = Route })
		end
		if Enabled ~= false then
			if OpenCause ~= "navigate" and OpenCause ~= "tab-press" then
				return Frozen
			end
			local Preload = Route.preload
			
			if Preload and not Flag then
				table.insert(List, {
					entry = Frozen,
					preload = Preload,
					at = if Clock then Clock.now() else 0
				})
				
				return Frozen
			end
		end
		return Frozen
	end
	
	local function createRootEntry(GetResult, p4, OpenCause)
		-- upvalues: LookupFunction (copy), createEntry (copy)
		local BarEntry = if p4 == nil then LookupFunction(false).bar[GetResult.name] else nil
		
		return (createEntry(GetResult, if BarEntry then BarEntry.parameters else p4, OpenCause))
	end
	
	local _ = function(Tbl, List)
		local Copy = table.clone(Tbl)
		
		for i, value in List do
			Copy[i] = value
		end
		return Copy
	end
	
	local Tbl2 = {}
	
	local function withRouteParameters(PageStackEntry, Tbl)
		-- upvalues: StructureFunction (copy), TypedTutilsModule (upval), Tbl2 (copy), t5 (copy)
		if Tbl == nil then
			return PageStackEntry
		end
		local Tbl1 = Tbl
		
		if Tbl.subtabs ~= nil and StructureFunction(false).containers[PageStackEntry.name] ~= nil then
			local Copy1 = table.clone(Tbl)
			Copy1.subtabs = nil
			
			if next(Copy1) == nil then
				return PageStackEntry
			end
			Tbl1 = Copy1
		end
		local FreezeFunction = table.freeze
		local Copy = table.clone(PageStackEntry.routeParameters)
		
		for i, value in Tbl1 do
			Copy[i] = value
		end
		local FreezeResult = FreezeFunction(Copy)
		
		if TypedTutilsModule.shallowEqual(PageStackEntry.routeParameters, FreezeResult) then
			table.insert(Tbl2, PageStackEntry.name)
		end
		local Frozen = table.freeze({
			key = PageStackEntry.key,
			name = PageStackEntry.name,
			kind = PageStackEntry.kind,
			element = PageStackEntry.element,
			routeParameters = FreezeResult,
			scope = PageStackEntry.scope,
			openedAt = PageStackEntry.openedAt,
			openCause = PageStackEntry.openCause
		})
		local Entry: (any) -> () = t5[PageStackEntry.key]
		
		if Entry then
			Entry(Frozen.routeParameters)
		end
		return Frozen
	end
	
	local function disposeEntry(p4)
		-- upvalues: Tbl1 (copy), v2 (ref), List4 (copy), t12 (copy), t13 (copy), t7 (copy), t8 (copy), t9 (copy), t10 (copy), t (copy), t4 (copy), t5 (copy), t6 (copy), Signal2 (copy), Signal (copy)
		local Entry = Tbl1[p4.key]
		
		if Entry then
			Tbl1[p4.key] = nil
			local V57 = v2 or "navigation"
			local OnDismissed = Entry.onDismissed
			
			if OnDismissed ~= nil then
				Entry.onDismissed = nil
				table.insert(List4, { onDismissed = OnDismissed, reason = V57 })
			end
		end
		local Entry1: () -> () = t12[p4.key]
		
		if Entry1 then
			t12[p4.key] = nil
			t13[p4.key] = nil
			t7[p4.key] = nil
			t8[p4.key] = nil
			t9[p4.key] = nil
			t10[p4.key] = nil
			t[p4.key] = nil
			Entry1()
			t4[p4.key] = nil
			t5[p4.key] = nil
			local Entry2 = t6[p4.key]
			t6[p4.key] = nil
			
			if Entry2 and #Entry2 > 0 then
				Signal2(Signal(false) + 1)
			end
		end
	end
	
	local function dropWaiting(Key)
		-- upvalues: t11 (copy), disposeEntry (copy), List4 (copy)
		t11[Key] = nil
		local Entry = t11[Key] or {}
		for _, value in Entry do
			if value.entry then
				disposeEntry(value.entry)
			end
			if value.ticket then
				local Ticket = value.ticket
				local OnDismissed = Ticket.onDismissed
				
				if OnDismissed ~= nil then
					Ticket.onDismissed = nil
					table.insert(List4, { reason = "navigation", onDismissed = OnDismissed })
				end
			end
		end
	end
	
	local function dropDismissibleWaiting(Key, IsShouldOpenPagesInWindows)
		-- upvalues: t11 (copy), TransientRoutesModule (upval), disposeEntry (copy), List4 (copy)
		local Entry = t11[Key]
		
		if Entry == nil then return end
		local List = {}
		
		for _, value in Entry do
			local Element = value.route.element
			
			if Element ~= "spotlight" and (not IsShouldOpenPagesInWindows or Element ~= "sheet" and Element ~= "dialog") or not TransientRoutesModule.isDismissible(value.route, value.routeParameters) then
				table.insert(List, value)
				continue
			end
			if value.entry then
				disposeEntry(value.entry)
			end
			if value.ticket then
				local Ticket = value.ticket
				local OnDismissed = Ticket.onDismissed
				
				if OnDismissed ~= nil then
					Ticket.onDismissed = nil
					table.insert(List4, { reason = "navigation", onDismissed = OnDismissed })
				end
			end
		end
		t11[Key] = if #List > 0 then List else nil
	end
	
	local _ = function(Tbl)
		-- upvalues: Frozen (upval)
		return if #Tbl == 0 then Frozen else table.freeze(Tbl)
	end
	
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Initial, Initial2 = SignalsModule.createSignal("initial")
	local v4 = nil
	local Callback = nil
	
	local function rootUncovered(Frozen): boolean
		-- upvalues: p1 (copy), IsOpaqueModule (upval)
		for i = 2, #Frozen do
			local GetResult = p1.get(Frozen[i].name)
			
			if GetResult == nil or IsOpaqueModule(GetResult) then
				return false
			end
		end
		return true
	end
	
	local function stamp(List, ActiveKey)
		-- upvalues: Signal1 (copy), TypedTutilsModule (upval), Frozen (upval), Frozen1 (upval), rootUncovered (copy)
		local t = {}
		local SignalResult = Signal1(false)
		
		if SignalResult then
			for _, context in SignalResult.contexts do
				t[context.key] = context
			end
		end
		local Contexts = {}
		local Active = nil
		local Flag1 = nil
		
		for _, Context in List do
			local Entry = t[Context.key]
			local Frozen2 = nil
			
			if Entry and TypedTutilsModule.shallowEqual(Entry.pageStack, Context.pageStack) then
				Frozen2 = Entry.pageStack
			else
				local Copy = table.clone(Context.pageStack)
				Frozen2 = if #Copy == 0 then Frozen else table.freeze(Copy)
			end
			local Frozen3 = nil
			if Entry and TypedTutilsModule.shallowEqual(Entry.transients, Context.transients) then
				Frozen3 = Entry.transients
			else
				local Copy = table.clone(Context.transients)
				Frozen3 = if #Copy == 0 then Frozen else table.freeze(Copy)
			end
			local SubtabStates = Context.subtabStates
			local IsFrozenMatch: boolean = Entry ~= nil and (SubtabStates == Entry.subtabStates and Frozen2 == Entry.pageStack)
			
			if SubtabStates ~= Frozen1 and not IsFrozenMatch then
				local t14 = {}
				local Tbl = {}
				local Flag = false
				
				for i, value in Frozen2 do
					t14[value.key] = true
				end
				for i, subtabState in SubtabStates do
					if t14[i] then
						Tbl[i] = subtabState
					else
						Flag = true
					end
				end
				Flag1 = true
				
				for _ in Tbl do
					Flag1 = false
					break
				end
				if Flag1 then
					SubtabStates = Frozen1
				elseif Flag then
					SubtabStates = table.freeze(Tbl)
				elseif not table.isfrozen(SubtabStates) then
					SubtabStates = table.freeze(SubtabStates)
				end
			end
			local IsKeyMatch = Context.key == ActiveKey
			local Frozen4 = table.freeze({
				key = Context.key,
				entryType = Context.entryType,
				lifecycle = if IsKeyMatch then "active" else "suspended",
				pageStack = Frozen2,
				transients = Frozen3,
				companion = Context.companion,
				subtabStates = SubtabStates,
				visible = IsKeyMatch and rootUncovered(Frozen2),
				isWindow = Context.isWindow
			})
			table.insert(Contexts, Frozen4)
			
			if IsKeyMatch then
				Active = Frozen4
			end
		end
		return if Active then {
			contexts = Contexts,
			activeKey = ActiveKey,
			active = Active
		} else nil
	end
	
	local _ = function(p4)
		return p4.active
	end
	
	local function draftOf(Context)
		return {
			key = Context.key,
			entryType = Context.entryType,
			pageStack = table.clone(Context.pageStack),
			transients = table.clone(Context.transients),
			companion = Context.companion,
			subtabStates = Context.subtabStates,
			isWindow = Context.isWindow
		}
	end
	
	local function callHook(Entry, Hook, Cause, Lifecycle)
		-- upvalues: p1 (copy), ReportShellErrorModule (upval)
		local GetResult = p1.get(Entry.name)
		local Option = if GetResult then GetResult.options[Hook] else nil
		
		if Option then
			local Success, Result = pcall(Option, { entry = Entry, cause = Cause, lifecycle = Lifecycle })
			
			if not Success then
				ReportShellErrorModule(Result, { source = "AppShell", hook = Hook, route = Entry.name })
			end
		end
	end
	
	local function setSubtabState(p4, Key, Selected, Tbl)
		local SubtabStates = p4.subtabStates
		
		if table.isfrozen(SubtabStates) then
			SubtabStates = table.clone(SubtabStates)
			p4.subtabStates = SubtabStates
		end
		SubtabStates[Key] = table.freeze({ selected = Selected, visited = table.freeze(Tbl) })
	end
	
	local _ = function(Tbl, Tbl1, p4)
		-- upvalues: TypedTutilsModule (upval)
		if p4 then
			local Copy = table.clone(Tbl)
			local Copy1 = table.clone(Tbl1)
			Copy.subtabs = nil
			Copy1.subtabs = nil
			
			return TypedTutilsModule.shallowEqual(Copy, Copy1)
		else
			return TypedTutilsModule.shallowEqual(Tbl, Tbl1)
		end
	end
	
	local _ = function(Tbl)
		if Tbl == nil then
			return nil
		else
			local Copy = table.clone(Tbl)
			Copy.subtabs = nil
			
			return if next(Copy) == nil then nil else Copy
		end
	end
	
	local _ = function(Tbl)
		if Tbl == nil then
			return nil
		else
			local Copy = table.clone(Tbl)
			Copy.subtab = nil
			
			return if next(Copy) == nil then nil else Copy
		end
	end
	
	local _ = function(p4, List)
		-- upvalues: LookupFunction (copy)
		if LookupFunction(false).bar[p4.name] ~= nil then
			return List
		end
		local Copy = table.clone(p4.routeParameters)
		Copy.subtabs = nil
		local Copy1 = nil
		
		if List then
			Copy1 = table.clone(Copy)
			
			for i, value in List do
				Copy1[i] = value
			end
		else
			Copy1 = Copy
		end
		return if next(Copy1) == nil then nil else Copy1
	end
	
	local function showSubtab(Contextual, PageStackEntry, Route, RouteParameters, Cause, p5): boolean
		-- upvalues: withRouteParameters (copy), setSubtabState (copy), queuePreload (copy), createEntry (copy), LookupFunction (copy)
		local SubtabState = Contextual.subtabStates[PageStackEntry.key]
		local Copy = if SubtabState then table.clone(SubtabState.visited) else {}
		for i, value in Copy do
			if value.name == Route.name then
				local IsValueMatch: boolean = SubtabState ~= nil and value == SubtabState.selected
				
				if IsValueMatch and RouteParameters == nil then
					return false
				end
				local WithRouteParametersResult = withRouteParameters(value, RouteParameters)
				Copy[i] = WithRouteParametersResult
				setSubtabState(Contextual, PageStackEntry.key, WithRouteParametersResult, Copy)
				
				if IsValueMatch then
					queuePreload(Route, WithRouteParametersResult, Cause)
				end
				return true
			end
		end
		local RouteParameters1 = nil
		if LookupFunction(false).bar[PageStackEntry.name] ~= nil then
			RouteParameters1 = RouteParameters
		else
			local Copy1 = table.clone(PageStackEntry.routeParameters)
			Copy1.subtabs = nil
			local Copy2 = nil
			
			if RouteParameters then
				Copy2 = table.clone(Copy1)
				
				for i1, routeParameter in RouteParameters do
					Copy2[i1] = routeParameter
				end
			else
				Copy2 = Copy1
			end
			RouteParameters1 = if next(Copy2) == nil then nil else Copy2
		end
		local Entry = createEntry(Route, RouteParameters1, Cause, nil, p5, Contextual.isWindow)
		table.insert(Copy, Entry)
		setSubtabState(Contextual, PageStackEntry.key, Entry, Copy)
		
		return true
	end
	
	local function shownSubtabsOfEntry(p6)
		-- upvalues: StructureFunction (copy), ShownSubtabsOfModule (upval), IsSubtabVisible (copy)
		local Container = StructureFunction(false).containers[p6.name]
		
		if Container == nil then
			return {}, {}, {}
		else
			return ShownSubtabsOfModule(Container, p6.routeParameters.subtabs, IsSubtabVisible)
		end
	end
	
	local function selectSubtab(Contextual, PageStackEntry, Route, OpenCause, p6)
		-- upvalues: StructureFunction (copy), shownSubtabsOfEntry (copy), ReportShellErrorModule (upval), p1 (copy), showSubtab (copy)
		local Container = StructureFunction(false).containers[PageStackEntry.name]
		
		if Container == nil then
			return false
		end
		local ShownSubtabsOfEntryResult, ShownSubtabsOfEntryResult2, ShownSubtabsOfEntryResult3 = shownSubtabsOfEntry(PageStackEntry)
		
		if Contextual.subtabStates[PageStackEntry.key] == nil and (#ShownSubtabsOfEntryResult2 > 0 or #ShownSubtabsOfEntryResult3 > 0) then
			local List = {}
			
			if #ShownSubtabsOfEntryResult2 > 0 then
				table.insert(List, `{table.concat(ShownSubtabsOfEntryResult2, ", ")} is no subtab of it`)
			end
			if #ShownSubtabsOfEntryResult3 > 0 then
				table.insert(List, `{table.concat(ShownSubtabsOfEntryResult3, ", ")} is listed twice`)
			end
			ReportShellErrorModule(`{PageStackEntry.name}: in its subtabs parameter, {table.concat(List, "; ")}; ignored`, { source = "AppShell", route = PageStackEntry.name })
		end
		local function _(Route): boolean
			-- upvalues: ShownSubtabsOfEntryResult (copy)
			for _, value in ShownSubtabsOfEntryResult do
				if value.route == Route then
					return true
				end
			end
			return false
		end
		local Name = nil
		
		if Route then
			local Name1 = Route.name
			local Flag = false
			
			for _, value in ShownSubtabsOfEntryResult do
				if value.route == Name1 then
					Flag = true
					break
				end
			end
			if Flag then
				Name = Route.name
				local IsNameMatch: boolean = Route ~= nil and Route.name == Name
				local Route1 = if Route and IsNameMatch then Route else p1.get(Name)
				
				if Route1 == nil then
					ReportShellErrorModule(`{PageStackEntry.name}: subtab {Name} is not a registered route`, { source = "AppShell", route = PageStackEntry.name })
					
					return false
				end
				if Route and not IsNameMatch and Contextual.subtabStates[PageStackEntry.key] ~= nil then
					ReportShellErrorModule(`{PageStackEntry.name}: {Route.name} is not a subtab it shows; it selects {Name}`, { source = "AppShell", route = PageStackEntry.name })
				end
				return (showSubtab(Contextual, PageStackEntry, Route1, nil, OpenCause, if IsNameMatch then p6 else nil))
			end
		end
		local Initial = Container.initial
		local Flag1 = false
		
		for _, value1 in ShownSubtabsOfEntryResult do
			if value1.route == Initial then
				Flag1 = true
				break
			end
		end
		Name = if Flag1 or ShownSubtabsOfEntryResult[1] == nil then Container.initial else ShownSubtabsOfEntryResult[1].route
	end
	
	local function showInitialSubtabs(List, Cause)
		-- upvalues: selectSubtab (copy)
		for _, Context in List do
			local PageStackEntry = Context.pageStack[1]
			
			if Context.subtabStates[PageStackEntry.key] == nil then
				selectSubtab(Context, PageStackEntry, nil, Cause)
			end
		end
	end
	
	local _ = function(p7, Route, p8, OpenCause, p9, p10, p11)
		-- upvalues: createEntry (copy), selectSubtab (copy)
		local Entry = createEntry(Route, p8, OpenCause, nil, p10, p7.isWindow)
		selectSubtab(p7, Entry, p9, OpenCause, p11)
		
		return Entry
	end
	
	local function droppedSubtabs(p7, p8)
		-- upvalues: Frozen (upval)
		if p7 == nil then
			return Frozen
		end
		local Contexts = p7.contexts
		local Contexts1 = p8.contexts
		
		if #Contexts == #Contexts1 then
			local Flag = true
			
			for i, context in Contexts do
				if context.subtabStates ~= Contexts1[i].subtabStates then
					Flag = false
					break
				end
			end
			if Flag then
				return Frozen
			end
		end
		local v5 = nil
		
		for _, context1 in p8.contexts do
			for _, subtabState in context1.subtabStates do
				v5 = v5 or {}
				
				for _, value in subtabState.visited do
					v5[value.key] = true
				end
			end
		end
		local List = Frozen
		
		for _, context2 in p7.contexts do
			for _, subtabState1 in context2.subtabStates do
				for _, value1 in subtabState1.visited do
					if v5 == nil or not v5[value1.key] then
						if List == Frozen then
							List = {}
						end
						table.insert(List, value1)
					end
				end
			end
		end
		return List
	end
	
	local function commit(Contextuals, Key, Cause, Companions, Frozen)
		-- upvalues: ReportShellErrorModule (upval), showInitialSubtabs (copy), runPreloads (copy), Signal1 (copy), stamp (copy), BeforeApply (copy), Initial2 (copy), v4 (ref), Signal2_1 (copy), ShellHealthTelemetryModule (upval), Callback (ref), Tbl2 (copy), callHook (copy), disposeEntry (copy), droppedSubtabs (copy), t14 (copy), dropWaiting (copy), Tbl (copy), v40 (ref), flushDismissed (copy)
		local v6 = false
		
		for _, contextual in Contextuals do
			v6 = v6 or contextual.key == Key
		end
		if not v6 then
			ReportShellErrorModule("navigation change without an active Screen Context", { source = "AppShell", cause = Cause })
			
			return
		end
		showInitialSubtabs(Contextuals, Cause)
		runPreloads()
		local SignalResult = Signal1(false)
		local Selected = nil
		
		if SignalResult then
			local Active = SignalResult.active
			local PageStackEntry = Active.pageStack[#Active.pageStack]
			local SubtabState = Active.subtabStates[PageStackEntry.key]
			Selected = if SubtabState then SubtabState.selected else PageStackEntry
		else
			Selected = nil
		end
		local StampResult = stamp(Contextuals, Key)
		
		if StampResult == nil then return end
		local Active = StampResult.active
		local PageStackEntry = Active.pageStack[#Active.pageStack]
		local SubtabState = Active.subtabStates[PageStackEntry.key]
		local Selected1 = if SubtabState then SubtabState.selected else PageStackEntry
		local IsNotKeyMatch = (Selected and Selected.key) ~= Selected1.key
		
		if BeforeApply then
			BeforeApply(Selected1.name, IsNotKeyMatch and (Cause ~= "back" and Cause ~= "initial"), Selected1.routeParameters)
		end
		Initial2(Cause)
		v4 = Frozen
		Signal2_1(StampResult)
		
		if IsNotKeyMatch then
			ShellHealthTelemetryModule.sendLuaAppPage_Entered({ route = Selected1.name })
			
			if Callback then
				Callback(Selected1, Cause)
			end
		end
		for _, Route in Tbl2 do
			ShellHealthTelemetryModule.sendLuaAppNavigation_UnchangedPageUpdated({ route = Route })
		end
		table.clear(Tbl2)
		
		if IsNotKeyMatch and Selected and SignalResult then
			local Lifecycle = "disposed"
			
			for _, context in StampResult.contexts do
				if context.key == SignalResult.activeKey then
					Lifecycle = context.lifecycle
				end
			end
			callHook(Selected, "onDeactivated", Cause, Lifecycle)
		end
		for _, companion in Companions do
			disposeEntry(companion)
		end
		for _, value in droppedSubtabs(SignalResult, StampResult) do
			disposeEntry(value)
		end
		if IsNotKeyMatch then
			callHook(Selected1, "onActivated", Cause, "active")
		end
		local t = {}
		
		for _, context1 in StampResult.contexts do
			t[context1.key] = true
		end
		for i in t14 do
			if not t[i] then
				dropWaiting(i)
			end
		end
		for i1 in Tbl do
			if not t[i1] then
				Tbl[i1] = nil
			end
		end
		v40()
		flushDismissed()
	end
	
	local function drafts()
		-- upvalues: Tbl2 (copy), Signal1 (copy), draftOf (copy)
		table.clear(Tbl2)
		local SignalResult = Signal1(false)
		local List = {}
		local v7 = nil
		
		for _, context in SignalResult.contexts do
			local DraftOfResult = draftOf(context)
			table.insert(List, DraftOfResult)
			
			if context.key == SignalResult.activeKey then
				v7 = DraftOfResult
			end
		end
		return List, v7
	end
	
	local _ = function(p9, p10)
		table.move(p10, 1, #p10, #p9 + 1, p9)
	end
	
	local function everyEntry()
		-- upvalues: Signal1 (copy)
		local Companions = {}
		
		for _, context in Signal1(false).contexts do
			local PageStack = context.pageStack
			table.move(PageStack, 1, #PageStack, #Companions + 1, Companions)
			local Transients = context.transients
			table.move(Transients, 1, #Transients, #Companions + 1, Companions)
			
			for _, subtabState in context.subtabStates do
				local Visited = subtabState.visited
				table.move(Visited, 1, #Visited, #Companions + 1, Companions)
			end
			if context.companion then
				table.insert(Companions, context.companion)
			end
		end
		return Companions
	end
	
	local function newContext(Global, Reset)
		-- upvalues: Frozen1 (upval)
		return {
			companion = nil,
			isWindow = false,
			key = Reset.key,
			entryType = Global,
			pageStack = { Reset },
			transients = {},
			subtabStates = Frozen1
		}
	end
	
	local _ = function(List, Name)
		for _, Context in List do
			if Context.entryType == "global" and Context.pageStack[1].name == Name then
				return Context
			end
		end
		return nil
	end
	
	local _ = function(Context)
		-- upvalues: dropWaiting (copy)
		local Transients = Context.transients
		Context.transients = {}
		dropWaiting(Context.key)
		
		return Transients
	end
	
	local function unwind(Contextual)
		-- upvalues: dropWaiting (copy)
		local t = {}
		table.move(Contextual.pageStack, 2, #Contextual.pageStack, 1, t)
		local Transients = Contextual.transients
		Contextual.transients = {}
		dropWaiting(Contextual.key)
		table.move(Transients, 1, #Transients, #t + 1, t)
		Contextual.pageStack = { Contextual.pageStack[1] }
		
		return t
	end
	
	local _ = function(Context)
		-- upvalues: Frozen4 (upval), Frozen5 (upval)
		return if #Context.pageStack > 1 then Frozen4 elseif #Context.transients > 0 then Frozen5 else nil
	end
	
	local function switchDrafts(GetResult, p9, Cause)
		-- upvalues: drafts (copy), Frozen4 (upval), Frozen5 (upval), unwind (copy), withRouteParameters (copy), queuePreload (copy), dropWaiting (copy), newContext (copy), LookupFunction (copy), createEntry (copy), Frozen2 (upval)
		local DraftsResult, DraftsResult2 = drafts()
		
		if DraftsResult2.entryType ~= "global" or DraftsResult2.pageStack[1].name ~= GetResult.name then
			local Companions = {}
			
			for _, Context in table.clone(DraftsResult) do
				if Context.entryType ~= "contextual" then
					local Transients = Context.transients
					Context.transients = {}
					dropWaiting(Context.key)
					table.move(Transients, 1, #Transients, #Companions + 1, Companions)
					continue
				end
				local PageStack = Context.pageStack
				table.move(PageStack, 1, #PageStack, #Companions + 1, Companions)
				local Transients = Context.transients
				table.move(Transients, 1, #Transients, #Companions + 1, Companions)
				
				if Context.companion then
					table.insert(Companions, Context.companion)
				end
				table.remove(DraftsResult, (table.find(DraftsResult, Context)))
			end
			local Name = GetResult.name
			local Global = nil
			
			for _, Context1 in DraftsResult do
				if Context1.entryType == "global" and Context1.pageStack[1].name == Name then
					Global = Context1
					break
				end
			end
			if Global then
				Global.pageStack[1] = withRouteParameters(Global.pageStack[1], p9)
				queuePreload(GetResult, Global.pageStack[1], Cause)
			else
				local BarEntry = if p9 == nil then LookupFunction(false).bar[GetResult.name] else nil
				Global = newContext("global", (createEntry(GetResult, if BarEntry then BarEntry.parameters else p9, Cause)))
				table.insert(DraftsResult, Global)
			end
			return DraftsResult, Global, Companions, Frozen2
		elseif #DraftsResult2.pageStack == 1 and #DraftsResult2.transients == 0 and p9 == nil then
			return nil, nil, {}, nil
		else
			local Frozen = if #DraftsResult2.pageStack > 1 then Frozen4 elseif #DraftsResult2.transients > 0 then Frozen5 else nil
			local UnwindResult = unwind(DraftsResult2)
			DraftsResult2.pageStack[1] = withRouteParameters(DraftsResult2.pageStack[1], p9)
			queuePreload(GetResult, DraftsResult2.pageStack[1], Cause)
			
			return DraftsResult, DraftsResult2, UnwindResult, Frozen
		end
	end
	
	local _ = function(p10, PromotesTo)
		-- upvalues: p1 (copy)
		local Transient = p10.transients[#p10.transients]
		local Transient1 = if Transient then p1.getTransient(Transient.name, Transient.element) else nil
		
		return if Transient1 and Transient1.element == "sheet" and Transient1.options.promotesTo == PromotesTo then Transient else nil
	end
	
	local _ = function()
		-- upvalues: BeforeNavigation (copy)
		if BeforeNavigation then
			BeforeNavigation()
		end
	end
	
	local function enterContextual(Route, RouteParameters, Cause): boolean
		-- upvalues: BeforeNavigation (copy), drafts (copy), Frozen4 (upval), Frozen5 (upval), unwind (copy), withRouteParameters (copy), queuePreload (copy), commit (copy), p1 (copy), newContext (copy), createEntry (copy), Keys (copy), Frozen2 (upval)
		if BeforeNavigation then
			BeforeNavigation()
		end
		local DraftsResult, DraftsResult2 = drafts()
		
		if DraftsResult2.entryType ~= "contextual" or DraftsResult2.pageStack[1].name ~= Route.name then
			local List = {}
			local RouteParameters1 = RouteParameters
			local Name = Route.name
			local Transient = DraftsResult2.transients[#DraftsResult2.transients]
			local Transient1 = if Transient then p1.getTransient(Transient.name, Transient.element) else nil
			local Transient2 = if Transient1 and Transient1.element == "sheet" and Transient1.options.promotesTo == Name then Transient else nil
			
			if Transient2 then
				table.remove(DraftsResult2.transients)
				table.insert(List, Transient2)
				RouteParameters1 = table.clone(Transient2.routeParameters)
				
				for i, value in RouteParameters or {} do
					RouteParameters1[i] = value
				end
			end
			local Contextual = newContext("contextual", (createEntry(Route, RouteParameters1, Cause)))
			table.insert(DraftsResult, Contextual)
			Keys[Contextual.key] = DraftsResult2.key
			commit(DraftsResult, Contextual.key, Cause, List, if Transient2 then table.freeze({ kind = "lateral", promotedFrom = Transient2.key }) else Frozen2)
			
			return true
		elseif #DraftsResult2.pageStack == 1 and #DraftsResult2.transients == 0 and RouteParameters == nil then
			return false
		else
			local Frozen = if #DraftsResult2.pageStack > 1 then Frozen4 elseif #DraftsResult2.transients > 0 then Frozen5 else nil
			local UnwindResult = unwind(DraftsResult2)
			DraftsResult2.pageStack[1] = withRouteParameters(DraftsResult2.pageStack[1], RouteParameters)
			queuePreload(Route, DraftsResult2.pageStack[1], Cause)
			commit(DraftsResult, DraftsResult2.key, Cause, UnwindResult, Frozen)
			
			return true
		end
	end
	
	local _ = function(p10, p11, Cause): boolean
		-- upvalues: BeforeNavigation (copy), switchDrafts (copy), commit (copy)
		if BeforeNavigation then
			BeforeNavigation()
		end
		local SwitchDraftsResult, SwitchDraftsResult2, SwitchDraftsResult3, SwitchDraftsResult4 = switchDrafts(p10, p11, Cause)
		
		if SwitchDraftsResult == nil or SwitchDraftsResult2 == nil then
			return false
		else
			commit(SwitchDraftsResult, SwitchDraftsResult2.key, Cause, SwitchDraftsResult3, SwitchDraftsResult4)
			
			return true
		end
	end
	
	local function switchBarSubtab(Container, p10, RouteParameters, Cause, p11): boolean
		-- upvalues: p1 (copy), ReportShellErrorModule (upval), BeforeNavigation (copy), switchDrafts (copy), drafts (copy), showSubtab (copy), commit (copy), Frozen2 (upval), unwind (copy)
		local GetResult = p1.get(Container)
		
		if GetResult == nil then
			ReportShellErrorModule(`container {Container} is not a registered route`, { source = "AppShell", route = p10.name })
			
			return false
		end
		if BeforeNavigation then
			BeforeNavigation()
		end
		local SwitchDraftsResult, SwitchDraftsResult2, SwitchDraftsResult3 = switchDrafts(GetResult, p11, Cause)
		
		if SwitchDraftsResult ~= nil and SwitchDraftsResult2 ~= nil then
			local UnwindResult = unwind(SwitchDraftsResult2)
			table.move(UnwindResult, 1, #UnwindResult, #SwitchDraftsResult3 + 1, SwitchDraftsResult3)
			showSubtab(SwitchDraftsResult2, SwitchDraftsResult2.pageStack[1], p10, RouteParameters, Cause)
			commit(SwitchDraftsResult, SwitchDraftsResult2.key, Cause, SwitchDraftsResult3, Frozen2)
			
			return true
		end
		local DraftsResult, DraftsResult2 = drafts()
		local PageStackEntry = DraftsResult2.pageStack[1]
		local SubtabState = DraftsResult2.subtabStates[PageStackEntry.key]
		local IsNameMatch: boolean = SubtabState ~= nil and SubtabState.selected.name == p10.name
		
		if showSubtab(DraftsResult2, PageStackEntry, p10, RouteParameters, Cause) then
			commit(DraftsResult, DraftsResult2.key, Cause, {}, if IsNameMatch then nil else Frozen2)
			
			return true
		else
			return false
		end
	end
	
	local function switchTopSubtab(p10, Context, PageStackEntry, p11, Cause, p12): boolean
		-- upvalues: dropWaiting (copy), selectSubtab (copy), Frozen2 (upval), Frozen5 (upval), commit (copy)
		local SubtabState = Context.subtabStates[PageStackEntry.key]
		local Transients = Context.transients
		local v8 = #Transients > 0
		
		if v8 then
			Context.transients = {}
			dropWaiting(Context.key)
		end
		if selectSubtab(Context, PageStackEntry, p11, Cause, p12) or v8 then
			local SubtabState1 = Context.subtabStates[PageStackEntry.key]
			local NoSubtabState: boolean = SubtabState == nil or (SubtabState1 == nil or SubtabState.selected.name ~= SubtabState1.selected.name)
			commit(p10, Context.key, Cause, if v8 then Transients else {}, if NoSubtabState then Frozen2 elseif v8 then Frozen5 else nil)
			
			return true
		else
			return false
		end
	end
	
	local function reject(Reason, Route, Message)
		-- upvalues: ReportShellErrorModule (upval), p1 (copy), ShellHealthTelemetryModule (upval)
		ReportShellErrorModule(Message, { source = "AppShell", route = Route })
		local HasGetResult: boolean = p1.get(Route) ~= nil or p1.getTransient(Route) ~= nil
		ShellHealthTelemetryModule.sendLuaAppNavigation_Rejected({
			reason = Reason,
			route = if HasGetResult then Route else "unknown"
		})
	end
	
	local function lookup(Route, RouteParameters)
		-- upvalues: p1 (copy), TransientRoutesModule (upval), reject (copy), CheckRouteParametersModule (upval)
		local GetResult = p1.get(Route)
		local Transient = if GetResult then nil else p1.getTransient(Route)
		
		if Transient and Transient.name == TransientRoutesModule.DATA_DIALOG then
			reject("shownElsewhere", Route, `{Route} is shown by host.showDialog, not navigation`)
			
			return nil, nil
		elseif Transient and Transient.element == "companion" then
			reject("shownElsewhere", Route, `{Route} is shown by showCompanion, not navigation`)
			
			return nil, nil
		elseif Transient and Transient.element == "drawer" then
			reject("shownElsewhere", Route, `{Route} is shown by showDrawer, not navigation`)
			
			return nil, nil
		elseif GetResult == nil and Transient == nil then
			reject("unknownRoute", Route, `unknown route {Route}`)
			
			return nil, nil
		else
			local CheckRouteParametersModuleResult = CheckRouteParametersModule(if GetResult then GetResult.options.parameters else Transient.options.parameters, RouteParameters)
			
			if CheckRouteParametersModuleResult then
				reject("badParameters", Route, `{Route}: {CheckRouteParametersModuleResult}`)
				
				return nil, nil
			else
				return GetResult, Transient
			end
		end
	end
	
	local function canShowIn(Transients, Element): boolean
		-- upvalues: p1 (copy), AppGate (copy)
		for _, transient in Transients do
			local Transient = p1.getTransient(transient.name, transient.element)
			local Element1 = if Transient then Transient.element else "sheet"
			
			if Element1 == "dialog" or Element1 == Element or Element == "spotlight" then
				return false
			end
		end
		return Element ~= "dialog" or AppGate == nil or not AppGate(false)
	end
	
	local function present(Route, RouteParameters, Cause, Ticket, p10, p11): boolean
		-- upvalues: drafts (copy), t14 (copy), canShowIn (copy), createEntry (copy), runPreloads (copy), Tbl1 (copy), p1 (copy), commit (copy), Frozen5 (upval)
		local DraftsResult, DraftsResult2 = drafts()
		local Entry = t14[DraftsResult2.key]
		
		if (p10 or Entry == nil) and canShowIn(DraftsResult2.transients, Route.element) then
			local P132 = p11 or createEntry(Route, RouteParameters, Cause, nil, Ticket and Ticket.attach)
			
			if Ticket then
				Ticket.key = P132.key
				
				if Ticket.onDismissed then
					Tbl1[P132.key] = Ticket
				end
			end
			local Transients = DraftsResult2.transients
			
			if Route.element == "dialog" then
				table.insert(Transients, P132)
			else
				local Transient = Transients[1]
				local Transient1 = if Transient then p1.getTransient(Transient.name, Transient.element) else nil
				local IsSpotlight: boolean = Transient1 ~= nil and Transient1.element == "spotlight"
				table.insert(Transients, if IsSpotlight then 2 else 1, P132)
			end
			commit(DraftsResult, DraftsResult2.key, Cause, {}, Frozen5)
			
			return true
		else
			local List = Entry or {}
			t14[DraftsResult2.key] = List
			local Entry1 = nil
			
			if Route.preload and (Cause == "navigate" or Cause == "tab-press") then
				Entry1 = createEntry(Route, RouteParameters, Cause, nil, Ticket and Ticket.attach)
				runPreloads()
			end
			table.insert(List, {
				route = Route,
				routeParameters = RouteParameters,
				cause = Cause,
				ticket = Ticket,
				entry = Entry1
			})
			
			return true
		end
	end
	
	local function dropDismissibleTransients(p10, IsShouldOpenPagesInWindows)
		-- upvalues: Frozen (upval), p1 (copy), TransientRoutesModule (upval)
		local List = nil
		local List1 = Frozen
		
		for i, transient in p10.transients do
			local Transient = p1.getTransient(transient.name, transient.element)
			local Element = if Transient then Transient.element else nil
			
			if not Transient or Element ~= "spotlight" and (not IsShouldOpenPagesInWindows or Element ~= "sheet" and Element ~= "dialog") or not TransientRoutesModule.isDismissible(Transient, transient.routeParameters) then
				if List ~= nil then
					table.insert(List1, transient)
					continue
				end
				continue
			end
			if List == nil then
				List = {}
				List1 = {}
				table.move(p10.transients, 1, i - 1, 1, List1)
			end
			table.insert(List, transient)
		end
		if List == nil then
			return Frozen
		else
			p10.transients = List1
			
			return List
		end
	end
	
	local _ = function(p11, p12)
		-- upvalues: dropDismissibleTransients (copy), dropDismissibleWaiting (copy)
		local DropDismissibleTransientsResult = dropDismissibleTransients(p11, p12)
		dropDismissibleWaiting(p11.key, p12)
		
		return DropDismissibleTransientsResult
	end
	
	local function openWindow(List, p11, Route, p12, Cause, Removed, p13, p14, p15)
		-- upvalues: dropDismissibleTransients (copy), dropDismissibleWaiting (copy), Frozen (upval), newContext (copy), createEntry (copy), selectSubtab (copy), Keys (copy), commit (copy), Frozen2 (upval)
		local DropDismissibleTransientsResult = dropDismissibleTransients(p11, true)
		dropDismissibleWaiting(p11.key, true)
		
		if Removed then
			if DropDismissibleTransientsResult == Frozen then
				DropDismissibleTransientsResult = { Removed }
			else
				table.insert(DropDismissibleTransientsResult, Removed)
			end
		end
		local Contextual = newContext("contextual", (createEntry(Route, p12, Cause, nil, p14, true)))
		Contextual.isWindow = true
		
		if p13 then
			selectSubtab(Contextual, Contextual.pageStack[1], p13, Cause, p15)
		end
		table.insert(List, Contextual)
		Keys[Contextual.key] = p11.key
		commit(List, Contextual.key, Cause, DropDismissibleTransientsResult, Frozen2)
	end
	
	local _ = function(p11, p12, Route): boolean
		-- upvalues: CheckRouteParametersModule (upval), reject (copy)
		local CheckRouteParametersModuleResult = CheckRouteParametersModule(p11.options.parameters, p12)
		
		if CheckRouteParametersModuleResult then
			reject("badParameters", Route, `{Route}: its container {p11.name}: {CheckRouteParametersModuleResult}`)
			
			return false
		else
			return true
		end
	end
	
	local function navigate(Route, Tbl1, p11, p12)
		-- upvalues: lookup (copy), BeforeNavigation (copy), present (copy), ResolveNavigationModule (upval), StructureFunction (copy), LookupFunction (copy), Index (copy), startingSubtabOf (copy), p1 (copy), ReportShellErrorModule (upval), switchBarSubtab (copy), switchDrafts (copy), commit (copy), enterContextual (copy), drafts (copy), IsShouldOpenPagesInWindows (copy), CheckRouteParametersModule (upval), reject (copy), openWindow (copy), TypedTutilsModule (upval), switchTopSubtab (copy), dropWaiting (copy), queuePreload (copy), Frozen5 (upval), dropDismissibleTransients (copy), dropDismissibleWaiting (copy), createEntry (copy), selectSubtab (copy), Frozen3 (upval)
		local P149 = p11 or "navigate"
		local LookupResult, LookupResult2 = lookup(Route, Tbl1)
		
		if LookupResult2 then
			if BeforeNavigation then
				BeforeNavigation()
			end
			return (present(LookupResult2, Tbl1, P149))
		else
			if LookupResult == nil then
				return false
			end
			local ResolveNavigationModuleResult = ResolveNavigationModule(StructureFunction(false), LookupFunction(false), Index, Route)
			local StartingSubtabOfResult, Tbl = startingSubtabOf(LookupResult, Tbl1)
			local Route1 = LookupResult
			local Flag = false
			
			if ResolveNavigationModuleResult.kind == "switchView" and ResolveNavigationModuleResult.isPushed then
				local GetResult = p1.get(ResolveNavigationModuleResult.container)
				
				if GetResult == nil then
					ReportShellErrorModule(`container {ResolveNavigationModuleResult.container} is not a registered route`, { source = "AppShell", route = Route })
					
					return false
				end
				Route1 = GetResult
				StartingSubtabOfResult = LookupResult
				
				if Tbl1 == nil then
					Tbl = nil
				else
					local Copy = table.clone(Tbl1)
					Copy.subtab = nil
					Tbl = if next(Copy) == nil then nil else Copy
				end
				Flag = true
			else
				if ResolveNavigationModuleResult.kind == "switchView" then
					return (switchBarSubtab(ResolveNavigationModuleResult.container, LookupResult, Tbl1, P149))
				end
				if ResolveNavigationModuleResult.kind == "switchScreen" and StartingSubtabOfResult then
					return (switchBarSubtab(Route, StartingSubtabOfResult, nil, P149, Tbl))
				end
				if ResolveNavigationModuleResult.kind == "switchScreen" then
					if BeforeNavigation then
						BeforeNavigation()
					end
					local SwitchDraftsResult, SwitchDraftsResult2, SwitchDraftsResult3, SwitchDraftsResult4 = switchDrafts(LookupResult, Tbl, P149)
					
					if SwitchDraftsResult == nil or SwitchDraftsResult2 == nil then
						return false
					else
						commit(SwitchDraftsResult, SwitchDraftsResult2.key, P149, SwitchDraftsResult3, SwitchDraftsResult4)
						
						return true
					end
				elseif ResolveNavigationModuleResult.kind == "enterContextual" then
					return (enterContextual(LookupResult, Tbl1, P149))
				end
			end
			local DraftsResult, DraftsResult2 = drafts()
			
			if IsShouldOpenPagesInWindows and not DraftsResult2.isWindow then
				if Flag then
					local CheckRouteParametersModuleResult = CheckRouteParametersModule(Route1.options.parameters, Tbl)
					local Flag2 = nil
					
					if CheckRouteParametersModuleResult then
						reject("badParameters", Route, `{Route}: its container {Route1.name}: {CheckRouteParametersModuleResult}`)
						Flag2 = false
					else
						Flag2 = true
					end
					if not Flag2 then
						return false
					end
				end
				if BeforeNavigation then
					BeforeNavigation()
				end
				openWindow(DraftsResult, DraftsResult2, Route1, Tbl, P149, nil, StartingSubtabOfResult, if Flag then nil else p12, if Flag then p12 else nil)
				
				return true
			else
				local PageStackEntry = DraftsResult2.pageStack[#DraftsResult2.pageStack]
				local ShallowEqualResult = false
				
				if PageStackEntry.name == Route1.name then
					if Flag then
						ShallowEqualResult = true
						local v8 = nil
						
						if Tbl == nil then
							v8 = nil
						else
							local Copy = table.clone(Tbl)
							Copy.subtabs = nil
							v8 = if next(Copy) == nil then nil else Copy
						end
						if v8 ~= nil then
							local Copy = table.clone(PageStackEntry.routeParameters)
							local Copy1 = table.clone(Tbl)
							Copy.subtabs = nil
							Copy1.subtabs = nil
							ShallowEqualResult = TypedTutilsModule.shallowEqual(Copy, Copy1)
						end
					else
						ShallowEqualResult = TypedTutilsModule.shallowEqual(PageStackEntry.routeParameters, Tbl or {})
					end
				end
				if StartingSubtabOfResult and ShallowEqualResult then
					if BeforeNavigation then
						BeforeNavigation()
					end
					return (switchTopSubtab(DraftsResult, DraftsResult2, PageStackEntry, StartingSubtabOfResult, P149, if Flag then p12 else nil))
				elseif PageStackEntry.name == Route and TypedTutilsModule.shallowEqual(PageStackEntry.routeParameters, Tbl or {}) then
					if BeforeNavigation then
						BeforeNavigation()
					end
					if #DraftsResult2.transients == 0 then
						return false
					else
						local Transients = DraftsResult2.transients
						DraftsResult2.transients = {}
						dropWaiting(DraftsResult2.key)
						queuePreload(LookupResult, PageStackEntry, P149)
						commit(DraftsResult, DraftsResult2.key, P149, Transients, Frozen5)
						
						return true
					end
				else
					if Flag then
						local CheckRouteParametersModuleResult = CheckRouteParametersModule(Route1.options.parameters, Tbl)
						local Flag1 = nil
						
						if CheckRouteParametersModuleResult then
							reject("badParameters", Route, `{Route}: its container {Route1.name}: {CheckRouteParametersModuleResult}`)
							Flag1 = false
						else
							Flag1 = true
						end
						if not Flag1 then
							return false
						end
					end
					if BeforeNavigation then
						BeforeNavigation()
					end
					local DropDismissibleTransientsResult = dropDismissibleTransients(DraftsResult2, IsShouldOpenPagesInWindows)
					dropDismissibleWaiting(DraftsResult2.key, IsShouldOpenPagesInWindows)
					local PageStack = DraftsResult2.pageStack
					local Entry = createEntry(Route1, Tbl, P149, nil, if Flag then nil else p12, DraftsResult2.isWindow)
					selectSubtab(DraftsResult2, Entry, StartingSubtabOfResult, P149, if Flag then p12 else nil)
					table.insert(PageStack, Entry)
					commit(DraftsResult, DraftsResult2.key, P149, DropDismissibleTransientsResult, Frozen3)
					
					return true
				end
			end
		end
	end
	
	local function switchSubtab(Key, Route, Cause)
		-- upvalues: p1 (copy), drafts (copy), LookupFunction (copy), Flag (ref), selectSubtab (copy), ReportShellErrorModule (upval), BeforeNavigation (copy), commit (copy), Frozen2 (upval)
		local GetResult = p1.get(Route)
		local DraftsResult, DraftsResult2 = drafts()
		
		for _, value in DraftsResult2.pageStack do
			if value.key == Key and GetResult and LookupFunction(false).viewContainers[Route] == value.name then
				Flag = true
				local Success, Result = pcall(selectSubtab, DraftsResult2, value, GetResult, Cause, nil)
				Flag = false
				
				if not Success then
					ReportShellErrorModule(Result, { source = "AppShell", route = Route })
					
					return false
				end
				if BeforeNavigation then
					BeforeNavigation()
				end
				if Result then
					commit(DraftsResult, DraftsResult2.key, Cause, {}, Frozen2)
				end
				return Result
			end
		end
		return false
	end
	
	local function replace(Route, p11, p12): boolean
		-- upvalues: lookup (copy), ResolveNavigationModule (upval), StructureFunction (copy), LookupFunction (copy), Index (copy), reject (copy), drafts (copy), startingSubtabOf (copy), IsShouldOpenPagesInWindows (copy), BeforeNavigation (copy), openWindow (copy), dropDismissibleTransients (copy), dropDismissibleWaiting (copy), Frozen (upval), createEntry (copy), selectSubtab (copy), commit (copy), Frozen3 (upval)
		local LookupResult, LookupResult2 = lookup(Route, p11)
		
		if LookupResult == nil and LookupResult2 == nil then
			return false
		end
		if LookupResult == nil or ResolveNavigationModule(StructureFunction(false), LookupFunction(false), Index, Route).kind ~= "push" then
			reject("notApplicable", Route, `replace: {Route} is not a page`)
			
			return false
		end
		local DraftsResult, DraftsResult2 = drafts()
		local P156 = p12 or "navigate"
		local StartingSubtabOfResult, StartingSubtabOfResult2 = startingSubtabOf(LookupResult, p11)
		
		if IsShouldOpenPagesInWindows and not DraftsResult2.isWindow then
			if BeforeNavigation then
				BeforeNavigation()
			end
			openWindow(DraftsResult, DraftsResult2, LookupResult, StartingSubtabOfResult2, P156, table.remove(DraftsResult2.transients), StartingSubtabOfResult)
			
			return true
		else
			local List = nil
			
			if #DraftsResult2.transients > 0 then
				if BeforeNavigation then
					BeforeNavigation()
				end
				local Removed = table.remove(DraftsResult2.transients)
				List = dropDismissibleTransients(DraftsResult2, IsShouldOpenPagesInWindows)
				dropDismissibleWaiting(DraftsResult2.key, IsShouldOpenPagesInWindows)
				
				if List == Frozen then
					List = { Removed }
				else
					table.insert(List, Removed)
				end
				local PageStack = DraftsResult2.pageStack
				local Entry = createEntry(LookupResult, StartingSubtabOfResult2, P156, nil, nil, DraftsResult2.isWindow)
				selectSubtab(DraftsResult2, Entry, StartingSubtabOfResult, P156, nil)
				table.insert(PageStack, Entry)
			else
				if #DraftsResult2.pageStack <= 1 and not DraftsResult2.isWindow then
					reject("notApplicable", Route, "replace: no page above the root")
					
					return false
				end
				if BeforeNavigation then
					BeforeNavigation()
				end
				local _ = dropDismissibleTransients(DraftsResult2, IsShouldOpenPagesInWindows)
				dropDismissibleWaiting(DraftsResult2.key, IsShouldOpenPagesInWindows)
				List = { DraftsResult2.pageStack[#DraftsResult2.pageStack] }
				local PageStack = DraftsResult2.pageStack
				local CountPageStack = #DraftsResult2.pageStack
				local Entry = createEntry(LookupResult, StartingSubtabOfResult2, P156, nil, nil, DraftsResult2.isWindow)
				selectSubtab(DraftsResult2, Entry, StartingSubtabOfResult, P156, nil)
				PageStack[CountPageStack] = Entry
			end
			commit(DraftsResult, DraftsResult2.key, P156, List, Frozen3)
			
			return true
		end
	end
	
	local function dismiss(Key, p11): boolean
		-- upvalues: drafts (copy), v2 (ref), commit (copy), Frozen5 (upval), flushDismissed (copy)
		local DraftsResult, DraftsResult2 = drafts()
		local Transients = DraftsResult2.transients
		local CountTransients = if Key then nil else #Transients
		
		if Key then
			for i, transient in Transients do
				if transient.key == Key then
					CountTransients = i
				end
			end
		end
		if CountTransients == nil or CountTransients == 0 then
			return false
		else
			v2 = p11 or "owner"
			commit(DraftsResult, DraftsResult2.key, "back", { (table.remove(Transients, CountTransients)) }, Frozen5)
			v2 = nil
			flushDismissed()
			
			return true
		end
	end
	
	local _ = function(List, Context)
		local PageStack = Context.pageStack
		table.move(PageStack, 1, #PageStack, #List + 1, List)
		local Transients = Context.transients
		table.move(Transients, 1, #Transients, #List + 1, List)
		
		if Context.companion then
			table.insert(List, Context.companion)
		end
	end
	
	local function close(p12): boolean
		-- upvalues: drafts (copy), Keys (copy), BeforeNavigation (copy), commit (copy), Frozen2 (upval)
		local DraftsResult, DraftsResult2 = drafts()
		local Key = Keys[DraftsResult2.key]
		
		if DraftsResult2.entryType ~= "contextual" or Key == nil then
			return false
		end
		if BeforeNavigation then
			BeforeNavigation()
		end
		local Companions = {}
		local PageStack = DraftsResult2.pageStack
		table.move(PageStack, 1, #PageStack, #Companions + 1, Companions)
		local Transients = DraftsResult2.transients
		table.move(Transients, 1, #Transients, #Companions + 1, Companions)
		
		if DraftsResult2.companion then
			table.insert(Companions, DraftsResult2.companion)
		end
		table.remove(DraftsResult, (table.find(DraftsResult, DraftsResult2)))
		Keys[DraftsResult2.key] = nil
		commit(DraftsResult, Key, p12 or "back", Companions, Frozen2)
		
		return true
	end
	
	local function closeWindow(p12): boolean
		-- upvalues: IsShouldOpenPagesInWindows (copy), drafts (copy), Keys (copy), commit (copy), Frozen2 (upval)
		if not IsShouldOpenPagesInWindows then
			return false
		end
		local DraftsResult, DraftsResult2 = drafts()
		local List = {}
		local List1 = {}
		local v8 = nil
		local Context = DraftsResult2
		while Context ~= nil do
			local Key = Keys[Context.key]
			
			if Key == nil or not Context.isWindow and Context.entryType ~= "contextual" then break end
			table.insert(List1, Context)
			
			if Context.isWindow then
				for _, value in List1 do
					table.insert(List, value)
				end
				table.clear(List1)
				v8 = Key
			end
			local v9 = nil
			
			for _, value1 in DraftsResult do
				if value1.key == Key then
					v9 = value1
				end
			end
			Context = v9
		end
		if v8 == nil then
			return false
		end
		local Companions = {}
		
		for _, Context1 in List do
			local PageStack = Context1.pageStack
			table.move(PageStack, 1, #PageStack, #Companions + 1, Companions)
			local Transients = Context1.transients
			table.move(Transients, 1, #Transients, #Companions + 1, Companions)
			
			if Context1.companion then
				table.insert(Companions, Context1.companion)
			end
			table.remove(DraftsResult, (table.find(DraftsResult, Context1)))
			Keys[Context1.key] = nil
		end
		commit(DraftsResult, v8, p12 or "back", Companions, Frozen2)
		
		return true
	end
	
	local function goBack(p13)
		-- upvalues: drafts (copy), dismiss (copy), commit (copy), Frozen4 (upval), close (copy)
		local DraftsResult, DraftsResult2 = drafts()
		
		if #DraftsResult2.transients > 0 then
			return (dismiss(nil))
		elseif #DraftsResult2.pageStack > 1 then
			commit(DraftsResult, DraftsResult2.key, p13 or "back", { (table.remove(DraftsResult2.pageStack)) }, Frozen4)
			
			return true
		else
			return DraftsResult2.entryType == "contextual" and close(p13)
		end
	end
	
	local function resetTo(Route, Tbl): boolean
		-- upvalues: lookup (copy), reject (copy), LookupFunction (copy), p1 (copy), CheckRouteParametersModule (upval), BeforeNavigation (copy), everyEntry (copy), newContext (copy), createEntry (copy), showSubtab (copy), selectSubtab (copy), commit (copy), Frozen2 (upval), startingSubtabOf (copy)
		local LookupResult, LookupResult2 = lookup(Route, Tbl)
		
		if LookupResult2 then
			reject("notApplicable", Route, `resetTo: {Route} is a transient`)
			
			return false
		end
		if LookupResult == nil then
			return false
		end
		local ViewContainer = LookupFunction(false).viewContainers[Route]
		local GetResult = if ViewContainer then p1.get(ViewContainer) else nil
		
		if ViewContainer and GetResult == nil then
			reject("notApplicable", Route, `resetTo: container {ViewContainer} of {Route} is not a registered route`)
			
			return false
		end
		if GetResult and LookupFunction(false).bar[GetResult.name] == nil then
			local v10 = nil
			if Tbl == nil then
				v10 = nil
			else
				local Copy = table.clone(Tbl)
				Copy.subtab = nil
				v10 = if next(Copy) == nil then nil else Copy
			end
			local CheckRouteParametersModuleResult = CheckRouteParametersModule(GetResult.options.parameters, v10)
			local Flag = nil
			
			if CheckRouteParametersModuleResult then
				reject("badParameters", Route, `{Route}: its container {GetResult.name}: {CheckRouteParametersModuleResult}`)
				Flag = false
			else
				Flag = true
			end
			if not Flag then
				return false
			end
		end
		if BeforeNavigation then
			BeforeNavigation()
		end
		local EveryEntryResult = everyEntry()
		
		if GetResult then
			local HasBarEntry = LookupFunction(false).bar[GetResult.name] ~= nil
			local Global: string = if HasBarEntry then "global" else "contextual"
			local v11 = nil
			
			if HasBarEntry then
				v11 = nil
			elseif Tbl == nil then
				v11 = nil
			else
				local Copy = table.clone(Tbl)
				Copy.subtab = nil
				v11 = if next(Copy) == nil then nil else Copy
			end
			local BarEntry = if v11 == nil then LookupFunction(false).bar[GetResult.name] else nil
			local Context1 = newContext(Global, (createEntry(GetResult, if BarEntry then BarEntry.parameters else v11, "reset")))
			
			if HasBarEntry then
				showSubtab(Context1, Context1.pageStack[1], LookupResult, Tbl, "reset")
			else
				selectSubtab(Context1, Context1.pageStack[1], LookupResult, "reset")
			end
			commit({ Context1 }, Context1.key, "reset", EveryEntryResult, Frozen2)
			
			return true
		else
			local StartingSubtabOfResult, StartingSubtabOfResult2 = startingSubtabOf(LookupResult, Tbl)
			local BarEntry = if StartingSubtabOfResult2 == nil then LookupFunction(false).bar[LookupResult.name] else nil
			local Reset = createEntry(LookupResult, if BarEntry then BarEntry.parameters else StartingSubtabOfResult2, "reset")
			local HasBarEntry1 = LookupFunction(false).bar[Route] ~= nil
			local Context = newContext(if HasBarEntry1 then "global" else "contextual", Reset)
			
			if StartingSubtabOfResult then
				selectSubtab(Context, Reset, StartingSubtabOfResult, "reset")
			end
			commit({ Context }, Context.key, "reset", EveryEntryResult, Frozen2)
			
			return true
		end
	end
	
	local function routesOf(List, p13, Callback)
		-- upvalues: lookup (copy), reject (copy), LookupFunction (copy), StructureFunction (copy), p1 (copy), CheckRouteParametersModule (upval)
		local t = {}
		local LookupResult = nil
		
		for i, value in List do
			local LookupResult2
			LookupResult, LookupResult2 = lookup(value.name, value.routeParameters)
			
			if LookupResult2 then
				reject("notApplicable", value.name, `{p13}: {value.name} is a transient`)
				
				return nil
			end
			if LookupResult == nil then
				return nil
			end
			repeat
				if i <= 1 then break end
				if LookupFunction(false).bar[LookupResult.name] == nil then
					local ViewContainer1 = LookupFunction(false).viewContainers[LookupResult.name]
					
					if ViewContainer1 == nil or LookupFunction(false).bar[ViewContainer1] == nil then
						local Route = StructureFunction(false).routes[LookupResult.name]
						
						if Route == nil or Route.contextual ~= true then continue end
					end
				end
				reject("notApplicable", LookupResult.name, `{p13}: bar entry, view or contextual {LookupResult.name} is not first`)
				
				return nil
			until true
			local ViewContainer = LookupFunction(false).viewContainers[LookupResult.name]
			local GetResult = nil
			
			if ViewContainer and LookupFunction(false).bar[ViewContainer] == nil then
				GetResult = p1.get(ViewContainer)
			else
				GetResult = nil
			end
			if GetResult and (not Callback or not Callback(i, LookupResult, value.routeParameters)) then
				local RouteParameters = value.routeParameters
				local v10 = nil
				
				if RouteParameters == nil then
					v10 = nil
				else
					local Copy = table.clone(RouteParameters)
					Copy.subtab = nil
					v10 = if next(Copy) == nil then nil else Copy
				end
				local Name = LookupResult.name
				local CheckRouteParametersModuleResult = CheckRouteParametersModule(GetResult.options.parameters, v10)
				local Flag = nil
				
				if CheckRouteParametersModuleResult then
					reject("badParameters", Name, `{Name}: its container {GetResult.name}: {CheckRouteParametersModuleResult}`)
					Flag = false
				else
					Flag = true
				end
				if not Flag then
					return nil
				end
			end
			t[i] = LookupResult
		end
		return if t[1] == nil then nil else t
	end
	
	local function resetStack(Entry, Cause): boolean
		-- upvalues: routesOf (copy), BeforeNavigation (copy), LookupFunction (copy), p1 (copy), switchDrafts (copy), unwind (copy), drafts (copy), showSubtab (copy), startingSubtabOf (copy), everyEntry (copy), createEntry (copy), newContext (copy), selectSubtab (copy), commit (copy), Frozen2 (upval)
		local Cause1 = Cause or "reset"
		local ResetStack = routesOf(Entry, "resetStack")
		
		if ResetStack == nil then
			return false
		end
		local ResetStackEntry = ResetStack[1]
		
		if BeforeNavigation then
			BeforeNavigation()
		end
		local ViewContainer = LookupFunction(false).viewContainers[ResetStackEntry.name]
		local HasBarEntry: boolean = ViewContainer ~= nil and LookupFunction(false).bar[ViewContainer] ~= nil
		local ViewContainer1 = if HasBarEntry then LookupFunction(false).viewContainers[ResetStackEntry.name] else nil
		local GetResult = if ViewContainer1 then p1.get(ViewContainer1) else nil
		local DraftsResult = nil
		local DraftsResult2 = nil
		local t = nil
		
		if GetResult then
			local SwitchDraftsResult, SwitchDraftsResult2, SwitchDraftsResult3 = switchDrafts(GetResult, nil, Cause1)
			
			if SwitchDraftsResult and SwitchDraftsResult2 then
				DraftsResult = SwitchDraftsResult
				DraftsResult2 = SwitchDraftsResult2
				t = SwitchDraftsResult3
				local UnwindResult = unwind(DraftsResult2)
				table.move(UnwindResult, 1, #UnwindResult, #t + 1, t)
			else
				DraftsResult, DraftsResult2 = drafts()
				t = {}
			end
			showSubtab(DraftsResult2, DraftsResult2.pageStack[1], ResetStackEntry, Entry[1].routeParameters, Cause1)
		elseif LookupFunction(false).bar[ResetStackEntry.name] ~= nil then
			local StartingSubtabOfResult, StartingSubtabOfResult2 = startingSubtabOf(ResetStackEntry, Entry[1].routeParameters)
			local SwitchDraftsResult1, SwitchDraftsResult2_1, SwitchDraftsResult3_1 = switchDrafts(ResetStackEntry, StartingSubtabOfResult2, Cause1)
			
			if SwitchDraftsResult1 and SwitchDraftsResult2_1 then
				DraftsResult = SwitchDraftsResult1
				DraftsResult2 = SwitchDraftsResult2_1
				t = SwitchDraftsResult3_1
				local UnwindResult = unwind(DraftsResult2)
				table.move(UnwindResult, 1, #UnwindResult, #t + 1, t)
			else
				DraftsResult, DraftsResult2 = drafts()
				t = {}
			end
			if StartingSubtabOfResult then
				showSubtab(DraftsResult2, DraftsResult2.pageStack[1], StartingSubtabOfResult, nil, Cause1)
			end
		else
			t = everyEntry()
			local ViewContainer2 = LookupFunction(false).viewContainers[ResetStackEntry.name]
			local GetResult1 = if ViewContainer2 then p1.get(ViewContainer2) else nil
			local StartingSubtabOfResult1, StartingSubtabOfResult2_1 = startingSubtabOf(ResetStackEntry, Entry[1].routeParameters)
			local Entry1 = nil
			
			if GetResult1 then
				local RouteParameters = Entry[1].routeParameters
				local v11 = nil
				
				if RouteParameters == nil then
					v11 = nil
				else
					local Copy = table.clone(RouteParameters)
					Copy.subtab = nil
					v11 = if next(Copy) == nil then nil else Copy
				end
				Entry1 = createEntry(GetResult1, v11, Cause1)
			else
				Entry1 = createEntry(ResetStackEntry, StartingSubtabOfResult2_1, Cause1)
			end
			DraftsResult2 = newContext("contextual", Entry1)
			DraftsResult = { DraftsResult2 }
			
			if GetResult1 then
				selectSubtab(DraftsResult2, Entry1, ResetStackEntry, Cause1)
			elseif StartingSubtabOfResult1 then
				selectSubtab(DraftsResult2, Entry1, StartingSubtabOfResult1, Cause1)
			end
		end
		for i = 2, #ResetStack do
			local ResetStackEntry1 = ResetStack[i]
			local ViewContainer3 = LookupFunction(false).viewContainers[ResetStackEntry1.name]
			local GetResult2 = if ViewContainer3 then p1.get(ViewContainer3) else nil
			
			if not GetResult2 then
				local StartingSubtabOfResult3, StartingSubtabOfResult2_2 = startingSubtabOf(ResetStackEntry1, Entry[i].routeParameters)
				local PageStack1 = DraftsResult2.pageStack
				local Entry2 = createEntry(ResetStackEntry1, StartingSubtabOfResult2_2, Cause1, nil, nil, DraftsResult2.isWindow)
				selectSubtab(DraftsResult2, Entry2, StartingSubtabOfResult3, Cause1, nil)
				table.insert(PageStack1, Entry2)
				continue
			end
			local PageStack = DraftsResult2.pageStack
			local RouteParameters = Entry[i].routeParameters
			local v12 = nil
			
			if RouteParameters == nil then
				v12 = nil
			else
				local Copy = table.clone(RouteParameters)
				Copy.subtab = nil
				v12 = if next(Copy) == nil then nil else Copy
			end
			local Entry3 = createEntry(GetResult2, v12, Cause1, nil, nil, DraftsResult2.isWindow)
			selectSubtab(DraftsResult2, Entry3, ResetStackEntry1, Cause1, nil)
			table.insert(PageStack, Entry3)
		end
		commit(DraftsResult, DraftsResult2.key, Cause1, t, Frozen2)
		
		return true
	end
	
	local function entryMatches(PageStackEntry, GetResult, Tbl, SubtabStates)
		-- upvalues: LookupFunction (copy), startingSubtabOf (copy), TypedTutilsModule (upval)
		local ViewContainer = LookupFunction(false).viewContainers[GetResult.name]
		local Name = nil
		local StartingSubtabOfResult = nil
		local Tbl1 = nil
		
		if ViewContainer then
			Name = ViewContainer
			
			if Tbl == nil then
				Tbl1 = nil
			else
				local Copy = table.clone(Tbl)
				Copy.subtab = nil
				Tbl1 = if next(Copy) == nil then nil else Copy
			end
			StartingSubtabOfResult = GetResult
		else
			StartingSubtabOfResult, Tbl1 = startingSubtabOf(GetResult, Tbl)
			Name = GetResult.name
		end
		local ShallowEqualResult = false
		
		if PageStackEntry.name == Name then
			if ViewContainer then
				ShallowEqualResult = true
				local v13 = nil
				
				if Tbl1 == nil then
					v13 = nil
				else
					local Copy = table.clone(Tbl1)
					Copy.subtabs = nil
					v13 = if next(Copy) == nil then nil else Copy
				end
				if v13 ~= nil then
					local Copy = table.clone(PageStackEntry.routeParameters)
					local Copy1 = table.clone(Tbl1)
					Copy.subtabs = nil
					Copy1.subtabs = nil
					ShallowEqualResult = TypedTutilsModule.shallowEqual(Copy, Copy1)
				end
			else
				ShallowEqualResult = TypedTutilsModule.shallowEqual(PageStackEntry.routeParameters, Tbl1 or {})
			end
		end
		if not ShallowEqualResult then
			return false, nil
		end
		local SubtabState = SubtabStates[PageStackEntry.key]
		
		if StartingSubtabOfResult and (SubtabState == nil or SubtabState.selected.name ~= StartingSubtabOfResult.name) then
			return true, StartingSubtabOfResult
		else
			return true, nil
		end
	end
	
	local function isPrefixKept(Entry, p14): boolean
		-- upvalues: p1 (copy), LookupFunction (copy), Signal1 (copy), entryMatches (copy)
		local GetResult = p1.get(Entry[1].name)
		local ViewContainer = nil
		repeat
			if GetResult then
				local ViewContainer1 = LookupFunction(false).viewContainers[GetResult.name]
				
				if ViewContainer1 ~= nil and LookupFunction(false).bar[ViewContainer1] ~= nil then
					ViewContainer = LookupFunction(false).viewContainers[GetResult.name]
					break
				end
			end
			ViewContainer = nil
		until true
		local GetResult1 = if ViewContainer then p1.get(ViewContainer) else GetResult
		
		if GetResult1 == nil or LookupFunction(false).bar[GetResult1.name] == nil then
			return false
		end
		local Context = nil
		
		for _, context in Signal1(false).contexts do
			if context.entryType == "global" and context.pageStack[1].name == GetResult1.name then
				Context = context
			end
		end
		if Context == nil then
			return false
		end
		for i = 1, p14 do
			local PageStackEntry = Context.pageStack[i]
			local GetResult2 = p1.get(Entry[i].name)
			
			if PageStackEntry == nil or GetResult2 == nil then
				return false
			end
			local EntryMatchesResult, EntryMatchesResult2 = entryMatches(PageStackEntry, GetResult2, Entry[i].routeParameters, Context.subtabStates)
			
			if not EntryMatchesResult or EntryMatchesResult2 ~= nil and i < p14 then
				return false
			end
		end
		return true
	end
	
	local function navigateToStack(Entry, p15)
		-- upvalues: routesOf (copy), isPrefixKept (copy), LookupFunction (copy), p1 (copy), resetStack (copy), startingSubtabOf (copy), BeforeNavigation (copy), TypedTutilsModule (upval), entryMatches (copy), Signal1 (copy), switchDrafts (copy), dropWaiting (copy), flushDismissed (copy), drafts (copy), withRouteParameters (copy), queuePreload (copy), showSubtab (copy), selectSubtab (copy), createEntry (copy), Frozen2 (upval), Frozen3 (upval), Frozen4 (upval), Frozen5 (upval), commit (copy)
		local P171 = p15 or "navigate"
		local NavigateToStack = routesOf(Entry, "navigateToStack", function(p16)
			-- upvalues: isPrefixKept (upval), Entry (copy)
			return (isPrefixKept(Entry, p16))
		end)
		
		if NavigateToStack == nil then
			return false
		end
		local NavigateToStackEntry = NavigateToStack[1]
		local ViewContainer = LookupFunction(false).viewContainers[NavigateToStackEntry.name]
		local HasBarEntry: boolean = ViewContainer ~= nil and LookupFunction(false).bar[ViewContainer] ~= nil
		local ViewContainer1 = if HasBarEntry then LookupFunction(false).viewContainers[NavigateToStackEntry.name] else nil
		local GetResult = if ViewContainer1 then p1.get(ViewContainer1) else NavigateToStackEntry
		
		if GetResult == nil or LookupFunction(false).bar[GetResult.name] == nil then
			return (resetStack(Entry, P171))
		end
		local NavigateToStackEntry1 = nil
		local RouteParameters = nil
		local v13 = nil
		
		if ViewContainer1 then
			NavigateToStackEntry1 = NavigateToStackEntry
			RouteParameters = Entry[1].routeParameters
		else
			NavigateToStackEntry1, v554 = startingSubtabOf(NavigateToStackEntry, Entry[1].routeParameters)
		end
		if BeforeNavigation then
			BeforeNavigation()
		end
		local function planOf(Context, p16)
			-- upvalues: NavigateToStackEntry1 (ref), RouteParameters (ref), TypedTutilsModule (upval), v13 (ref), NavigateToStack (copy), entryMatches (upval), Entry (copy)
			local PageStackEntry = Context.pageStack[1]
			local SubtabState = Context.subtabStates[PageStackEntry.key]
			local NoSubtabState: boolean = NavigateToStackEntry1 ~= nil and (SubtabState == nil or (SubtabState.selected.name ~= NavigateToStackEntry1.name or RouteParameters ~= nil and not TypedTutilsModule.shallowEqual(SubtabState.selected.routeParameters, RouteParameters)))
			local NoP174 = not p16
			
			if NoP174 then
				NoP174 = false
				
				if v13 ~= nil then
					local ShallowEqualFunction = TypedTutilsModule.shallowEqual
					local RouteParameters1 = PageStackEntry.routeParameters
					local Copy = table.clone(PageStackEntry.routeParameters)
					
					for i, value in v13 do
						Copy[i] = value
					end
					NoP174 = not ShallowEqualFunction(RouteParameters1, Copy)
				end
			end
			local v14 = 1
			local v15 = nil
			
			if not NoSubtabState and not NoP174 then
				local PageStackEntry1 = nil
				local EntryMatchesResult2 = nil
				for i1 = 2, #NavigateToStack do
					PageStackEntry1 = Context.pageStack[i1]
					
					if PageStackEntry1 == nil then break end
					local EntryMatchesResult
					EntryMatchesResult, EntryMatchesResult2 = entryMatches(PageStackEntry1, NavigateToStack[i1], Entry[i1].routeParameters, Context.subtabStates)
					
					if not EntryMatchesResult then break end
					v14 = i1
					
					if not EntryMatchesResult2 then
						continue
					end
					v15 = { entry = PageStackEntry1, subtab = EntryMatchesResult2 }
					break
				end
			end
			return NoSubtabState, NoP174, v14, v15
		end
		
		local Active = Signal1(false).active
		local Inverted = not (Active.entryType == "global" and Active.pageStack[1].name == GetResult.name)
		local t = {}
		local PlanOfResult3 = nil
		local PlanOfResult4 = nil
		local PlanOfResult2 = nil
		local PlanOfResult = nil
		local SwitchDraftsResult1 = nil
		local Context = nil
		
		if Inverted then
			local SwitchDraftsResult, SwitchDraftsResult2, SwitchDraftsResult3 = switchDrafts(GetResult, v13, P171)
			
			if SwitchDraftsResult == nil or SwitchDraftsResult2 == nil then
				return false
			end
			SwitchDraftsResult1 = SwitchDraftsResult
			Context = SwitchDraftsResult2
			t = SwitchDraftsResult3
			PlanOfResult, PlanOfResult2, PlanOfResult3, PlanOfResult4 = planOf(Context, true)
		else
			PlanOfResult, PlanOfResult2, PlanOfResult3, PlanOfResult4 = planOf(Active, false)
			
			if not PlanOfResult and not PlanOfResult2 and PlanOfResult4 == nil and PlanOfResult3 == #Active.pageStack and PlanOfResult3 == #NavigateToStack and #Active.transients == 0 then
				dropWaiting(Active.key)
				flushDismissed()
				
				return true
			end
			SwitchDraftsResult1, Context = drafts()
		end
		local PageStackEntry = Context.pageStack[1]
		local v16 = #Context.pageStack - PlanOfResult3
		
		if v16 > 0 then
			table.move(Context.pageStack, PlanOfResult3 + 1, #Context.pageStack, #t + 1, t)
			Context.pageStack = table.move(Context.pageStack, 1, PlanOfResult3, 1, {})
		end
		local Transients = Context.transients
		Context.transients = {}
		dropWaiting(Context.key)
		table.move(Transients, 1, #Transients, #t + 1, t)
		
		if PlanOfResult2 then
			Context.pageStack[1] = withRouteParameters(PageStackEntry, v13)
			queuePreload(GetResult, Context.pageStack[1], P171)
		end
		local ShowSubtabResult = if PlanOfResult then showSubtab(Context, Context.pageStack[1], NavigateToStackEntry1, RouteParameters, P171) elseif PlanOfResult4 then selectSubtab(Context, PlanOfResult4.entry, PlanOfResult4.subtab, P171) else false
		for i = PlanOfResult3 + 1, #NavigateToStack do
			local NavigateToStackEntry2 = NavigateToStack[i]
			local ViewContainer2 = LookupFunction(false).viewContainers[NavigateToStackEntry2.name]
			local GetResult1 = if ViewContainer2 then p1.get(ViewContainer2) else nil
			
			if not GetResult1 then
				local StartingSubtabOfResult, StartingSubtabOfResult2 = startingSubtabOf(NavigateToStackEntry2, Entry[i].routeParameters)
				local PageStack = Context.pageStack
				local Entry1 = createEntry(NavigateToStackEntry2, StartingSubtabOfResult2, P171, nil, nil, Context.isWindow)
				selectSubtab(Context, Entry1, StartingSubtabOfResult, P171, nil)
				table.insert(PageStack, Entry1)
				continue
			end
			local PageStack = Context.pageStack
			local RouteParameters1 = Entry[i].routeParameters
			local v17 = nil
			
			if RouteParameters1 == nil then
				v17 = nil
			else
				local Copy = table.clone(RouteParameters1)
				Copy.subtab = nil
				v17 = if next(Copy) == nil then nil else Copy
			end
			local Entry2 = createEntry(GetResult1, v17, P171, nil, nil, Context.isWindow)
			selectSubtab(Context, Entry2, NavigateToStackEntry2, P171, nil)
			table.insert(PageStack, Entry2)
		end
		local v18 = #NavigateToStack - PlanOfResult3
		local Frozen = if Inverted or ShowSubtabResult then Frozen2 elseif v18 > 0 then Frozen3 elseif v16 > 0 then Frozen4 elseif #Transients > 0 then Frozen5 else nil
		
		if Frozen == nil and not PlanOfResult2 then
			flushDismissed()
			
			return true
		else
			commit(SwitchDraftsResult1, Context.key, P171, t, Frozen)
			
			return true
		end
	end
	
	local function dropPageTransients(p17)
		-- upvalues: Signal1 (copy), dropWaiting (copy), flushDismissed (copy), drafts (copy), commit (copy), Frozen5 (upval)
		local Active = Signal1(false).active
		
		if #Active.transients == 0 then
			dropWaiting(Active.key)
			flushDismissed()
			
			return
		else
			local DraftsResult, DraftsResult2 = drafts()
			local Transients = DraftsResult2.transients
			DraftsResult2.transients = {}
			dropWaiting(DraftsResult2.key)
			commit(DraftsResult, DraftsResult2.key, p17 or "navigate", Transients, Frozen5)
		end
	end
	
	local function remove(List, p17)
		-- upvalues: drafts (copy), commit (copy), Frozen4 (upval)
		local DraftsResult, DraftsResult2 = drafts()
		local t = {}
		
		for _, value in List do
			t[value] = true
		end
		local PageStack = { DraftsResult2.pageStack[1] }
		local t15 = {}
		
		for i = 2, #DraftsResult2.pageStack do
			local PageStackEntry = DraftsResult2.pageStack[i]
			table.insert(if t[PageStackEntry.key] then t15 else PageStack, PageStackEntry)
		end
		if #t15 > 0 then
			DraftsResult2.pageStack = PageStack
			commit(DraftsResult, DraftsResult2.key, "back", t15, p17 or Frozen4)
		end
	end
	
	local Flag1 = false
	
	v40 = function()
		-- upvalues: Flag1 (ref), Signal1 (copy), t15 (copy), canShowIn (copy), present (copy)
		if Flag1 then return end
		Flag1 = true
		while true do
			local Active = Signal1(false).active
			local Entry = t15[Active.key]
			if Entry == nil or not canShowIn(Active.transients, Entry[1].route.element) then break end
			local Removed = table.remove(Entry, 1)
			
			if #Entry == 0 then
				t15[Active.key] = nil
			end
			present(Removed.route, Removed.routeParameters, Removed.cause, Removed.ticket, true, Removed.entry)
		end
		Flag1 = false
	end
	
	local function closeTicket(Ticket)
		-- upvalues: t15 (copy), disposeEntry (copy), List4 (copy), v40 (ref), flushDismissed (copy), drafts (copy), v2 (ref), commit (copy), Frozen5 (upval)
		if Ticket.isClosed then return end
		Ticket.isClosed = true
		local Key = Ticket.key
		
		if Key == nil then
			for i, value in t15 do
				for i1, value1 in value do
					if value1.ticket == Ticket then
						table.remove(value, i1)
						
						if #value == 0 then
							t15[i] = nil
						end
						if value1.entry then
							disposeEntry(value1.entry)
						end
						local OnDismissed = Ticket.onDismissed
						
						if OnDismissed ~= nil then
							Ticket.onDismissed = nil
							table.insert(List4, { reason = "owner", onDismissed = OnDismissed })
						end
						v40()
						flushDismissed()
						break
					end
				end
			end
			return
		else
			local DraftsResult, DraftsResult2 = drafts()
			
			for _, value2 in DraftsResult do
				for i2, transient in value2.transients do
					if transient.key == Key then
						table.remove(value2.transients, i2)
						v2 = "owner"
						commit(DraftsResult, DraftsResult2.key, "back", { transient }, Frozen5)
						v2 = nil
						flushDismissed()
						break
					end
				end
			end
		end
	end
	
	local function showNextCompanion(Context)
		-- upvalues: Tbl (copy), createEntry (copy)
		local Entry = Tbl[Context.key]
		local Removed = if Entry then table.remove(Entry, 1) else nil
		
		if Entry and #Entry == 0 then
			Tbl[Context.key] = nil
		end
		if Removed == nil then
			Context.companion = nil
			
			return
		else
			local Navigate = createEntry(Removed.route, Removed.routeParameters, "navigate", false)
			Removed.key = Navigate.key
			Context.companion = Navigate
		end
	end
	
	local function presentCompanion(Route, RouteParameters)
		-- upvalues: drafts (copy), Tbl (copy), showNextCompanion (copy), commit (copy), Frozen5 (upval)
		local DraftsResult, DraftsResult2 = drafts()
		local config = {
			key = nil,
			isClosed = false,
			contextKey = DraftsResult2.key,
			route = Route,
			routeParameters = RouteParameters
		}
		local Entry = Tbl[DraftsResult2.key] or {}
		Tbl[DraftsResult2.key] = Entry
		table.insert(Entry, config)
		
		if DraftsResult2.companion == nil then
			showNextCompanion(DraftsResult2)
			commit(DraftsResult, DraftsResult2.key, "navigate", {}, Frozen5)
		end
		return config
	end
	
	local function closeCompanion(Key): boolean
		-- upvalues: drafts (copy), showNextCompanion (copy), commit (copy), Frozen5 (upval)
		local DraftsResult, DraftsResult2 = drafts()
		local Companion = nil
		
		for _, value in DraftsResult do
			Companion = value.companion
			
			if Companion and Companion.key == Key then
				showNextCompanion(value)
				commit(DraftsResult, DraftsResult2.key, "back", { Companion }, Frozen5)
				
				return true
			end
		end
		return false
	end
	
	local function closeCompanionTicket(Value)
		-- upvalues: closeCompanion (copy), Tbl (copy)
		if Value.isClosed then return end
		Value.isClosed = true
		local Key = Value.key
		
		if Key ~= nil then
			closeCompanion(Key)
			
			return
		end
		local Entry = Tbl[Value.contextKey]
		local FoundIndex = if Entry then table.find(Entry, Value) else nil
		
		if Entry and FoundIndex then
			table.remove(Entry, FoundIndex)
			
			if #Entry == 0 then
				Tbl[Value.contextKey] = nil
			end
		end
	end
	
	local Computed = SignalsModule.createComputed(function(p18)
		-- upvalues: Signal1 (copy)
		return Signal1(p18).contexts
	end)
	local Computed1 = SignalsModule.createComputed(function(p18)
		-- upvalues: Signal1 (copy)
		return Signal1(p18).active
	end)
	
	local function isChainShown(List): boolean
		-- upvalues: Computed1 (copy), p1 (copy), entryMatches (copy)
		local ComputedResult = Computed1(false)
		local CountPageStack = #ComputedResult.pageStack
		
		for i, value in List do
			local GetResult = p1.get(value.name)
			local PageStackEntry = ComputedResult.pageStack[CountPageStack - #List + i]
			
			if GetResult == nil or PageStackEntry == nil then
				return false
			end
			local EntryMatchesResult, EntryMatchesResult2 = entryMatches(PageStackEntry, GetResult, value.routeParameters, ComputedResult.subtabStates)
			
			if not EntryMatchesResult or EntryMatchesResult2 ~= nil then
				return false
			end
		end
		return #List > 0
	end
	
	local function canOpenPages(p18): boolean
		-- upvalues: Computed1 (copy), routesOf (copy), entryMatches (copy)
		local ComputedResult = Computed1(false)
		local PageStackEntry = ComputedResult.pageStack[#ComputedResult.pageStack]
		
		return routesOf(p18, "openDeepLink", function(p19, p20, p21)
			-- upvalues: entryMatches (upval), PageStackEntry (copy), ComputedResult (copy)
			return p19 == 1 and entryMatches(PageStackEntry, p20, p21, ComputedResult.subtabStates)
		end) ~= nil
	end
	
	local Computed2 = SignalsModule.createComputed(function(p18)
		-- upvalues: Computed1 (copy)
		return Computed1(p18).pageStack
	end)
	local Computed3 = SignalsModule.createComputed(function(p18)
		-- upvalues: Computed1 (copy)
		return Computed1(p18).transients
	end)
	local Computed4 = SignalsModule.createComputed(function(p18)
		-- upvalues: routedStackOf (upval), Computed1 (copy)
		return routedStackOf(Computed1(p18))
	end, TypedTutilsModule.shallowEqual)
	local Computed5 = SignalsModule.createComputed(function(p18)
		-- upvalues: Signal1 (copy), Keys (copy)
		local SignalResult = Signal1(p18)
		local Active = SignalResult.active
		
		if not Active.isWindow then
			return Active
		end
		local Key = Keys[Active.key]
		
		for _, context in SignalResult.contexts do
			if context.key == Key then
				return context
			end
		end
		return Active
	end)
	local Computed6 = SignalsModule.createComputed(function(p19)
		-- upvalues: routedStackOf (upval), Computed5 (copy)
		return routedStackOf(Computed5(p19))
	end, TypedTutilsModule.shallowEqual)
	local Initial1 = if p3 and p3.initial then p3.initial else StructureFunction(false).initial
	local Context = newContext(if isGlobal(Initial1) then "global" else "contextual", (createRootEntry(p1.get(Initial1), nil, "initial")))
	commit({ Context }, Context.key, "initial", {})
	
	return {
		contexts = Computed,
		activeContext = Computed1,
		pageStack = Computed2,
		routeStack = Computed4,
		baseContext = Computed5,
		baseRouteStack = Computed6,
		isWindowEntry = function(p19): boolean
			-- upvalues: t13 (copy)
			return t13[p19] == true
		end,
		isContainerEntry = function(Text: string): boolean
			-- upvalues: StructureFunction (copy)
			local Match: string? = string.match(Text, "^(.*)%-%d+$")
			
			return Match ~= nil and StructureFunction(false).containers[Match] ~= nil
		end,
		shownSubtabs = function(p19)
			-- upvalues: shownSubtabsOfEntry (copy)
			return (shownSubtabsOfEntry(p19))
		end,
		transients = Computed3,
		lastCause = Initial,
		lastMotion = function()
			-- upvalues: v4 (ref)
			return v4
		end,
		setActiveChangeListener = function(Value)
			-- upvalues: Callback (ref)
			Callback = Value
		end,
		setRetapTarget = function(Key, p19)
			-- upvalues: t7 (copy), t12 (copy)
			if t12[Key] == nil then
				return function() end
			else
				t7[Key] = p19
				
				return function()
					-- upvalues: t7 (copy), Key (copy), p19 (copy)
					if t7[Key] == p19 then
						t7[Key] = nil
					end
				end
			end
		end,
		getRetapTarget = function(p19)
			-- upvalues: t7 (copy)
			return t7[p19]
		end,
		setBackHandler = function(Key, p19)
			-- upvalues: t8 (copy), t12 (copy)
			if t12[Key] == nil then
				return function() end
			else
				t8[Key] = p19
				
				return function()
					-- upvalues: t8 (copy), Key (copy), p19 (copy)
					if t8[Key] == p19 then
						t8[Key] = nil
					end
				end
			end
		end,
		getBackHandler = function(p19)
			-- upvalues: t8 (copy)
			return t8[p19]
		end,
		setDismissHandler = function(Key, p19)
			-- upvalues: t9 (copy), t12 (copy)
			if t12[Key] == nil then
				return function() end
			else
				t9[Key] = p19
				
				return function()
					-- upvalues: t9 (copy), Key (copy), p19 (copy)
					if t9[Key] == p19 then
						t9[Key] = nil
					end
				end
			end
		end,
		getDismissHandler = function(p19)
			-- upvalues: t9 (copy)
			return t9[p19]
		end,
		isRevealReady = function(p19)
			-- upvalues: t10 (copy)
			local Entry = t10[p19]
			
			return Entry == nil or Entry(false)
		end,
		viewModelOf = function(p19)
			-- upvalues: t4 (copy)
			return t4[p19]
		end,
		headerOverrides = function(p19, p20)
			-- upvalues: Signal (copy), t6 (copy)
			Signal(p20)
			
			return table.clone(t6[p19] or {})
		end
	}, {
		navigate = navigate,
		navigateWithoutPreload = function(Route, p19, p20)
			-- upvalues: Flag (ref), navigate (copy), AppShell (upval), AppShellErrorsModule (upval)
			Flag = true
			local Success, Result = pcall(navigate, Route, p19, p20, nil)
			Flag = false
			
			if Success then
				return Result
			else
				AppShell.warning(`navigateWithoutPreload({Route}): {tostring(Result)}`, { route = Route })
				AppShellErrorsModule.report("navigate", tostring(Result), { source = "AppShell.navigate", route = Route })
				
				return false
			end
		end,
		switchSubtab = switchSubtab,
		replace = replace,
		goBack = goBack,
		dismiss = dismiss,
		close = close,
		closeWindow = closeWindow,
		resetTo = resetTo,
		resetStack = resetStack,
		navigateToStack = navigateToStack,
		dropPageTransients = dropPageTransients,
		isChainShown = isChainShown,
		canOpenPages = canOpenPages,
		remove = remove,
		presentQueued = function()
			-- upvalues: v40 (ref)
			v40()
		end,
		presentRequest = function(Route, RouteParameters, OnDismissed, Attach)
			-- upvalues: present (copy), closeTicket (copy)
			local config = {
				key = nil,
				isClosed = false,
				onDismissed = OnDismissed,
				attach = Attach
			}
			present(Route, RouteParameters, "navigate", config)
			
			return function()
				-- upvalues: closeTicket (upval), config (copy)
				closeTicket(config)
			end
		end,
		presentCompanion = function(Route, RouteParameters)
			-- upvalues: presentCompanion (copy), closeCompanionTicket (copy)
			local PresentCompanionResult = presentCompanion(Route, RouteParameters)
			
			return function()
				-- upvalues: closeCompanionTicket (upval), PresentCompanionResult (copy)
				closeCompanionTicket(PresentCompanionResult)
			end
		end,
		closeCompanion = closeCompanion,
		openApp = function(Route, p19, p20)
			-- upvalues: createEntry (copy), runQueuedFor (copy)
			local Navigate = createEntry(Route, p19, "navigate", false, p20)
			runQueuedFor(Navigate.key)
			
			return Navigate
		end,
		closeApp = disposeEntry,
		openDefaultSupport = function(Route)
			-- upvalues: createEntry (copy), runQueuedFor (copy)
			local Navigate = createEntry(Route, nil, "navigate", true)
			runQueuedFor(Navigate.key)
			
			return Navigate
		end,
		bindViewModels = function(p19)
			-- upvalues: v1 (ref), List3 (ref), buildViewModel (copy)
			assert(v1 == nil, "bindViewModels: entry ViewModels are already bound")
			v1 = p19
			local List = List3
			List3 = {}
			
			for _, value in List do
				buildViewModel(value.entry, value.route, p19, false)
			end
		end,
		destroy = function()
			-- upvalues: Tbl1 (copy), t15 (copy), dropWaiting (copy), Tbl (copy), everyEntry (copy), disposeEntry (copy)
			table.clear(Tbl1)
			
			for _, value in t15 do
				for _, value1 in value do
					if value1.ticket then
						value1.ticket.onDismissed = nil
					end
				end
			end
			for i in t15 do
				dropWaiting(i)
			end
			table.clear(Tbl)
			
			for _, value2 in everyEntry() do
				disposeEntry(value2)
			end
		end
	}
end