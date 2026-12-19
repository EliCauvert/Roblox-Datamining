local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local NavigationDrawerAnalyticsModule = require(script.Parent.NavigationDrawerAnalytics)
local CheckRouteParametersModule = require(script.Parent.checkRouteParameters)
local ReportShellErrorModule = require(script.Parent.reportShellError)
local NotificationGamepadModule = require(script.Parent.notificationGamepad)
local TransientRequestsOfModule = require(script.Parent.transientRequestsOf)
local TransientRoutesModule = require(script.Parent.transientRoutes)
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})

local function _(p1: number): number
	return (math.floor(p1 + 0.5))
end

local function countdownsAreEqual(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	return TypedTutilsModule.shallowEqual(p1, p2)
end

local _ = function(p1)
	return {
		title = p1.title,
		isLocalized = p1.isLocalized,
		icon = p1.icon,
		dismissOnNavigate = p1.shouldDismissOnNavigate
	}
end

local _ = function(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	return TypedTutilsModule.shallowEqual({
		title = p1.title,
		isLocalized = p1.isLocalized,
		icon = p1.icon,
		dismissOnNavigate = p1.shouldDismissOnNavigate
	}, {
		title = p2.title,
		isLocalized = p2.isLocalized,
		icon = p2.icon,
		dismissOnNavigate = p2.shouldDismissOnNavigate
	})
end

local _ = function(p1, p2, p3): string
	return if p1 == "snackbar" then "app" elseif p2 == nil then if p3 then "context" else "app" elseif p2 then "app" else "context"
end

return function(p1)
	-- upvalues: SignalsModule (copy), TypedTutilsModule (copy), Frozen (copy), countdownsAreEqual (copy), NotificationGamepadModule (copy), Frozen1 (copy), ReportShellErrorModule (copy), NavigationDrawerAnalyticsModule (copy), CheckRouteParametersModule (copy), TransientRoutesModule (copy), TransientRequestsOfModule (copy)
	local Tbl = {}
	table.freeze(Tbl)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local List = {}
	local SequenceNumber = 0
	
	local function _(p2, p3): boolean
		-- upvalues: TypedTutilsModule (upval), List (copy)
		if TypedTutilsModule.shallowEqual({
			title = p3.title,
			isLocalized = p3.isLocalized,
			icon = p3.icon,
			dismissOnNavigate = p3.shouldDismissOnNavigate
		}, {
			title = p2.title,
			isLocalized = p2.isLocalized,
			icon = p2.icon,
			dismissOnNavigate = p2.shouldDismissOnNavigate
		}) then
			return true
		end
		for _, value in List do
			if TypedTutilsModule.shallowEqual({
				title = value.title,
				isLocalized = value.isLocalized,
				icon = value.icon,
				dismissOnNavigate = value.shouldDismissOnNavigate
			}, {
				title = p2.title,
				isLocalized = p2.isLocalized,
				icon = p2.icon,
				dismissOnNavigate = p2.shouldDismissOnNavigate
			}) then
				return true
			end
		end
		return false
	end
	
	local function showSnackbar(p4)
		-- upvalues: SequenceNumber (ref), Signal (copy), Signal2 (copy), TypedTutilsModule (upval), List (copy)
		local Tbl = {
			title = p4.title,
			isLocalized = p4.isLocalized,
			icon = p4.icon,
			shouldDismissOnNavigate = p4.shouldDismissOnNavigate,
			shouldSlideIn = p4.shouldSlideIn,
			shouldShowCloseAffordance = p4.shouldShowCloseAffordance,
			action = p4.action,
			onDismissed = p4.onDismissed,
			dismissAfterSec = p4.dismissAfterSec,
			sequenceNumber = SequenceNumber
		}
		SequenceNumber += 1
		local SignalResult = Signal(false)
		
		if SignalResult == nil then
			table.freeze(Tbl)
			Signal2(Tbl)
			
			return
		end
		local Flag = nil
		if TypedTutilsModule.shallowEqual({
			title = SignalResult.title,
			isLocalized = SignalResult.isLocalized,
			icon = SignalResult.icon,
			dismissOnNavigate = SignalResult.shouldDismissOnNavigate
		}, {
			title = p4.title,
			isLocalized = p4.isLocalized,
			icon = p4.icon,
			dismissOnNavigate = p4.shouldDismissOnNavigate
		}) then
			Flag = true
		else
			Flag = false
			
			for _, value in List do
				if TypedTutilsModule.shallowEqual({
					title = value.title,
					isLocalized = value.isLocalized,
					icon = value.icon,
					dismissOnNavigate = value.shouldDismissOnNavigate
				}, {
					title = p4.title,
					isLocalized = p4.isLocalized,
					icon = p4.icon,
					dismissOnNavigate = p4.shouldDismissOnNavigate
				}) then
					Flag = true
					break
				end
			end
		end
		if not Flag then
			table.freeze(Tbl)
			table.insert(List, Tbl)
		end
	end
	
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local List1 = {}
	local SequenceNumber1 = 0
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Signal4, Signal2_3 = SignalsModule.createSignal(nil)
	local Signal5, Signal2_4 = SignalsModule.createSignal(false)
	local DelayResult: (() -> ())? = nil
	local DelayResult1: (() -> ())? = nil
	local Signal6, Signal2_5 = SignalsModule.createSignal(Frozen, countdownsAreEqual)
	local Callback: (() -> ())? = nil
	
	local _ = function()
		-- upvalues: Callback (ref)
		if Callback then
			Callback()
			Callback = nil
		end
	end
	
	local _ = function(p5)
		-- upvalues: Callback (ref), p1 (copy), Signal2_5 (copy), Frozen (upval)
		if Callback then
			Callback()
			Callback = nil
		end
		local NowResult = p1.clock.now()
		local Actions = p5.request.actions
		
		local function refresh()
			-- upvalues: Callback (upval), p1 (upval), NowResult (copy), Actions (copy), Signal2_5 (upval), Frozen (upval), refresh (copy)
			Callback = nil
			local NowResultDelta = p1.clock.now() - NowResult
			local Tbl = {}
			local v1 = false
			local v2 = Actions or {}
			for i, value in v2 do
				local CountdownSec = value.countdownSec
				
				if CountdownSec ~= nil then
					local Largest = math.max(0, (math.floor(CountdownSec - NowResultDelta + 0.5)))
					Tbl[i] = Largest
					v1 = v1 or Largest > 0
				end
			end
			Signal2_5(if next(Tbl) == nil then Frozen else table.freeze(Tbl))
			
			if v1 then
				Callback = p1.clock.delay(0.1, refresh)
			end
		end
		
		refresh()
	end
	
	local function currentOf(p6)
		local Copy = table.clone(p6.request)
		Copy.sequenceNumber = p6.sequenceNumber
		
		return table.freeze(Copy)
	end
	
	local _ = function()
		-- upvalues: DelayResult (ref), DelayResult1 (ref), Callback (ref)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		if Callback then
			Callback()
			Callback = nil
		end
	end
	
	local Callback1 = nil
	
	local _ = function()
		-- upvalues: Signal3 (copy), Signal4 (copy), Signal5 (copy)
		return Signal3(false) ~= nil or Signal4(false) ~= nil or Signal5(false)
	end
	
	local _ = function()
		-- upvalues: Signal2_2 (copy), Signal2_3 (copy), Signal2_4 (copy)
		Signal2_2(nil)
		Signal2_3(nil)
		Signal2_4(false)
	end
	
	local function startExpiry(p6)
		-- upvalues: DelayResult1 (ref), Signal3 (copy), Signal4 (copy), Signal5 (copy), p1 (copy), Callback1 (ref)
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		if Signal3(false) == nil and (Signal4(false) == nil and not Signal5(false)) then
			DelayResult1 = p1.clock.delay((p6.request.duration or 4000) / 1000 + 1, function()
				-- upvalues: DelayResult1 (upval), Callback1 (upval), p6 (copy)
				DelayResult1 = nil
				Callback1(p6, "expired")
			end)
			
			return
		end
	end
	
	local _ = function()
		-- upvalues: List1 (copy), DelayResult (ref), p1 (copy), Signal2_2 (copy), Signal2_3 (copy), Signal2_4 (copy), Callback (ref), Signal2_5 (copy), Frozen (upval), Signal2_1 (copy), currentOf (copy), startExpiry (copy)
		local Entry = List1[1]
		
		if Entry ~= nil then
			DelayResult = p1.clock.delay(1, function()
				-- upvalues: DelayResult (upval), Entry (copy), Signal2_2 (upval), Signal2_3 (upval), Signal2_4 (upval), Callback (upval), p1 (upval), Signal2_5 (upval), Frozen (upval), Signal2_1 (upval), currentOf (upval), startExpiry (upval)
				DelayResult = nil
				Entry.isDisplayed = true
				Signal2_2(nil)
				Signal2_3(nil)
				Signal2_4(false)
				
				if Callback then
					Callback()
					Callback = nil
				end
				local NowResult = p1.clock.now()
				local Actions = Entry.request.actions
				
				local function refresh()
					-- upvalues: Callback (upval), p1 (upval), NowResult (copy), Actions (copy), Signal2_5 (upval), Frozen (upval), refresh (copy)
					Callback = nil
					local NowResultDelta = p1.clock.now() - NowResult
					local Tbl = {}
					local v1 = false
					local v2 = Actions or {}
					for i, value in v2 do
						local CountdownSec = value.countdownSec
						
						if CountdownSec ~= nil then
							local Largest = math.max(0, (math.floor(CountdownSec - NowResultDelta + 0.5)))
							Tbl[i] = Largest
							v1 = v1 or Largest > 0
						end
					end
					Signal2_5(if next(Tbl) == nil then Frozen else table.freeze(Tbl))
					
					if v1 then
						Callback = p1.clock.delay(0.1, refresh)
					end
				end
				
				refresh()
				Signal2_1(currentOf(Entry))
				startExpiry(Entry)
				local OnDisplayedFunction: () -> () = Entry.request.onDisplayed
				
				if OnDisplayedFunction then
					OnDisplayedFunction()
				end
			end)
			
			return
		end
	end
	
	Callback1 = function(Value, p6)
		-- upvalues: List1 (copy), DelayResult (ref), DelayResult1 (ref), Callback (ref), Signal2_2 (copy), Signal2_3 (copy), Signal2_4 (copy), Signal2_1 (copy), p1 (copy), Signal2_5 (copy), Frozen (upval), currentOf (copy), startExpiry (copy)
		if Value.isClosed then return end
		Value.isClosed = true
		local FoundIndex: number? = table.find(List1, Value)
		
		if FoundIndex == nil then return end
		table.remove(List1, FoundIndex)
		
		if FoundIndex == 1 then
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			if Callback then
				Callback()
				Callback = nil
			end
			if Value.isDisplayed then
				Signal2_2(nil)
				Signal2_3(nil)
				Signal2_4(false)
				Signal2_1(nil)
			end
			local Entry = List1[1]
			
			if Entry ~= nil then
				DelayResult = p1.clock.delay(1, function()
					-- upvalues: DelayResult (upval), Entry (copy), Signal2_2 (upval), Signal2_3 (upval), Signal2_4 (upval), Callback (upval), p1 (upval), Signal2_5 (upval), Frozen (upval), Signal2_1 (upval), currentOf (upval), startExpiry (upval)
					DelayResult = nil
					Entry.isDisplayed = true
					Signal2_2(nil)
					Signal2_3(nil)
					Signal2_4(false)
					
					if Callback then
						Callback()
						Callback = nil
					end
					local NowResult = p1.clock.now()
					local Actions = Entry.request.actions
					
					local function refresh()
						-- upvalues: Callback (upval), p1 (upval), NowResult (copy), Actions (copy), Signal2_5 (upval), Frozen (upval), refresh (copy)
						Callback = nil
						local NowResultDelta = p1.clock.now() - NowResult
						local Tbl = {}
						local v1 = false
						local v2 = Actions or {}
						for i, value in v2 do
							local CountdownSec = value.countdownSec
							
							if CountdownSec ~= nil then
								local Largest = math.max(0, (math.floor(CountdownSec - NowResultDelta + 0.5)))
								Tbl[i] = Largest
								v1 = v1 or Largest > 0
							end
						end
						Signal2_5(if next(Tbl) == nil then Frozen else table.freeze(Tbl))
						
						if v1 then
							Callback = p1.clock.delay(0.1, refresh)
						end
					end
					
					refresh()
					Signal2_1(currentOf(Entry))
					startExpiry(Entry)
					local OnDisplayedFunction: () -> () = Entry.request.onDisplayed
					
					if OnDisplayedFunction then
						OnDisplayedFunction()
					end
				end)
			end
		end
		local OnDismissedFunction: (any) -> () = Value.request.onDismissed
		
		if Value.isDisplayed and OnDismissedFunction then
			OnDismissedFunction(p6)
		end
	end
	
	local function showNotification(Request)
		-- upvalues: SequenceNumber1 (ref), List1 (copy), DelayResult (ref), p1 (copy), Signal2_2 (copy), Signal2_3 (copy), Signal2_4 (copy), Callback (ref), Signal2_5 (copy), Frozen (upval), Signal2_1 (copy), currentOf (copy), startExpiry (copy), Callback1 (ref)
		local config = {
			isDisplayed = false,
			isClosed = false,
			request = Request,
			sequenceNumber = SequenceNumber1
		}
		SequenceNumber1 += 1
		table.insert(List1, config)
		
		if #List1 == 1 then
			local Entry = List1[1]
			
			if Entry ~= nil then
				DelayResult = p1.clock.delay(1, function()
					-- upvalues: DelayResult (upval), Entry (copy), Signal2_2 (upval), Signal2_3 (upval), Signal2_4 (upval), Callback (upval), p1 (upval), Signal2_5 (upval), Frozen (upval), Signal2_1 (upval), currentOf (upval), startExpiry (upval)
					DelayResult = nil
					Entry.isDisplayed = true
					Signal2_2(nil)
					Signal2_3(nil)
					Signal2_4(false)
					
					if Callback then
						Callback()
						Callback = nil
					end
					local NowResult = p1.clock.now()
					local Actions = Entry.request.actions
					
					local function refresh()
						-- upvalues: Callback (upval), p1 (upval), NowResult (copy), Actions (copy), Signal2_5 (upval), Frozen (upval), refresh (copy)
						Callback = nil
						local NowResultDelta = p1.clock.now() - NowResult
						local Tbl = {}
						local v1 = false
						local v2 = Actions or {}
						for i, value in v2 do
							local CountdownSec = value.countdownSec
							
							if CountdownSec ~= nil then
								local Largest = math.max(0, (math.floor(CountdownSec - NowResultDelta + 0.5)))
								Tbl[i] = Largest
								v1 = v1 or Largest > 0
							end
						end
						Signal2_5(if next(Tbl) == nil then Frozen else table.freeze(Tbl))
						
						if v1 then
							Callback = p1.clock.delay(0.1, refresh)
						end
					end
					
					refresh()
					Signal2_1(currentOf(Entry))
					startExpiry(Entry)
					local OnDisplayedFunction: () -> () = Entry.request.onDisplayed
					
					if OnDisplayedFunction then
						OnDisplayedFunction()
					end
				end)
			end
		end
		return {
			update = function(Request)
				-- upvalues: config (copy), Callback (upval), p1 (upval), Signal2_5 (upval), Frozen (upval), Signal2_1 (upval), currentOf (upval), startExpiry (upval)
				if config.isClosed then return end
				config.request = Request
				
				if config.isDisplayed then
					if Callback then
						Callback()
						Callback = nil
					end
					local NowResult = p1.clock.now()
					local Actions = config.request.actions
					
					local function refresh()
						-- upvalues: Callback (upval), p1 (upval), NowResult (copy), Actions (copy), Signal2_5 (upval), Frozen (upval), refresh (copy)
						Callback = nil
						local NowResultDelta = p1.clock.now() - NowResult
						local Tbl = {}
						local v1 = false
						local v2 = Actions or {}
						for i, value in v2 do
							local CountdownSec = value.countdownSec
							
							if CountdownSec ~= nil then
								local Largest = math.max(0, (math.floor(CountdownSec - NowResultDelta + 0.5)))
								Tbl[i] = Largest
								v1 = v1 or Largest > 0
							end
						end
						Signal2_5(if next(Tbl) == nil then Frozen else table.freeze(Tbl))
						
						if v1 then
							Callback = p1.clock.delay(0.1, refresh)
						end
					end
					
					refresh()
					Signal2_1(currentOf(config))
					startExpiry(config)
				end
			end,
			dismiss = function()
				-- upvalues: Callback1 (upval), config (copy)
				Callback1(config, "owner")
			end
		}
	end
	
	local function dismissCurrentNotification(p7)
		-- upvalues: List1 (copy), Callback1 (ref)
		local Entry = List1[1]
		
		if Entry == nil or not Entry.isDisplayed then return end
		if p7 ~= "user" or Entry.request.isDismissable ~= false then
			Callback1(Entry, p7)
			
			return
		end
	end
	
	local _ = function()
		-- upvalues: List1 (copy)
		local Entry = List1[1]
		
		return if Entry == nil or not Entry.isDisplayed then nil else Entry
	end
	
	local _ = function(Callback: () -> ())
		-- upvalues: List1 (copy), Signal3 (copy), Signal4 (copy), Signal5 (copy), DelayResult1 (ref), startExpiry (copy)
		local Entry = List1[1]
		local Entry1 = if Entry == nil or not Entry.isDisplayed then nil else Entry
		
		if Entry1 == nil then return end
		local HasSignalResult = Signal3(false) ~= nil or Signal4(false) ~= nil or Signal5(false)
		Callback()
		local HasSignalResult1 = Signal3(false) ~= nil or (Signal4(false) ~= nil or Signal5(false))
		
		if HasSignalResult1 == HasSignalResult then return end
		if not HasSignalResult1 then
			startExpiry(Entry1)
		elseif DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
			
			return
		end
	end
	
	local function setNotificationPaused(p7)
		-- upvalues: List1 (copy), Signal2_2 (copy), Signal3 (copy), Signal4 (copy), Signal5 (copy), DelayResult1 (ref), startExpiry (copy)
		local Entry = List1[1]
		local Entry1 = if Entry == nil or not Entry.isDisplayed then nil else Entry
		
		local function _()
			-- upvalues: Signal2_2 (upval), p7 (copy), Entry1 (copy)
			Signal2_2(if p7 and Entry1 then Entry1.sequenceNumber else nil)
		end
		
		local Entry2 = List1[1]
		local Entry21 = if Entry2 == nil or not Entry2.isDisplayed then nil else Entry2
		
		if Entry21 == nil then return end
		local HasSignalResult = Signal3(false) ~= nil or Signal4(false) ~= nil or Signal5(false)
		Signal2_2(if p7 and Entry1 then Entry1.sequenceNumber else nil)
		local HasSignalResult1 = Signal3(false) ~= nil or (Signal4(false) ~= nil or Signal5(false))
		
		if HasSignalResult1 == HasSignalResult then return end
		if not HasSignalResult1 then
			startExpiry(Entry21)
		elseif DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
			
			return
		end
	end
	
	local Computed = SignalsModule.createComputed(function(p7): boolean
		-- upvalues: Signal1 (copy), Signal3 (copy)
		local SignalResult = Signal1(p7)
		
		return SignalResult ~= nil and Signal3(p7) == SignalResult.sequenceNumber
	end)
	
	local function setNotificationHeldSince(p7)
		-- upvalues: Signal2_3 (copy), List1 (copy), Signal3 (copy), Signal4 (copy), Signal5 (copy), DelayResult1 (ref), startExpiry (copy)
		local function _()
			-- upvalues: Signal2_3 (upval), p7 (copy)
			Signal2_3(p7)
		end
		
		local Entry = List1[1]
		local Entry1 = if Entry == nil or not Entry.isDisplayed then nil else Entry
		
		if Entry1 == nil then return end
		local HasSignalResult = Signal3(false) ~= nil or Signal4(false) ~= nil or Signal5(false)
		Signal2_3(p7)
		local HasSignalResult1 = Signal3(false) ~= nil or (Signal4(false) ~= nil or Signal5(false))
		
		if HasSignalResult1 == HasSignalResult then return end
		if not HasSignalResult1 then
			startExpiry(Entry1)
		elseif DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
			
			return
		end
	end
	
	local function setNotificationFocused(p7)
		-- upvalues: Signal2_4 (copy), List1 (copy), Signal3 (copy), Signal4 (copy), Signal5 (copy), DelayResult1 (ref), startExpiry (copy)
		local function _()
			-- upvalues: Signal2_4 (upval), p7 (copy)
			Signal2_4(p7)
		end
		
		local Entry = List1[1]
		local Entry1 = if Entry == nil or not Entry.isDisplayed then nil else Entry
		
		if Entry1 == nil then return end
		local HasSignalResult = Signal3(false) ~= nil or Signal4(false) ~= nil or Signal5(false)
		Signal2_4(p7)
		local HasSignalResult1 = Signal3(false) ~= nil or (Signal4(false) ~= nil or Signal5(false))
		
		if HasSignalResult1 == HasSignalResult then return end
		if not HasSignalResult1 then
			startExpiry(Entry1)
		elseif DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
			
			return
		end
	end
	
	local function notificationHoldProgress()
		-- upvalues: Signal4 (copy), NotificationGamepadModule (upval), p1 (copy)
		local SignalResult = Signal4(false)
		
		return if SignalResult == nil then 0 else NotificationGamepadModule.progress(p1.clock.now() - SignalResult)
	end
	
	local v1 = nil
	local v2 = nil
	local List2 = {}
	local Signal7, Signal2_6 = SignalsModule.createSignal(Frozen1)
	local Count = 0
	local v3 = nil
	local t = {}
	
	local function notifyDismissed(Key, p7)
		-- upvalues: t (copy), ReportShellErrorModule (upval)
		local Entry = t[Key]
		
		if Entry == nil then return end
		t[Key] = nil
		local Success, Result = pcall(Entry, p7)
		
		if not Success then
			ReportShellErrorModule(Result, {
				source = "AppShell",
				handler = "onDismissed",
				route = Key.route.name
			})
		end
	end
	
	local function publish()
		-- upvalues: v1 (ref), v2 (ref), Signal2_6 (copy), Frozen1 (upval)
		local List = {}
		
		if v1 then
			table.insert(List, v1)
		end
		if v2 then
			table.insert(List, v2)
		end
		Signal2_6(if #List == 0 then Frozen1 else table.freeze(List))
	end
	
	local _ = function(p7): boolean
		-- upvalues: v2 (ref), v1 (ref)
		return if p7.element == "dialog" then v2 == nil else v1 == nil and v2 == nil
	end
	
	local _ = function(p7)
		-- upvalues: v1 (ref), v2 (ref)
		if p7.element == "sheet" then
			v1 = p7
			
			return
		else
			v2 = p7
		end
	end
	
	local function drain()
		-- upvalues: List2 (ref), v2 (ref), v1 (ref)
		while List2[1] ~= nil and (if List2[1].element == "dialog" then v2 == nil else v1 == nil and v2 == nil) do
			local Removed = table.remove(List2, 1)
			
			if Removed.element == "sheet" then
				v1 = Removed
			else
				v2 = Removed
			end
		end
	end
	
	local function remove(Value, p7)
		-- upvalues: v1 (ref), v2 (ref), List2 (ref), drain (copy), publish (copy), notifyDismissed (copy)
		if v1 == Value then
			v1 = nil
		elseif v2 == Value then
			v2 = nil
		else
			local FoundIndex: number? = table.find(List2, Value)
			
			if FoundIndex == nil then return end
			table.remove(List2, FoundIndex)
		end
		drain()
		publish()
		notifyDismissed(Value, p7)
	end
	
	local function showInApp(Element, Route, RouteParameters, IsDismissible, SequenceNumber, p7, Attach)
		-- upvalues: remove (copy), t (copy), List2 (ref), v2 (ref), v1 (ref), publish (copy)
		local Frozen = nil
		
		local function close()
			-- upvalues: remove (upval), Frozen (ref)
			remove(Frozen, "owner")
		end
		
		Frozen = table.freeze({
			element = Element,
			route = Route,
			routeParameters = RouteParameters,
			attach = Attach,
			isDismissible = IsDismissible,
			sequenceNumber = SequenceNumber,
			close = close
		})
		
		if p7 then
			t[Frozen] = p7
		end
		if #List2 > 0 or not (if Frozen.element == "dialog" then v2 == nil else v1 == nil and v2 == nil) then
			table.insert(List2, Frozen)
			
			return close
		end
		local Frozen1 = Frozen
		
		if Frozen1.element == "sheet" then
			v1 = Frozen1
		else
			v2 = Frozen1
		end
		publish()
		
		return close
	end
	
	local function noop() end
	
	local Signal8, Signal2_7 = SignalsModule.createSignal(nil)
	local List3 = {}
	local Count1 = 0
	
	local function showCompanion(Route, Tbl1)
		-- upvalues: Count1 (ref), v3 (ref), ReportShellErrorModule (upval), noop (copy), Tbl (copy), Signal8 (copy), Signal2_7 (copy), List3 (copy)
		local SequenceNumber: number = Count1
		Count1 += 1
		local v4 = v3
		
		if v4 == nil then
			ReportShellErrorModule(`showCompanion: no app shell on this host for {Route}`, { source = "AppShell", route = Route })
			
			return noop
		end
		local Transient = v4.registry.getTransient(Route)
		
		if Transient == nil or Transient.element ~= "companion" then
			ReportShellErrorModule(`showCompanion: {Route} is not a transient companion route`, { source = "AppShell", route = Route })
			
			return noop
		end
		if Transient.options.isAppWide ~= true then
			return v4.presentCompanion(Transient, if Tbl1 == nil then Tbl else table.freeze(table.clone(Tbl1)))
		end
		local Value = nil
		
		local function close()
			-- upvalues: Signal8 (upval), Value (ref), Signal2_7 (upval), List3 (upval)
			if Signal8(false) == Value then
				Signal2_7(table.remove(List3, 1))
				
				return
			end
			local FoundIndex: number? = table.find(List3, Value)
			
			if FoundIndex ~= nil then
				table.remove(List3, FoundIndex)
			end
		end
		
		Value = table.freeze({
			element = "companion",
			isDismissible = true,
			route = Transient,
			routeParameters = table.freeze(table.clone(Tbl1 or {})),
			sequenceNumber = SequenceNumber,
			close = close
		})
		
		if Signal8(false) == nil then
			Signal2_7(Value)
		else
			table.insert(List3, Value)
		end
		return close
	end
	
	local Signal9, Signal2_8 = SignalsModule.createSignal(nil)
	local Signal10, Signal2_9 = SignalsModule.createSignal(false)
	local Signal11, Signal2_10 = SignalsModule.createSignal(false)
	local SequenceNumber2 = 0
	local DelayResult2: (() -> ())? = nil
	
	local _ = function()
		-- upvalues: DelayResult2 (ref)
		if DelayResult2 then
			DelayResult2()
			DelayResult2 = nil
		end
	end
	
	local function closeDrawer()
		-- upvalues: Signal10 (copy), Signal2_9 (copy), Signal2_10 (copy), DelayResult2 (ref), p1 (copy), Signal2_8 (copy)
		if not Signal10(false) then return end
		Signal2_9(false)
		Signal2_10(true)
		
		if DelayResult2 then
			DelayResult2()
			DelayResult2 = nil
		end
		DelayResult2 = p1.clock.delay(0.3, function()
			-- upvalues: DelayResult2 (upval), Signal2_10 (upval), Signal2_8 (upval)
			DelayResult2 = nil
			Signal2_10(false)
			Signal2_8(nil)
		end)
	end
	
	local function request(Element, Route, Tbl1, IsAppWide, OnDismissed, AttachResult)
		-- upvalues: Count (ref), v3 (ref), ReportShellErrorModule (upval), noop (copy), CheckRouteParametersModule (upval), Tbl (copy), TransientRoutesModule (upval), showInApp (copy)
		local SequenceNumber: number = Count
		Count += 1
		local v5 = v3
		local Transient = if v5 then v5.registry.getTransient(Route, Element) else nil
		
		if v5 == nil then
			ReportShellErrorModule(`show{Element}: no app shell on this host for {Route}`, { source = "AppShell", route = Route })
			
			return noop
		elseif Transient == nil or Transient.element ~= Element then
			ReportShellErrorModule(`show{Element}: {Route} is not a page or a transient {if Element == "dialog" then "Dialog" else "Sheet"} route`, { source = "AppShell", route = Route })
			
			return noop
		else
			local NavigationStructure = v5.navigationStructure
			local Route1 = NavigationStructure.structure(false).routes[Route]
			
			if v5.registry.getTransient(Route) == nil and (NavigationStructure.lookup(false).bar[Route] ~= nil or Route1 ~= nil and Route1.contextual == true) then
				ReportShellErrorModule(`show{Element}: {Route} is a bar entry or a contextual route, not shown as a {Element}`, { source = "AppShell", route = Route })
				
				return noop
			end
			local CheckRouteParametersModuleResult = CheckRouteParametersModule(Transient.options.parameters, Tbl1)
			
			if CheckRouteParametersModuleResult then
				ReportShellErrorModule(`show{Element}: {Route}: {CheckRouteParametersModuleResult}`, { source = "AppShell", route = Route })
				
				return noop
			else
				local Tbl2 = if Tbl1 == nil then Tbl else table.freeze(table.clone(Tbl1))
				local IsAppWide1 = if IsAppWide == nil then Transient.options.isAppWide else IsAppWide
				local IsDismissible = TransientRoutesModule.isDismissible(Transient, Tbl2)
				local App: string = if Element == "snackbar" then "app" elseif IsAppWide1 == nil then if IsDismissible then "context" else "app" elseif IsAppWide1 then "app" else "context"
				
				return if App == "app" then showInApp(Element, Transient, Tbl2, IsDismissible, SequenceNumber, OnDismissed, AttachResult) else v5.presentInContext(Transient, Tbl2, OnDismissed, AttachResult)
			end
		end
	end
	
	local config = {
		showSnackbar = showSnackbar,
		showDialog = function(p7)
			-- upvalues: request (copy), TransientRoutesModule (upval)
			return if p7.route == nil then request("dialog", TransientRoutesModule.DATA_DIALOG, p7, p7.isAppWide, p7.onDismissed) else request("dialog", p7.route, p7.routeParameters, p7.isAppWide, p7.onDismissed)
		end,
		showSheet = function(Route, p7, p8)
			-- upvalues: request (copy)
			return request("sheet", Route, p7, if p8 then p8.isAppWide else nil, if p8 then p8.onDismissed else nil, nil)
		end,
		showDialogRoute = function(p7, p8, p9, p10)
			-- upvalues: request (copy)
			return request("dialog", p7.route, p8, if p9 then p9.isAppWide else nil, if p9 then p9.onDismissed else nil, p7.attach(p10))
		end,
		showSheetRoute = function(p7, p8, p9, p10)
			-- upvalues: request (copy)
			return request("sheet", p7.route, p8, if p9 then p9.isAppWide else nil, if p9 then p9.onDismissed else nil, p7.attach(p10))
		end,
		currentSnackbar = Signal,
		showNotification = showNotification,
		currentNotification = Signal1,
		dismissCurrentNotification = dismissCurrentNotification,
		setNotificationPaused = setNotificationPaused,
		notificationHovered = Computed,
		notificationHeldSince = Signal4,
		setNotificationHeldSince = setNotificationHeldSince,
		notificationFocused = Signal5,
		setNotificationFocused = setNotificationFocused,
		notificationHoldProgress = notificationHoldProgress,
		notificationCountdowns = Signal6,
		removeCurrentSnackbar = function()
			-- upvalues: Signal2 (copy), List (copy)
			Signal2(table.remove(List, 1))
		end,
		appLayer = Signal7,
		showCompanion = showCompanion,
		appCompanion = Signal8,
		showDrawer = function(p7)
			-- upvalues: Signal10 (copy), v3 (ref), ReportShellErrorModule (upval), Signal9 (copy), SequenceNumber2 (ref), closeDrawer (copy), Signal2_8 (copy), DelayResult2 (ref), Signal2_10 (copy), Signal2_9 (copy), NavigationDrawerAnalyticsModule (upval)
			if Signal10(false) then return end
			local v6 = v3
			local Drawer = if v6 then v6.registry.drawer else nil
			
			if v6 == nil or Drawer == nil then
				ReportShellErrorModule("showDrawer: no drawer route on this host's app shell", { source = "AppShell" })
				
				return
			end
			v6.closeWindow()
			
			if Signal9(false) == nil then
				local config = {
					element = "drawer",
					isDismissible = true,
					route = Drawer,
					routeParameters = table.freeze({}),
					sequenceNumber = SequenceNumber2,
					close = closeDrawer
				}
				SequenceNumber2 += 1
				Signal2_8(table.freeze(config))
			end
			if DelayResult2 then
				DelayResult2()
				DelayResult2 = nil
			end
			Signal2_10(false)
			Signal2_9(true)
			NavigationDrawerAnalyticsModule.logOpen(p7)
		end,
		closeDrawer = closeDrawer,
		closeDrawerByUser = function(p7)
			-- upvalues: Signal10 (copy), NavigationDrawerAnalyticsModule (upval), closeDrawer (copy)
			if Signal10(false) then
				NavigationDrawerAnalyticsModule.logClose(p7)
				closeDrawer()
				
				return
			end
		end,
		drawer = Signal9,
		drawerOpen = Signal10,
		drawerClosing = Signal11,
		closeByUser = function(p7)
			-- upvalues: remove (copy)
			if p7.isDismissible then
				remove(p7, "user")
			end
		end,
		closeAppNonGates = function()
			-- upvalues: closeDrawer (copy), List2 (ref), Signal7 (copy), remove (copy), drain (copy), publish (copy), notifyDismissed (copy)
			closeDrawer()
			local t = {}
			local t1 = {}
			
			for _, value in List2 do
				table.insert(if value.isDismissible then t1 else t, value)
			end
			List2 = t
			
			for _, value1 in Signal7(false) do
				if value1.isDismissible then
					remove(value1, "deepLink")
				end
			end
			drain()
			publish()
			
			for _, value2 in t1 do
				notifyDismissed(value2, "deepLink")
			end
		end,
		bindShell = function(p7)
			-- upvalues: v3 (ref)
			v3 = p7
			
			return function()
				-- upvalues: v3 (upval), p7 (copy)
				if v3 == p7 then
					v3 = nil
				end
			end
		end
	}
	TransientRequestsOfModule.register(p1, config)
	
	return config
end