local Parent = script:FindFirstAncestor("Impressions").Parent
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local ObservePulseModule = require(Parent.Pulse.observePulse)
local SignalsModule = require(Parent.Signals)
local MaxFramesModule = require(Parent.LayoutCore.MeasureBeforeShow.maxFrames)
local ImpressionsConstantsModule = require(script.Parent.ImpressionsConstants)
local CreateImpressionsVisualizerModule = require(script.Parent.createImpressionsVisualizer)
local NoOpImpressionsVisualizerModule = require(script.Parent.noOpImpressionsVisualizer)
local CreateSeenLedgerModule = require(script.Parent.createSeenLedger)
local CreateViewportBoundsStoreModule = require(script.Parent.createViewportBoundsStore)
local DetectorGeometryModule = require(script.Parent.detectorGeometry)
local GetSeenLedgersFunction = require(script.Parent.getSeenLedgers).getSeenLedgers
local FollowVisualizerSwitchModule = require(script.Parent.followVisualizerSwitch)
local ImpressionFramesModule = require(script.Parent.impressionFrames)
local Impressions = require(Parent.Host.createLogger)("Impressions")

local function _(p1): boolean
	return p1.min.X < p1.max.X and p1.min.Y < p1.max.Y
end

local _ = function(Parent, Parent1)
	-- upvalues: ImpressionFramesModule (copy)
	local RowRoots = ImpressionFramesModule.tables().rowRoots
	local Parent2 = Parent
	local RowRoot = nil
	while Parent2 ~= nil and Parent2 ~= Parent1 do
		RowRoot = RowRoots[Parent2]
		
		if RowRoot then
			return RowRoot
		end
		Parent2 = Parent2.Parent
	end
	return false
end

return function(p1, p2, p3)
	-- upvalues: GetRuntimeHostFunction (copy), GetAppActiveModule (copy), GetSeenLedgersFunction (copy), CreateSeenLedgerModule (copy), NoOpImpressionsVisualizerModule (copy), Impressions (copy), MaxFramesModule (copy), ImpressionFramesModule (copy), DetectorGeometryModule (copy), ImpressionsConstantsModule (copy), CreateViewportBoundsStoreModule (copy), SignalsModule (copy), ObservePulseModule (copy), CreateImpressionsVisualizerModule (copy), FollowVisualizerSwitchModule (copy)
	local Clock = GetRuntimeHostFunction().clock
	local AppActiveModule = GetAppActiveModule()
	local IsEntryActiveFunction = p1.isEntryActive
	local EntryKey = p2.entryKey
	local SeenLedgerModule = if EntryKey == nil then CreateSeenLedgerModule() else GetSeenLedgersFunction().get(EntryKey)
	local DebugName = p2.debugName
	local DataVersion = p3.dataVersion
	local Callback4 = if typeof(DataVersion) == "function" then DataVersion else nil
	local Scroller = p3.scroller
	local Callback2 = if typeof(Scroller) == "function" then Scroller else nil
	local Container = p3.container
	local Callback3 = if typeof(Container) == "function" then Container else nil
	local VisibilityObserver = p3.visibilityObserver
	local VisibilityObserver1 = if typeof(VisibilityObserver) == "function" then VisibilityObserver else nil
	local v1 = nil
	local Callback5 = nil
	local Callback: (() -> ())? = nil
	local v2 = nil
	local v3 = nil
	local NoOpImpressionsVisualizerModule1 = NoOpImpressionsVisualizerModule
	local v4 = nil
	local ClearedVersion = nil
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	local Flag3 = false
	local Fires = 0
	local Fires1 = 0
	local PreRenderConnection = nil
	local NowResult = nil
	local DelayResult = nil
	local v5 = nil
	local AttachResult = nil
	local v6 = nil
	local RowCountByEntry = nil
	local Enabled = nil
	local config = {
		viewPortFillBounds = nil,
		viewFillPercent = 0.25,
		viewPortBounds = { min = Vector2.zero, max = Vector2.zero }
	}
	local Surface = nil
	local Callback1 = nil
	
	local function _()
		-- upvalues: PreRenderConnection (ref), Flag3 (ref)
		local Connection = PreRenderConnection
		
		if Connection ~= nil then
			PreRenderConnection = nil
			Connection:Disconnect()
		end
		Flag3 = false
	end
	
	local function warnIfStaleAtCap()
		-- upvalues: Surface (ref), Impressions (upval), DebugName (copy), MaxFramesModule (upval)
		local First = Surface.first
		while First ~= nil do
			local RowFunction = First.row
			
			if not First.releasing and First.isEnabled and First.stamp ~= Surface.stamp and (not RowFunction or RowFunction(false)) then
				Impressions.warning(`{DebugName}: a commit took over {MaxFramesModule} frames; scanning without it`, { debugName = DebugName })
				break
			end
			First = First.next
		end
	end
	
	local function onLayoutStep()
		-- upvalues: Surface (ref), Flag3 (ref), Fires (ref), Fires1 (ref), MaxFramesModule (upval), warnIfStaleAtCap (copy), PreRenderConnection (ref), ImpressionFramesModule (upval), Flag1 (ref), Callback1 (ref)
		local Surface1 = Surface
		Surface1.fires += 1
		local IsFiresAbove: boolean = Flag3 and Surface.fires - Fires >= 2
		local IsFiresAbove1 = Surface.fires - Fires1 >= MaxFramesModule
		
		if not IsFiresAbove and not IsFiresAbove1 then return end
		if IsFiresAbove1 and not IsFiresAbove then
			warnIfStaleAtCap()
		end
		local Connection = PreRenderConnection
		
		if Connection ~= nil then
			PreRenderConnection = nil
			Connection:Disconnect()
		end
		Flag3 = false
		ImpressionFramesModule.processReleases(Surface)
		Flag1 = false
		Callback1()
	end
	
	local _ = function()
		-- upvalues: PreRenderConnection (ref), Fires1 (ref), Surface (ref), onLayoutStep (copy)
		if PreRenderConnection == nil then
			Fires1 = Surface.fires
			PreRenderConnection = game:GetService("RunService").PreRender:Connect(onLayoutStep)
			
			return
		end
	end
	
	local _ = function(p4)
		-- upvalues: Surface (ref), Flag1 (ref), Flag3 (ref), Fires (ref), Flag (ref), Flag2 (ref), PreRenderConnection (ref), Fires1 (ref), onLayoutStep (copy)
		if Surface.isDisposed then return end
		Flag1 = true
		
		if p4 then
			Flag3 = true
			Fires = Surface.fires
		end
		if not Flag then
			Flag2 = true
			
			return
		end
		if PreRenderConnection == nil then
			Fires1 = Surface.fires
			PreRenderConnection = game:GetService("RunService").PreRender:Connect(onLayoutStep)
			
			return
		end
	end
	
	Surface = {
		stamp = nil,
		tag = nil,
		first = nil,
		last = nil,
		currentCount = 0,
		fires = 0,
		isDisposed = false,
		releaseQueue = {},
		frameEffect = function()
			-- upvalues: Surface (ref), Flag1 (ref), Flag3 (ref), Fires (ref), Flag (ref), Flag2 (ref), PreRenderConnection (ref), Fires1 (ref), onLayoutStep (copy)
			if Surface.isDisposed then return end
			Flag1 = true
			Flag3 = true
			Fires = Surface.fires
			
			if not Flag then
				Flag2 = true
				
				return
			end
			if PreRenderConnection == nil then
				Fires1 = Surface.fires
				PreRenderConnection = game:GetService("RunService").PreRender:Connect(onLayoutStep)
				
				return
			end
		end
	}
	
	local function isRunning()
		-- upvalues: Flag (ref), p3 (copy), IsEntryActiveFunction (copy), AppActiveModule (copy)
		return Flag and (p3.isTracking(false) and (IsEntryActiveFunction(false) and AppActiveModule(false)))
	end
	
	local _ = function(p4, p5)
		-- upvalues: v5 (ref)
		local v7 = v5
		
		if v7 then
			v7.sample(p4, p5)
		end
	end
	
	local function scan()
		-- upvalues: Flag1 (ref), Flag (ref), p3 (copy), IsEntryActiveFunction (copy), AppActiveModule (copy), Callback2 (copy), Surface (ref), v5 (ref), EntryKey (copy), ImpressionFramesModule (upval), Callback3 (copy), v6 (ref), RowCountByEntry (ref), Enabled (ref), v2 (ref), NowResult (ref), Clock (copy), DetectorGeometryModule (upval), config (copy), p2 (copy), v4 (ref), NoOpImpressionsVisualizerModule1 (ref), Flag3 (ref), Fires (ref), PreRenderConnection (ref), Fires1 (ref), onLayoutStep (copy)
		if Flag1 or (not Flag or (not p3.isTracking(false) or (not IsEntryActiveFunction(false) or not AppActiveModule(false)))) then return end
		local CallbackResult = if Callback2 then Callback2(false) else nil
		
		if Surface.currentCount == 0 or Callback2 ~= nil and CallbackResult == nil then
			local t = {}
			local NoCallback: boolean = Callback2 == nil or CallbackResult ~= nil
			local v7 = v5
			
			if v7 then
				v7.sample(t, NoCallback)
			end
			return
		else
			local HasRowCountByEntry: boolean = EntryKey ~= nil and ImpressionFramesModule.tables().rowCountByEntry[EntryKey] ~= nil
			local CallbackResult1 = CallbackResult or (if Callback3 then Callback3(false) else nil)
			
			if HasRowCountByEntry then
				local RowCountByEntry1 = ImpressionFramesModule.tables().rowCountByEntry[EntryKey]
				
				if CallbackResult1 ~= v6 or RowCountByEntry1 ~= RowCountByEntry then
					v6 = CallbackResult1
					RowCountByEntry = RowCountByEntry1
					Enabled = nil
				end
				if Enabled == nil and CallbackResult1 ~= nil then
					local RowRoots = ImpressionFramesModule.tables().rowRoots
					local Parent = CallbackResult1
					local RowRoot = nil
					local v8 = nil
					while Parent ~= nil and Parent ~= nil do
						RowRoot = RowRoots[Parent]
						
						if not RowRoot then
							Parent = Parent.Parent
							continue
						end
						v8 = RowRoot
						Enabled = v8
					end
					v8 = false
				end
				local Callback: boolean = Enabled
				
				if Callback and not Callback(false) then return end
			end
			local v9 = v2
			
			if v9 == nil then return end
			local Bounds = v9.getBounds(false)
			
			if Bounds.min.X < Bounds.max.X and Bounds.max.Y > Bounds.min.Y then
				NowResult = Clock.now()
				
				if CallbackResult == nil or DetectorGeometryModule.boundingBoxIntersectsView(CallbackResult, Bounds) then
					config.viewPortBounds = Bounds
					config.viewPortFillBounds = if p3.area(false) == "screen" and p2.paneBounds == nil then nil else v9.getScreenBounds(false)
					local Seen = if v4 then v4.seen else nil
					local T = if v5 then {} else nil
					local List = nil
					local Largest: number? = nil
					local IsNotEnabled: boolean = HasRowCountByEntry and Enabled == false
					local First = Surface.first
					while First ~= nil do
						local First1 = First
						local FirstInstance = First1.instance
						First = First1.next
						
						if not ImpressionFramesModule.isCounted(First1) then continue end
						if Surface.fires - First1.effectFire < 2 then
							Largest = math.max(Largest or First1.effectFire, First1.effectFire)
						else
							if IsNotEnabled then
								local RowFunction = First1.row
								
								if RowFunction == nil then
									local RowRoots = ImpressionFramesModule.tables().rowRoots
									local Parent = FirstInstance
									local RowRoot = nil
									while Parent ~= nil and Parent ~= CallbackResult1 do
										RowRoot = RowRoots[Parent]
										
										if not RowRoot then
											Parent = Parent.Parent
											continue
										end
										RowFunction = RowRoot
										First1.row = RowFunction
									end
									RowFunction = false
								end
								if RowFunction and not RowFunction(false) then continue end
							end
							if DetectorGeometryModule.isInstanceVisible(FirstInstance, config) then
								if T then
									table.insert(T, First1.index)
								end
								if Seen and not Seen[First1.index] then
									Seen[First1.index] = true
									
									if List == nil then
										List = {}
									end
									table.insert(List, First1.index)
								end
							end
						end
					end
					if T then
						local v10 = v5
						
						if v10 then
							v10.sample(T, true)
						end
					end
					if List ~= nil then
						p3.send(false)(List)
						NoOpImpressionsVisualizerModule1.onSendImpressions(List)
					end
					if Largest ~= nil then
						Flag1 = true
						Flag3 = true
						Fires = Largest
						
						if PreRenderConnection ~= nil then return end
						Fires1 = Surface.fires
						PreRenderConnection = game:GetService("RunService").PreRender:Connect(onLayoutStep)
					end
					return
				else
					local t = {}
					local v11 = v5
					
					if v11 then
						v11.sample(t, true)
					end
					return
				end
			else
				local t = {}
				local v12 = v5
				
				if v12 then
					v12.sample(t, true)
				end
			end
		end
	end
	
	Callback1 = function()
		-- upvalues: Flag1 (ref), Flag (ref), p3 (copy), IsEntryActiveFunction (copy), AppActiveModule (copy), DelayResult (ref), NowResult (ref), Clock (copy), ImpressionsConstantsModule (upval), scan (copy)
		if Flag1 or (not Flag or (not p3.isTracking(false) or (not IsEntryActiveFunction(false) or not AppActiveModule(false)))) then return end
		if DelayResult ~= nil then return end
		local NowResult1 = NowResult
		local NowResult2 = Clock.now()
		
		if NowResult1 == nil or NowResult2 >= NowResult1 + ImpressionsConstantsModule.SCAN_INTERVAL_SEC then
			scan()
			
			return
		else
			DelayResult = Clock.delay(NowResult1 + ImpressionsConstantsModule.SCAN_INTERVAL_SEC - NowResult2, function()
				-- upvalues: DelayResult (upval), scan (upval)
				DelayResult = nil
				scan()
			end)
		end
	end
	
	local Release = nil
	
	local _ = function()
		-- upvalues: v2 (ref)
		local v13 = v2
		
		if v13 ~= nil then
			v2 = nil
			v13.destroy()
		end
	end
	
	local _ = function(p4)
		-- upvalues: v2 (ref), Callback3 (copy), CreateViewportBoundsStoreModule (upval), p2 (copy), Release (ref)
		local v13 = v2
		
		if v13 ~= nil then
			v2 = nil
			v13.destroy()
		end
		local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(p2.contentBounds, p2.paneBounds, if p4 == "screen" then nil else Callback3, p4 == "frameClipped")
		v2 = ViewportBoundsStoreModule
		local Callback: () -> () = Release
		Release = ViewportBoundsStoreModule.release
		
		if Callback ~= nil then
			Callback()
		end
	end
	
	local Effect = nil
	
	local _ = function()
		-- upvalues: Effect (ref), p3 (copy), v2 (ref), Callback3 (copy), CreateViewportBoundsStoreModule (upval), p2 (copy), Release (ref), SignalsModule (upval), Callback2 (copy), Callback1 (ref)
		if Effect ~= nil then return end
		local AreaResult = p3.area(false)
		local v13 = v2
		
		if v13 ~= nil then
			v2 = nil
			v13.destroy()
		end
		local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(p2.contentBounds, p2.paneBounds, if AreaResult == "screen" then nil else Callback3, AreaResult == "frameClipped")
		v2 = ViewportBoundsStoreModule
		local Callback: () -> () = Release
		Release = ViewportBoundsStoreModule.release
		
		if Callback ~= nil then
			Callback()
		end
		local v14 = v2
		local v15 = false
		Effect = SignalsModule.createEffect(function(p4)
			-- upvalues: v14 (copy), Callback2 (upval), v15 (ref), Callback1 (upval)
			v14.getBounds(p4)
			
			if Callback2 then
				Callback2(p4)
			end
			if v15 then
				Callback1()
			end
			v15 = true
		end)
	end
	
	local _ = function()
		-- upvalues: Effect (ref), v2 (ref)
		local Callback: () -> () = Effect
		
		if Callback == nil then return end
		Effect = nil
		Callback()
		local v13 = v2
		
		if v13 ~= nil then
			v2 = nil
			v13.destroy()
		end
	end
	
	local _ = function(p4)
		-- upvalues: AttachResult (ref), v5 (ref)
		local Callback: (any) -> () = AttachResult
		AttachResult = nil
		v5 = nil
		
		if Callback then
			Callback(p4)
		end
	end
	
	local function startAttached()
		-- upvalues: v3 (ref), Flag (ref), v1 (ref), Effect (ref), p3 (copy), v2 (ref), Callback3 (copy), CreateViewportBoundsStoreModule (upval), p2 (copy), Release (ref), SignalsModule (upval), Callback2 (copy), Callback1 (ref), VisibilityObserver1 (copy), v5 (ref), AttachResult (ref), ImpressionsConstantsModule (upval), ObservePulseModule (upval), AppActiveModule (copy), IsEntryActiveFunction (copy)
		if v3 ~= nil or not Flag or v1 == nil then return end
		local List = {}
		v3 = List
		
		if Effect == nil then
			local AreaResult = p3.area(false)
			local v13 = v2
			
			if v13 ~= nil then
				v2 = nil
				v13.destroy()
			end
			local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(p2.contentBounds, p2.paneBounds, if AreaResult == "screen" then nil else Callback3, AreaResult == "frameClipped")
			v2 = ViewportBoundsStoreModule
			local Callback: () -> () = Release
			Release = ViewportBoundsStoreModule.release
			
			if Callback ~= nil then
				Callback()
			end
			local v14 = v2
			local v15 = false
			Effect = SignalsModule.createEffect(function(p4)
				-- upvalues: v14 (copy), Callback2 (upval), v15 (ref), Callback1 (upval)
				v14.getBounds(p4)
				
				if Callback2 then
					Callback2(p4)
				end
				if v15 then
					Callback1()
				end
				v15 = true
			end)
		end
		if VisibilityObserver1 then
			local Callback4 = VisibilityObserver1
			table.insert(List, SignalsModule.createEffect(function(p4)
				-- upvalues: Callback4 (copy), v5 (upval), AttachResult (upval), Callback1 (upval), ImpressionsConstantsModule (upval)
				local CallbackResult = Callback4(p4)
				
				if CallbackResult == v5 then return end
				local Callback: (any) -> () = AttachResult
				AttachResult = nil
				v5 = nil
				
				if Callback then
					Callback("collectionReplaced")
				end
				v5 = CallbackResult
				
				if CallbackResult then
					AttachResult = CallbackResult.attach(Callback1, ImpressionsConstantsModule.SCAN_INTERVAL_SEC)
				end
			end))
		end
		table.insert(List, ObservePulseModule(p3.requests, Callback1))
		local v16 = nil
		table.insert(List, SignalsModule.createEffect(function(p4)
			-- upvalues: AppActiveModule (upval), IsEntryActiveFunction (upval), v5 (upval), v16 (ref), Callback1 (upval)
			AppActiveModule(p4)
			local IsEntryActive = IsEntryActiveFunction(p4)
			local v17 = v5
			
			if v16 ~= nil and IsEntryActive ~= v16 and v17 then
				v17.focusChanged(IsEntryActive)
			end
			v16 = IsEntryActive
			Callback1()
		end))
	end
	
	local function stopAttached()
		-- upvalues: v3 (ref), DelayResult (ref), AttachResult (ref), v5 (ref), Effect (ref), v2 (ref)
		local v13 = v3
		
		if v13 == nil then return end
		v3 = nil
		
		for _, value in v13 do
			value()
		end
		if DelayResult ~= nil then
			local Callback1: () -> () = DelayResult
			DelayResult = nil
			Callback1()
		end
		local Callback2: (any) -> () = AttachResult
		AttachResult = nil
		v5 = nil
		
		if Callback2 then
			Callback2("teardown")
		end
		local Callback: () -> () = Effect
		
		if Callback == nil then return end
		Effect = nil
		Callback()
		local v14 = v2
		
		if v14 ~= nil then
			v2 = nil
			v14.destroy()
		end
	end
	
	local function runStamps(p4)
		-- upvalues: p3 (copy), Callback4 (copy), Surface (ref), ClearedVersion (ref), SeenLedgerModule (copy), DebugName (copy), v4 (ref), ImpressionFramesModule (upval), Callback5 (ref), NoOpImpressionsVisualizerModule1 (ref), Flag1 (ref), Flag (ref), Flag2 (ref), PreRenderConnection (ref), Fires1 (ref), onLayoutStep (copy)
		local ImpressionsTagResult = p3.impressionsTag(p4)
		local CallbackResult = if Callback4 then Callback4(p4) else nil
		
		if ImpressionsTagResult == Surface.tag and CallbackResult == ClearedVersion and (ImpressionsTagResult == nil or Surface.stamp ~= nil) then return end
		local Tag = Surface.tag
		ClearedVersion = CallbackResult
		
		if Tag ~= nil and Tag ~= ImpressionsTagResult then
			SeenLedgerModule.drop(DebugName, Tag)
			v4 = nil
		end
		if ImpressionsTagResult == nil then
			ImpressionFramesModule.clearStamp(Surface)
			v4 = nil
			Callback5(nil)
			
			return
		end
		local RecordResult = SeenLedgerModule.record(DebugName, ImpressionsTagResult, CallbackResult)
		
		if Tag ~= ImpressionsTagResult then
			RecordResult.seen = {}
			RecordResult.clearedVersion = CallbackResult
		end
		if RecordResult.clearedVersion ~= CallbackResult then
			RecordResult.seen = {}
			RecordResult.clearedVersion = CallbackResult
			NoOpImpressionsVisualizerModule1.onClearAllImpressions()
		end
		v4 = RecordResult
		
		if Tag ~= ImpressionsTagResult then
			NoOpImpressionsVisualizerModule1.setImpressionsTag(ImpressionsTagResult)
		end
		Callback5(ImpressionFramesModule.issueStamp(Surface, ImpressionsTagResult))
		
		if Surface.isDisposed then return end
		Flag1 = true
		
		if not Flag then
			Flag2 = true
			
			return
		end
		if PreRenderConnection == nil then
			Fires1 = Surface.fires
			PreRenderConnection = game:GetService("RunService").PreRender:Connect(onLayoutStep)
			
			return
		end
	end
	
	local v15 = nil
	
	local function runArea(p4)
		-- upvalues: p3 (copy), v15 (ref), v4 (ref), NoOpImpressionsVisualizerModule1 (ref), Effect (ref), v2 (ref), Callback3 (copy), CreateViewportBoundsStoreModule (upval), p2 (copy), Release (ref), SignalsModule (upval), Callback2 (copy), Callback1 (ref)
		local AreaResult = p3.area(p4)
		local v16 = v15
		v15 = AreaResult
		
		if v16 == nil or v16 == AreaResult then return end
		if v4 ~= nil then
			v4.seen = {}
			NoOpImpressionsVisualizerModule1.onClearAllImpressions()
		end
		if Effect ~= nil then
			local Callback: () -> () = Effect
			
			if Callback ~= nil then
				Effect = nil
				Callback()
				local v17 = v2
				
				if v17 ~= nil then
					v2 = nil
					v17.destroy()
				end
			end
			if Effect == nil then
				local AreaResult1 = p3.area(false)
				local v18 = v2
				
				if v18 ~= nil then
					v2 = nil
					v18.destroy()
				end
				local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(p2.contentBounds, p2.paneBounds, if AreaResult1 == "screen" then nil else Callback3, AreaResult1 == "frameClipped")
				v2 = ViewportBoundsStoreModule
				local Callback4: () -> () = Release
				Release = ViewportBoundsStoreModule.release
				
				if Callback4 ~= nil then
					Callback4()
				end
				local v19 = v2
				local v20 = false
				Effect = SignalsModule.createEffect(function(p5)
					-- upvalues: v19 (copy), Callback2 (upval), v20 (ref), Callback1 (upval)
					v19.getBounds(p5)
					
					if Callback2 then
						Callback2(p5)
					end
					if v20 then
						Callback1()
					end
					v20 = true
				end)
			end
			Callback1()
		end
	end
	
	local Flag4 = false
	
	local _ = function()
		-- upvalues: Flag4 (ref), p1 (copy), Flag (ref), startAttached (copy), Flag1 (ref), Flag2 (ref), Flag3 (ref), Fires (ref), Surface (ref), PreRenderConnection (ref), Fires1 (ref), onLayoutStep (copy), ImpressionFramesModule (upval), stopAttached (copy)
		if not Flag4 then
			Flag4 = true
			p1.whileAttached(function(p4)
				-- upvalues: Flag (upval), startAttached (upval), Flag1 (upval), Flag2 (upval), Flag3 (upval), Fires (upval), Surface (upval), PreRenderConnection (upval), Fires1 (upval), onLayoutStep (upval), ImpressionFramesModule (upval), stopAttached (upval)
				Flag = true
				startAttached()
				
				if Flag1 or Flag2 then
					Flag1 = true
					Flag3 = true
					Fires = Surface.fires
					
					if PreRenderConnection == nil then
						Fires1 = Surface.fires
						PreRenderConnection = game:GetService("RunService").PreRender:Connect(onLayoutStep)
					end
				end
				Flag2 = false
				p4.onDispose(function()
					-- upvalues: Flag (upval), PreRenderConnection (upval), Flag3 (upval), ImpressionFramesModule (upval), Surface (upval), stopAttached (upval)
					Flag = false
					local Connection = PreRenderConnection
					
					if Connection ~= nil then
						PreRenderConnection = nil
						Connection:Disconnect()
					end
					Flag3 = false
					ImpressionFramesModule.processReleases(Surface)
					stopAttached()
				end)
			end)
			
			return
		end
	end
	
	local function startTracked()
		-- upvalues: v1 (ref), Surface (ref), Callback5 (ref), SignalsModule (upval), NoOpImpressionsVisualizerModule1 (ref), CreateImpressionsVisualizerModule (upval), p3 (copy), isRunning (copy), ImpressionFramesModule (upval), FollowVisualizerSwitchModule (upval), v4 (ref), v15 (ref), runStamps (copy), runArea (copy), Callback (ref), Flag4 (ref), p1 (copy), Flag (ref), startAttached (copy), Flag1 (ref), Flag2 (ref), Flag3 (ref), Fires (ref), PreRenderConnection (ref), Fires1 (ref), onLayoutStep (copy), stopAttached (copy)
		if v1 ~= nil or Surface.isDisposed then return end
		v1, Callback5 = SignalsModule.createSignal(nil)
		
		local function buildVisualizer()
			-- upvalues: NoOpImpressionsVisualizerModule1 (upval), CreateImpressionsVisualizerModule (upval), p3 (upval), isRunning (upval), ImpressionFramesModule (upval), Surface (upval)
			NoOpImpressionsVisualizerModule1 = CreateImpressionsVisualizerModule({
				impressionsTag = p3.impressionsTag(false),
				isActive = isRunning,
				ownsInstance = function(p4): boolean
					-- upvalues: ImpressionFramesModule (upval), Surface (upval)
					local OwnerOfEntry = ImpressionFramesModule.tables().ownerOf[p4]
					
					return OwnerOfEntry ~= nil and OwnerOfEntry.surface == Surface
				end,
				isOwnedByOther = function(p4): boolean
					-- upvalues: ImpressionFramesModule (upval), Surface (upval)
					local OwnerOfEntry = ImpressionFramesModule.tables().ownerOf[p4]
					
					return OwnerOfEntry ~= nil and OwnerOfEntry.surface ~= Surface
				end
			})
		end
		
		buildVisualizer()
		local FollowVisualizerSwitchModuleResult = FollowVisualizerSwitchModule(function()
			-- upvalues: NoOpImpressionsVisualizerModule1 (upval), buildVisualizer (copy), v4 (upval)
			NoOpImpressionsVisualizerModule1.destroy()
			buildVisualizer()
			local v16 = v4
			
			if v16 ~= nil then
				local List = {}
				
				for i in v16.seen do
					table.insert(List, i)
				end
				if #List > 0 then
					table.sort(List)
					NoOpImpressionsVisualizerModule1.onSendImpressions(List)
				end
			end
		end)
		v15 = nil
		local Effect = SignalsModule.createEffect(runStamps)
		local Effect1 = SignalsModule.createEffect(runArea)
		
		Callback = function()
			-- upvalues: FollowVisualizerSwitchModuleResult (copy), Effect (copy), Effect1 (copy)
			FollowVisualizerSwitchModuleResult()
			Effect()
			Effect1()
		end
		
		if not Flag4 then
			Flag4 = true
			p1.whileAttached(function(p4)
				-- upvalues: Flag (upval), startAttached (upval), Flag1 (upval), Flag2 (upval), Flag3 (upval), Fires (upval), Surface (upval), PreRenderConnection (upval), Fires1 (upval), onLayoutStep (upval), ImpressionFramesModule (upval), stopAttached (upval)
				Flag = true
				startAttached()
				
				if Flag1 or Flag2 then
					Flag1 = true
					Flag3 = true
					Fires = Surface.fires
					
					if PreRenderConnection == nil then
						Fires1 = Surface.fires
						PreRenderConnection = game:GetService("RunService").PreRender:Connect(onLayoutStep)
					end
				end
				Flag2 = false
				p4.onDispose(function()
					-- upvalues: Flag (upval), PreRenderConnection (upval), Flag3 (upval), ImpressionFramesModule (upval), Surface (upval), stopAttached (upval)
					Flag = false
					local Connection = PreRenderConnection
					
					if Connection ~= nil then
						PreRenderConnection = nil
						Connection:Disconnect()
					end
					Flag3 = false
					ImpressionFramesModule.processReleases(Surface)
					stopAttached()
				end)
			end)
		end
		startAttached()
	end
	
	local _ = function()
		-- upvalues: Callback5 (ref), stopAttached (copy), Callback (ref), v1 (ref), v4 (ref), ClearedVersion (ref)
		local Callback1 = Callback5
		
		if Callback1 == nil then
			return nil
		else
			stopAttached()
			Callback()
			Callback = nil
			v1 = nil
			Callback5 = nil
			v4 = nil
			ClearedVersion = nil
			
			return Callback1
		end
	end
	
	local _ = function()
		-- upvalues: Callback5 (ref), stopAttached (copy), Callback (ref), v1 (ref), v4 (ref), ClearedVersion (ref), PreRenderConnection (ref), Flag3 (ref), Flag1 (ref), Flag2 (ref), ImpressionFramesModule (upval), Surface (ref), NoOpImpressionsVisualizerModule1 (ref), NoOpImpressionsVisualizerModule (upval)
		local Callback2 = Callback5
		local Callback1 = nil
		
		if Callback2 == nil then
			Callback1 = nil
		else
			stopAttached()
			Callback()
			Callback = nil
			v1 = nil
			Callback5 = nil
			v4 = nil
			ClearedVersion = nil
			Callback1 = Callback2
		end
		if Callback1 == nil then return end
		local Connection = PreRenderConnection
		
		if Connection ~= nil then
			PreRenderConnection = nil
			Connection:Disconnect()
		end
		Flag3 = false
		Flag1 = false
		Flag2 = false
		ImpressionFramesModule.clearStamp(Surface)
		NoOpImpressionsVisualizerModule1.destroy()
		NoOpImpressionsVisualizerModule1 = NoOpImpressionsVisualizerModule
		Callback1(nil)
	end
	
	local v16 = nil
	local Effect1 = SignalsModule.createEffect(function(p4)
		-- upvalues: p3 (copy), v16 (ref), startTracked (copy), Callback5 (ref), stopAttached (copy), Callback (ref), v1 (ref), v4 (ref), ClearedVersion (ref), PreRenderConnection (ref), Flag3 (ref), Flag1 (ref), Flag2 (ref), ImpressionFramesModule (upval), Surface (ref), NoOpImpressionsVisualizerModule1 (ref), NoOpImpressionsVisualizerModule (upval), Flag (ref), Callback1 (ref)
		local IsTracking = p3.isTracking(p4)
		local v17 = v16
		v16 = IsTracking
		
		if IsTracking then
			startTracked()
		else
			local Callback3 = Callback5
			local Callback2 = nil
			
			if Callback3 == nil then
				Callback2 = nil
			else
				stopAttached()
				Callback()
				Callback = nil
				v1 = nil
				Callback5 = nil
				v4 = nil
				ClearedVersion = nil
				Callback2 = Callback3
			end
			if Callback2 ~= nil then
				local Connection = PreRenderConnection
				
				if Connection ~= nil then
					PreRenderConnection = nil
					Connection:Disconnect()
				end
				Flag3 = false
				Flag1 = false
				Flag2 = false
				ImpressionFramesModule.clearStamp(Surface)
				NoOpImpressionsVisualizerModule1.destroy()
				NoOpImpressionsVisualizerModule1 = NoOpImpressionsVisualizerModule
				Callback2(nil)
			end
		end
		if v17 ~= nil and Flag then
			Callback1()
		end
	end)
	p1.scope.onDispose(function()
		-- upvalues: Surface (ref), Release (ref), Effect1 (copy), Callback5 (ref), stopAttached (copy), Callback (ref), v1 (ref), v4 (ref), ClearedVersion (ref), PreRenderConnection (ref), Flag3 (ref), ImpressionFramesModule (upval), NoOpImpressionsVisualizerModule1 (ref)
		Surface.isDisposed = true
		
		if Release ~= nil then
			Release()
			Release = nil
		end
		Effect1()
		local Callback2 = Callback5
		local Callback1 = nil
		
		if Callback2 == nil then
			Callback1 = nil
		else
			stopAttached()
			Callback()
			Callback = nil
			v1 = nil
			Callback5 = nil
			v4 = nil
			ClearedVersion = nil
			Callback1 = Callback2
		end
		local Connection = PreRenderConnection
		
		if Connection ~= nil then
			PreRenderConnection = nil
			Connection:Disconnect()
		end
		Flag3 = false
		ImpressionFramesModule.releaseAll(Surface)
		ImpressionFramesModule.retireStamp(Surface)
		
		if Callback1 ~= nil then
			Callback1(nil)
		end
		v4 = nil
		NoOpImpressionsVisualizerModule1.destroy()
	end)
	
	return {
		stamp = function(p4)
			-- upvalues: Surface (ref), p3 (copy), startTracked (copy), v1 (ref)
			if Surface.isDisposed or not p3.isTracking(p4) then
				return nil
			else
				startTracked()
				local Callback = v1
				
				return if Callback == nil then nil else Callback(p4)
			end
		end,
		request = function()
			-- upvalues: Callback1 (ref)
			Callback1()
		end
	}
end