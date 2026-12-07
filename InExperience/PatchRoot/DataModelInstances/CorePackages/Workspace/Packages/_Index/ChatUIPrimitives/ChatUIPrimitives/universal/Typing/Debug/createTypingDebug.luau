local Players = game:GetService("Players")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local SignalsModule = require(ChatUIPrimitives.Parent.Signals)
local ComputeNameColorModule = require(ChatUIPrimitives.Utils.computeNameColor)
local ConstantsModule = require(script.Parent.Parent.Constants)
local _ = require(script.Parent.Parent.TypingTypes)
local DefaultClockModule = require(script.Parent.Parent.defaultClock)
local CreateLayoutTracerModule = require(script.Parent.createLayoutTracer)
local _ = require(script.Parent.Parent.displayedTypers)
local BuildFakeTypersModule = require(script.Parent.buildFakeTypers)
local ParseTypingCommandModule = require(script.Parent.parseTypingCommand)
local config = {
	includeSelf = false,
	reducedMotion = nil,
	slot = "footer",
	gap = 0,
	stabilize = true,
	holdSeconds = nil,
	collapseMs = nil,
	expandMs = nil,
	minTransitionMs = nil
}

local function getOtherPlayers()
	-- upvalues: Players (copy)
	local List = {}
	
	for _, player in Players:GetPlayers() do
		if player ~= Players.LocalPlayer then
			table.insert(List, { userId = player.UserId, displayName = player.DisplayName })
		end
	end
	table.sort(List, function(A, B): boolean
		return A.userId < B.userId
	end)
	
	return List
end

local function formatFields(List): string
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	local Buffer = table.create(#List1)
	
	for _, value in List1 do
		table.insert(Buffer, `{value}={tostring(List[value])}`)
	end
	return table.concat(Buffer, " ")
end

local function formatUserIds(List): string
	local Buffer = table.create(#List)
	
	for _, value in List do
		table.insert(Buffer, (tostring(value)))
	end
	return `[{table.concat(Buffer, ",")}]`
end

local function _(p1): string
	return if p1 == 1 then "1 typer" else `{p1} typers`
end

local _ = function(p1)
	return if typeof(p1) == "Instance" then p1.Name else tostring(p1)
end

local function noop(...) end

return function(p1)
	-- upvalues: DefaultClockModule (copy), getOtherPlayers (copy), SignalsModule (copy), config (copy), ConstantsModule (copy), CreateLayoutTracerModule (copy), formatFields (copy), formatUserIds (copy), ComputeNameColorModule (copy), BuildFakeTypersModule (copy), ParseTypingCommandModule (copy), noop (copy)
	local IsLoggingEnabled = p1.isLoggingEnabled
	local IsCommandsEnabled = p1.isCommandsEnabled
	local Clock = p1.clock or DefaultClockModule
	local Print1 = p1.print or print
	local Warn1 = p1.warn or warn
	local GetPlayers = p1.getPlayers or getOtherPlayers
	local Signal, Signal2 = SignalsModule.createSignal(config)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Signal (copy)
		return Signal(p2).stabilize
	end)
	
	local function getHoldSeconds()
		-- upvalues: Signal (copy), ConstantsModule (upval)
		return Signal(false).holdSeconds or ConstantsModule.HOLD_SECONDS
	end
	
	local function getCollapseSeconds()
		-- upvalues: Signal (copy), ConstantsModule (upval)
		local CollapseMs: number = Signal(false).collapseMs
		
		return if CollapseMs then CollapseMs / 1000 else ConstantsModule.COLLAPSE_SECONDS
	end
	
	local function getExpandSeconds()
		-- upvalues: Signal (copy), ConstantsModule (upval)
		local ExpandMs: number = Signal(false).expandMs
		
		return if ExpandMs then ExpandMs / 1000 else ConstantsModule.EXPAND_SECONDS
	end
	
	local function getMinTransitionSeconds()
		-- upvalues: Signal (copy), ConstantsModule (upval)
		local MinTransitionMs: number = Signal(false).minTransitionMs
		
		return if MinTransitionMs then MinTransitionMs / 1000 else ConstantsModule.MIN_TRANSITION_SECONDS
	end
	
	local Signal1, Signal2_1 = SignalsModule.createSignal({ fakes = {}, selfTypingSince = {} })
	local t = {}
	local t1 = {}
	local NowResults = {}
	local t2 = {}
	local v1 = nil
	local List = {}
	local LayoutTracerModule = CreateLayoutTracerModule({ print = Print1, now = Clock.now })
	local v2 = nil
	
	local function _(Callback: (any) -> ())
		-- upvalues: Signal (copy), Signal2 (copy)
		local Copy = table.clone(Signal(false))
		Callback(Copy)
		Signal2(Copy)
	end
	
	local function updateOverlay(Callback: (any) -> ())
		-- upvalues: Signal1 (copy), Signal2_1 (copy)
		local SignalResult = Signal1(false)
		local config = {
			fakes = table.clone(SignalResult.fakes),
			selfTypingSince = table.clone(SignalResult.selfTypingSince)
		}
		Callback(config)
		Signal2_1(config)
	end
	
	local _ = function(p2, HasSelfTypingSinceEntry)
		-- upvalues: Signal1 (copy), updateOverlay (copy), Clock (copy)
		if HasSelfTypingSinceEntry ~= (Signal1(false).selfTypingSince[p2] ~= nil) then
			updateOverlay(function(p3)
				-- upvalues: p2 (copy), HasSelfTypingSinceEntry (copy), Clock (upval)
				p3.selfTypingSince[p2] = if HasSelfTypingSinceEntry then Clock.now() else nil
			end)
			
			return
		end
	end
	
	local _ = function(Tbl, Key)
		local Copy = table.clone(Tbl)
		Copy[Key] = nil
		
		return Copy
	end
	
	local function setFakes(Channel, BuildResult)
		-- upvalues: Clock (copy), t (copy), ComputeNameColorModule (upval), updateOverlay (copy)
		local t3 = {}
		local NowResult = Clock.now()
		
		for Order, value in BuildResult do
			if not value.isReal then
				t[value.userId] = {
					displayName = value.displayName,
					nameColor = ComputeNameColorModule(value.displayName)
				}
			end
			t3[value.userId] = { startedAt = NowResult + Order * 0.001, order = Order }
		end
		updateOverlay(function(p2)
			-- upvalues: Channel (copy), t3 (copy)
			p2.fakes[Channel] = if next(t3) then t3 else nil
		end)
	end
	
	local function describeTypers(Entry): string
		local Buffer = table.create(#Entry)
		
		for _, value in Entry do
			table.insert(Buffer, if #value.displayName > 24 then `{string.sub(value.displayName, 1, 21)}...` else value.displayName)
		end
		local CountEntry = #Entry
		
		return `{if CountEntry == 1 then "1 typer" else `{CountEntry} typers`} ({if #Entry > 0 and Entry[1].isReal then "real players" else "fake names"}): {table.concat(Buffer, ", ")}`
	end
	
	local function describeState(p2)
		-- upvalues: Signal (copy), ConstantsModule (upval), Clock (copy), t (copy), formatUserIds (upval)
		local Store = p2.getStore()
		local SignalResult = Signal(false)
		local Slot = SignalResult.slot
		local Gap = SignalResult.gap
		local HoldSeconds = Signal(false).holdSeconds or ConstantsModule.HOLD_SECONDS
		local CollapseMs: number = Signal(false).collapseMs
		local ExpandMs: number = Signal(false).expandMs
		local MinTransitionMs: number = Signal(false).minTransitionMs
		local List = {
			`settings self={if SignalResult.includeSelf then "on" else "off"} motion={if SignalResult.reducedMotion == nil then "default" elseif SignalResult.reducedMotion then "reduced" else "normal"} slot={Slot} gap={Gap} stabilize={if SignalResult.stabilize then "on" else "off"} hold={HoldSeconds}s collapse={(if CollapseMs then CollapseMs / 1000 else ConstantsModule.COLLAPSE_SECONDS) * 1000}ms expand={(if ExpandMs then ExpandMs / 1000 else ConstantsModule.EXPAND_SECONDS) * 1000}ms mintransition={(if MinTransitionMs then MinTransitionMs / 1000 else ConstantsModule.MIN_TRANSITION_SECONDS) * 1000}ms`
		}
		local NowResult = Clock.now()
		
		for i, value in Store.getTypers(false) do
			local List1 = {}
			
			for i1, value1 in value do
				table.insert(List1, `{i1}({if t[i1] then "fake" elseif i1 == Store.localUserId then "self" else "real"},{string.format("%.1f", NowResult - value1.startedAt)}s)`)
			end
			table.sort(List1)
			table.insert(List, `channel {if typeof(i) == "Instance" then i.Name else tostring(i)} typers={table.concat(List1, " ")} displayed={formatUserIds(Store.displayedTypers(i)(false))}`)
		end
		if #List == 1 then
			table.insert(List, "store has no typers")
		end
		return List
	end
	
	local _ = function()
		-- upvalues: v2 (ref)
		local v3 = v2
		
		if v3 == nil then
			return nil
		else
			v2 = nil
			v3.cancel()
			
			return v3.channel
		end
	end
	
	local function startFlicker(Channel, IntervalMs: number, Count)
		-- upvalues: v2 (ref), BuildFakeTypersModule (upval), GetPlayers (copy), setFakes (copy), Clock (copy)
		local v3 = v2
		
		if v3 ~= nil then
			v2 = nil
			v3.cancel()
			local _ = v3.channel
		end
		local BuildResult = BuildFakeTypersModule.build(Count, GetPlayers())
		local Inverted = true
		setFakes(Channel, BuildResult)
		local config = {
			channel = Channel,
			cancel = function() end
		}
		v2 = config
		
		local function tick()
			-- upvalues: v2 (upval), config (copy), Inverted (ref), setFakes (upval), Channel (copy), BuildResult (copy), Clock (upval), IntervalMs (copy), tick (copy)
			if v2 == config then
				Inverted = not Inverted
				setFakes(Channel, if Inverted then BuildResult else {})
				config.cancel = Clock.delay(IntervalMs / 1000, tick)
				
				return
			end
		end
		
		config.cancel = Clock.delay(IntervalMs / 1000, tick)
	end
	
	local function run(p3, p4)
		-- upvalues: v2 (ref), BuildFakeTypersModule (upval), GetPlayers (copy), setFakes (copy), describeTypers (copy), ParseTypingCommandModule (upval), startFlicker (copy), Signal (copy), Signal2 (copy), LayoutTracerModule (copy), updateOverlay (copy), config (upval), describeState (copy)
		local Kind = p3.kind
		
		if Kind == "help" then
			return {
				summary = "usage printed to the console (F9)",
				details = { p3.message or "" }
			}
		end
		if Kind == "error" then
			return { isError = true, summary = p3.message or "" }
		end
		if Kind == "fake" or Kind == "fakeUnknown" then
			local Channel = p4.channel
			
			if Channel == nil then
				return {
					summary = "no current channel to add typers to",
					isError = true
				}
			end
			local v3 = v2
			
			if v3 ~= nil then
				v2 = nil
				v3.cancel()
				local _ = v3.channel
			end
			local List = if Kind == "fakeUnknown" then { BuildFakeTypersModule.buildUnknown() } else BuildFakeTypersModule.build(p3.count or 0, GetPlayers())
			setFakes(Channel, List)
			
			if #List == 0 then
				return {
					summary = "fake typers cleared",
					details = {
						`cleared fake typers in {if typeof(Channel) == "Instance" then Channel.Name else tostring(Channel)}`
					}
				}
			else
				local CountList = #List
				
				return {
					summary = `{if CountList == 1 then "1 typer" else `{CountList} typers`} added`,
					details = {
						`{if typeof(Channel) == "Instance" then Channel.Name else tostring(Channel)}: {describeTypers(List)}`
					}
				}
			end
		elseif Kind == "flicker" then
			local Channel = p4.channel
			
			if Channel == nil then
				return {
					summary = "no current channel to flicker in",
					isError = true
				}
			else
				local IntervalMs = p3.intervalMs or ParseTypingCommandModule.MIN_FLICKER_MS
				local Count = p3.count or 1
				startFlicker(Channel, IntervalMs, Count)
				
				return {
					summary = `flicker {IntervalMs}ms, {if Count == 1 then "1 typer" else `{Count} typers`}`,
					details = {
						`flicker channel={if typeof(Channel) == "Instance" then Channel.Name else tostring(Channel)} intervalMs={IntervalMs} typers={Count}`
					}
				}
			end
		elseif Kind == "flickerOff" then
			local v4 = v2
			local Channel = nil
			
			if v4 == nil then
				Channel = nil
			else
				v2 = nil
				v4.cancel()
				Channel = v4.channel
			end
			if Channel == nil then
				return { summary = "flicker is not running" }
			else
				setFakes(Channel, {})
				
				return { summary = "flicker off" }
			end
		else
			if Kind == "self" then
				local function _(p5)
					-- upvalues: p3 (copy)
					p5.includeSelf = p3.enabled == true
				end
				
				local Copy = table.clone(Signal(false))
				Copy.includeSelf = p3.enabled == true
				Signal2(Copy)
				
				return {
					summary = `self typing {if p3.enabled then "on" else "off"}`
				}
			end
			if Kind == "motion" then
				local _ = function(p5)
					-- upvalues: p3 (copy)
					p5.reducedMotion = p3.reducedMotion
				end
				
				local Copy = table.clone(Signal(false))
				Copy.reducedMotion = p3.reducedMotion
				Signal2(Copy)
				
				return {
					summary = `motion {if p3.reducedMotion == nil then "default" elseif p3.reducedMotion then "reduced" else "normal"}`
				}
			end
			if Kind == "stabilize" then
				local _ = function(p5)
					-- upvalues: p3 (copy)
					p5.stabilize = p3.enabled == true
				end
				
				local Copy = table.clone(Signal(false))
				Copy.stabilize = p3.enabled == true
				Signal2(Copy)
				
				return {
					summary = `stabilize {if p3.enabled then "on" else "off"}`
				}
			end
			if Kind == "hold" then
				local _ = function(p5)
					-- upvalues: p3 (copy)
					p5.holdSeconds = p3.seconds
				end
				
				local Copy = table.clone(Signal(false))
				Copy.holdSeconds = p3.seconds
				Signal2(Copy)
				
				return { summary = `hold {p3.seconds}s` }
			end
			if Kind == "collapse" then
				local _ = function(p5)
					-- upvalues: p3 (copy)
					p5.collapseMs = p3.ms
				end
				
				local Copy = table.clone(Signal(false))
				Copy.collapseMs = p3.ms
				Signal2(Copy)
				
				return { summary = `collapse {p3.ms}ms` }
			end
			if Kind == "expand" then
				local _ = function(p5)
					-- upvalues: p3 (copy)
					p5.expandMs = p3.ms
				end
				
				local Copy = table.clone(Signal(false))
				Copy.expandMs = p3.ms
				Signal2(Copy)
				
				return { summary = `expand {p3.ms}ms` }
			end
			if Kind == "mintransition" then
				local _ = function(p5)
					-- upvalues: p3 (copy)
					p5.minTransitionMs = p3.ms
				end
				
				local Copy = table.clone(Signal(false))
				Copy.minTransitionMs = p3.ms
				Signal2(Copy)
				
				return { summary = `mintransition {p3.ms}ms` }
			end
			if Kind == "slot" then
				local Slot = p3.slot or "footer"
				
				local _ = function(p5)
					-- upvalues: Slot (copy)
					p5.slot = Slot
				end
				
				local Copy = table.clone(Signal(false))
				Copy.slot = Slot
				Signal2(Copy)
				
				return { summary = `slot {Slot}` }
			end
			if Kind == "gap" then
				local _ = function(p5)
					-- upvalues: p3 (copy)
					p5.gap = p3.gap or 0
				end
				
				local Copy = table.clone(Signal(false))
				Copy.gap = p3.gap or 0
				Signal2(Copy)
				
				return { summary = `gap {p3.gap}px` }
			end
			if Kind == "trace" then
				LayoutTracerModule.setEnabled(p3.enabled == true)
				
				return { summary = `trace {if p3.enabled then "on" else "off"}` }
			end
			if Kind == "clear" then
				local v5 = v2
				
				if v5 ~= nil then
					v2 = nil
					v5.cancel()
					local _ = v5.channel
				end
				updateOverlay(function(p5)
					table.clear(p5.fakes)
				end)
				
				return { summary = "cleared all fake typers" }
			else
				if Kind ~= "reset" then
					return if Kind == "state" then {
						summary = "state printed to the console (F9)",
						details = describeState(p4)
					} else { isError = true, summary = `unhandled command {Kind}` }
				end
				local v6 = v2
				
				if v6 ~= nil then
					v2 = nil
					v6.cancel()
					local _ = v6.channel
				end
				Signal2(config)
				
				return { summary = "settings reset" }
			end
		end
	end
	
	return {
		isLoggingEnabled = IsLoggingEnabled,
		isCommandsEnabled = IsCommandsEnabled,
		getSettings = Signal,
		getIsStabilized = Computed,
		getHoldSeconds = getHoldSeconds,
		getCollapseSeconds = getCollapseSeconds,
		getExpandSeconds = getExpandSeconds,
		getMinTransitionSeconds = getMinTransitionSeconds,
		log = function(p5)
			-- upvalues: IsLoggingEnabled (copy), Print1 (copy)
			if IsLoggingEnabled then
				Print1(`[ExpChatTyping] {p5}`)
			end
		end,
		gate = function(p5, p6)
			-- upvalues: IsLoggingEnabled (copy), formatFields (upval), t3 (copy), Print1 (copy)
			if not IsLoggingEnabled then return end
			local Text = if p6.channel == nil then p5 else `{p5}:{tostring(p6.channel)}`
			local FormatFieldsResult = formatFields(p6)
			
			if t3[Text] ~= FormatFieldsResult then
				t3[Text] = FormatFieldsResult
				Print1(`[ExpChatTyping] gate {p5} {FormatFieldsResult}`)
				
				return
			end
		end,
		wrapTransport = function(Key)
			-- upvalues: IsCommandsEnabled (copy), IsLoggingEnabled (copy), t2 (copy), v1 (ref), Print1 (copy), Signal1 (copy), updateOverlay (copy), Clock (copy), NowResults (copy), formatUserIds (upval)
			if Key == nil and not IsCommandsEnabled then
				return nil
			elseif not IsLoggingEnabled and not IsCommandsEnabled then
				return Key
			else
				local Entry = if Key then t2[Key] else v1
				
				if Entry then
					return Entry
				end
				local Start = if Key then Key.start else nil
				local config = {
					setTyping = function(p5, HasSelfTypingSinceEntry)
						-- upvalues: IsLoggingEnabled (upval), Print1 (upval), IsCommandsEnabled (upval), Signal1 (upval), updateOverlay (upval), Clock (upval), Key (copy)
						local Message: string = `send SetTypingStatus channel={if typeof(p5) == "Instance" then p5.Name else tostring(p5)} isTyping={tostring(HasSelfTypingSinceEntry)}`
						
						if IsLoggingEnabled then
							Print1(`[ExpChatTyping] {Message}`)
						end
						if IsCommandsEnabled and HasSelfTypingSinceEntry ~= (Signal1(false).selfTypingSince[p5] ~= nil) then
							updateOverlay(function(p6)
								-- upvalues: p5 (copy), HasSelfTypingSinceEntry (copy), Clock (upval)
								p6.selfTypingSince[p5] = if HasSelfTypingSinceEntry then Clock.now() else nil
							end)
						end
						if Key then
							Key.setTyping(p5, HasSelfTypingSinceEntry)
						end
					end,
					onSnapshot = function(Callback)
						-- upvalues: Key (copy), Clock (upval), NowResults (upval), formatUserIds (upval), IsLoggingEnabled (upval), Print1 (upval)
						return if Key == nil then function() end else Key.onSnapshot(function(Key, p6)
							-- upvalues: Clock (upval), NowResults (upval), formatUserIds (upval), IsLoggingEnabled (upval), Print1 (upval), Callback (copy)
							local NowResult = Clock.now()
							local NowResult1 = NowResults[Key]
							NowResults[Key] = NowResult
							local Message: string = `snapshot channel={if typeof(Key) == "Instance" then Key.Name else tostring(Key)} typers={formatUserIds(p6)} count={#p6} age={if NowResult1 then string.format("%.1fs", NowResult - NowResult1) else "first"}`
							
							if IsLoggingEnabled then
								Print1(`[ExpChatTyping] {Message}`)
							end
							Callback(Key, p6)
						end)
					end,
					start = function()
						-- upvalues: IsLoggingEnabled (upval), Print1 (upval), Start (copy)
						if IsLoggingEnabled then
							Print1("[ExpChatTyping] start transport, calling ChatIsLoaded")
						end
						if Start then
							Start()
						end
					end
				}
				
				if Key then
					t2[Key] = config
					
					return config
				else
					v1 = config
					
					return config
				end
			end
		end,
		decorateDisplayedConfig = function(Tbl)
			-- upvalues: IsCommandsEnabled (copy), t (copy), Signal1 (copy), Signal (copy)
			if IsCommandsEnabled then
				local Copy = table.clone(Tbl)
				Copy.showSelf = true
				
				function Copy.isUserPresent(p6)
					-- upvalues: t (upval), Tbl (copy)
					return t[p6] ~= nil or Tbl.isUserPresent(p6)
				end
				
				function Copy.getTypers(p6)
					-- upvalues: Tbl (copy), Signal1 (upval), Signal (upval)
					local Copy = table.clone(Tbl.getTypers(p6))
					local SignalResult = Signal1(p6)
					local ShowSelf = Tbl.showSelf or Signal(p6).includeSelf
					local LocalUserId = Tbl.localUserId
					
					for i, fake in SignalResult.fakes do
						local Copy1 = table.clone(Copy[i] or {})
						
						for i1, value in fake do
							Copy1[i1] = value
						end
						Copy[i] = Copy1
					end
					if LocalUserId == nil then
						return Copy
					end
					if ShowSelf then
						for i2, StartedAt in SignalResult.selfTypingSince do
							local Copy2 = table.clone(Copy[i2] or {})
							
							if Copy2[LocalUserId] == nil then
								Copy2[LocalUserId] = { order = 0, startedAt = StartedAt }
							end
							Copy[i2] = Copy2
						end
						return Copy
					else
						for i3, value1 in Copy do
							if value1[LocalUserId] ~= nil then
								local Copy3 = table.clone(value1)
								Copy3[LocalUserId] = nil
								Copy[i3] = Copy3
							end
						end
						return Copy
					end
				end
				
				return Copy
			else
				return Tbl
			end
		end,
		resolveFake = function(p7)
			-- upvalues: t (copy)
			return t[p7]
		end,
		tryCommand = function(p7, p8): boolean
			-- upvalues: IsCommandsEnabled (copy), ParseTypingCommandModule (upval), run (copy), Warn1 (copy), Print1 (copy)
			if not IsCommandsEnabled then
				return false
			end
			local ParseResult = ParseTypingCommandModule.parse(p7)
			
			if ParseResult == nil then
				return false
			end
			local Success, Result = pcall(run, ParseResult, p8)
			
			if not Success then
				Result = {
					summary = "command failed, see the console (F9)",
					isError = true,
					details = { (tostring(Result)) }
				}
			end
			local Warn2: (any) -> () = if Result.isError then Warn1 else Print1
			Warn2(`[ExpChatTyping] {Result.summary}`)
			local Details = Result.details or {}
			for _, detail in Details do
				Warn2(`[ExpChatTyping] {detail}`)
			end
			p8.emit(Result.summary)
			
			return true
		end,
		recordRowShift = function(p9, p10, p11)
			-- upvalues: IsLoggingEnabled (copy), Clock (copy), List (copy), Print1 (copy)
			if not IsLoggingEnabled then return end
			local NowResult = Clock.now()
			table.insert(List, NowResult)
			while List[1] ~= nil and NowResult - List[1] > 60 do
				table.remove(List, 1)
			end
			Print1(`[ExpChatTyping] typingRow {if p10 then "appeared" else "disappeared"} channel={if typeof(p9) == "Instance" then p9.Name else tostring(p9)} height={p11} shiftsLastMinute={#List}`)
		end,
		traceRowPhase = if IsCommandsEnabled then LayoutTracerModule.traceRowPhase else noop,
		traceMessageInsert = if IsCommandsEnabled then LayoutTracerModule.traceMessageInsert else noop,
		registerScroll = if IsCommandsEnabled then LayoutTracerModule.registerScroll else noop
	}
end