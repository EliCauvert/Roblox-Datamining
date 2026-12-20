local Parent = script:FindFirstAncestor("AppChrome").Parent
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local HeartbeatFunction = require(Parent.EngineSignals.engineMembers).heartbeat
local TouchEndedFunction = require(Parent.EngineSignals.engineMembers).touchEnded
local TouchStartedFunction = require(Parent.EngineSignals.engineMembers).touchStarted
local PerHeaderModule = require(script.Parent.perHeader)

local function createBar(p1)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local v1 = nil
	local Value = 0
	
	return {
		get = Signal,
		nudge = function(p2)
			-- upvalues: v1 (ref), Value (ref), Signal2 (copy), Signal (copy)
			v1 = nil
			Value = 0
			Signal2((math.clamp(Signal(false) + p2, 0, 1)))
		end,
		springTo = function(p2)
			-- upvalues: v1 (ref)
			v1 = p2
		end,
		setTo = function(GetResult)
			-- upvalues: v1 (ref), Value (ref), Signal2 (copy)
			v1 = nil
			Value = 0
			Signal2(GetResult)
		end,
		step = function(p2: number): boolean
			-- upvalues: v1 (ref), Signal (copy), Value (ref), Signal2 (copy)
			local v2: number = v1
			
			if v2 == nil then
				return false
			end
			local SignalResultDelta = Signal(false) - v2
			local NewValue = Value + 18.84955592153876 * SignalResultDelta
			local Exponential = math.exp(-18.84955592153876 * p2)
			local Value1 = (SignalResultDelta + NewValue * p2) * Exponential
			Value = (Value - 18.84955592153876 * NewValue * p2) * Exponential
			
			if math.abs(Value1) < 0.1 and math.abs(Value) < 0.1 then
				v1 = nil
				Value = 0
				Signal2(v2)
				
				return false
			else
				Signal2(v2 + Value1)
				
				return true
			end
		end
	}
end

return function(p1)
	-- upvalues: createBar (copy), PerHeaderModule (copy), SignalsModule (copy), HeartbeatFunction (copy), SignalsExperimentalModule (copy), TouchStartedFunction (copy), TouchEndedFunction (copy)
	local Chrome = p1.chrome
	local Shell = p1.shell
	local ChromeLayoutOfFunction = p1.chromeLayoutOf
	local Contexts = Shell.state.contexts
	
	local function _(p2): boolean
		-- upvalues: Chrome (copy)
		return Chrome.isNavBarVisible(p2) and Chrome.navPlacement(p2) == "bottom"
	end
	
	local Bar = createBar(1)
	local PerHeaderModuleResult = PerHeaderModule(Contexts, function()
		-- upvalues: SignalsModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		
		return { get = Signal, set = Signal2 }
	end)
	local PerHeaderModuleResult1 = PerHeaderModule(Contexts, function(p2)
		-- upvalues: PerHeaderModuleResult (copy), SignalsModule (upval), Chrome (copy), Bar (copy)
		local PerHeaderModuleResultResult = PerHeaderModuleResult(p2)
		
		return SignalsModule.createComputed(function(p3)
			-- upvalues: Chrome (upval), p2 (copy), Bar (upval), PerHeaderModuleResultResult (copy)
			return if Chrome.activeHeaderKey(p3) == p2 then Bar.get(p3) else PerHeaderModuleResultResult.get(p3) or 1
		end)
	end)
	local IsBottom: boolean = Chrome.isNavBarVisible(false) and Chrome.navPlacement(false) == "bottom"
	local Bar1 = createBar(if IsBottom then 1 else 0)
	local IsBottom1: boolean = Chrome.isNavBarVisible(false) and Chrome.navPlacement(false) == "bottom"
	local v1 = false
	local Enabled = false
	local Flag = false
	local ShouldDisableHeaderScrollAway = false
	local IsContentHeightAbove = true
	local Flag1 = false
	local Effects = {}
	local Connection = nil
	
	local _ = function()
		-- upvalues: Connection (ref), Flag1 (ref), HeartbeatFunction (upval), SignalsExperimentalModule (upval), Bar (copy), Bar1 (copy)
		if Connection == nil and not Flag1 then
			Connection = HeartbeatFunction():Connect(function(p2)
				-- upvalues: SignalsExperimentalModule (upval), Bar (upval), Bar1 (upval), Connection (upval)
				local StepResult = false
				SignalsExperimentalModule.batch(function()
					-- upvalues: StepResult (ref), Bar (upval), p2 (copy), Bar1 (upval)
					StepResult = Bar.step(p2)
					StepResult = Bar1.step(p2) or StepResult
				end)
				
				if not StepResult and Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end)
			
			return
		end
	end
	
	local function show()
		-- upvalues: Bar (copy), IsBottom1 (ref), Bar1 (copy), Connection (ref), Flag1 (ref), HeartbeatFunction (upval), SignalsExperimentalModule (upval)
		Bar.springTo(1)
		
		if IsBottom1 then
			Bar1.springTo(1)
		end
		if Connection == nil then
			if Flag1 then return end
			Connection = HeartbeatFunction():Connect(function(p2)
				-- upvalues: SignalsExperimentalModule (upval), Bar (upval), Bar1 (upval), Connection (upval)
				local StepResult = false
				SignalsExperimentalModule.batch(function()
					-- upvalues: StepResult (ref), Bar (upval), p2 (copy), Bar1 (upval)
					StepResult = Bar.step(p2)
					StepResult = Bar1.step(p2) or StepResult
				end)
				
				if not StepResult and Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end)
		end
	end
	
	local _ = function(p2)
		-- upvalues: IsContentHeightAbove (ref), SignalsExperimentalModule (upval), IsBottom1 (ref), Bar1 (copy), ShouldDisableHeaderScrollAway (ref), Bar (copy)
		if IsContentHeightAbove then
			SignalsExperimentalModule.batch(function()
				-- upvalues: IsBottom1 (upval), Bar1 (upval), p2 (copy), ShouldDisableHeaderScrollAway (upval), Bar (upval)
				if IsBottom1 then
					Bar1.nudge(p2)
				end
				if not ShouldDisableHeaderScrollAway then
					Bar.nudge(p2)
				end
			end)
			
			return
		end
	end
	
	local function finishUp()
		-- upvalues: ShouldDisableHeaderScrollAway (ref), Bar (copy), IsBottom1 (ref), Bar1 (copy), Connection (ref), Flag1 (ref), HeartbeatFunction (upval), SignalsExperimentalModule (upval)
		if not ShouldDisableHeaderScrollAway then
			Bar.springTo(if Bar.get(false) < 0.5 then 0 else 1)
		end
		if IsBottom1 then
			Bar1.springTo(if Bar1.get(false) < 0.5 then 0 else 1)
		end
		if Connection == nil then
			if Flag1 then return end
			Connection = HeartbeatFunction():Connect(function(p2)
				-- upvalues: SignalsExperimentalModule (upval), Bar (upval), Bar1 (upval), Connection (upval)
				local StepResult = false
				SignalsExperimentalModule.batch(function()
					-- upvalues: StepResult (ref), Bar (upval), p2 (copy), Bar1 (upval)
					StepResult = Bar.step(p2)
					StepResult = Bar1.step(p2) or StepResult
				end)
				
				if not StepResult and Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end)
		end
	end
	
	local _ = function(): number
		-- upvalues: Chrome (copy)
		local v2 = Chrome.insetsOf(Chrome.activeHeaderKey(false))(false)
		local TopDelta = v2.top - v2.screenTop
		
		return if TopDelta > 0 then TopDelta else 50
	end
	
	local List = {}
	
	local function setListening(Value)
		-- upvalues: Enabled (ref), List (copy), Flag (ref), TouchStartedFunction (upval), TouchEndedFunction (upval), finishUp (copy)
		if Enabled == Value then return end
		Enabled = Value
		
		for _, Connection in List do
			Connection:Disconnect()
		end
		table.clear(List)
		Flag = false
		
		if Value then
			local UchStarted = TouchStartedFunction()
			local UchEnded = TouchEndedFunction()
			table.insert(List, UchStarted:Connect(function()
				-- upvalues: Flag (upval)
				Flag = true
			end))
			table.insert(List, UchEnded:Connect(function()
				-- upvalues: Flag (upval), finishUp (upval)
				if Flag then
					Flag = false
					finishUp()
				end
			end))
		end
	end
	
	local Name = nil
	local v2 = nil
	table.insert(Effects, SignalsModule.createEffect(function(p2)
		-- upvalues: Chrome (copy), v2 (ref), PerHeaderModuleResult (copy), Bar (copy), Shell (copy), Name (ref), v1 (ref), IsBottom1 (ref), Bar1 (copy), Connection (ref), Flag1 (ref), HeartbeatFunction (upval), SignalsExperimentalModule (upval), setListening (copy), ShouldDisableHeaderScrollAway (ref)
		local ActiveHeaderKeyResult = Chrome.activeHeaderKey(p2)
		
		if ActiveHeaderKeyResult ~= v2 then
			v2 = ActiveHeaderKeyResult
			local GetResult = PerHeaderModuleResult(ActiveHeaderKeyResult).get(false)
			
			if GetResult ~= nil then
				Bar.setTo(GetResult)
			end
		end
		local Name1 = Shell.active(p2).activePage.name
		local ScrollAwayResult = Chrome.scrollAway(p2)
		local ScrollAwayRulesResult = Chrome.scrollAwayRules(p2)
		
		if Chrome.isNavBarVisible(p2) and (Name1 ~= Name or ScrollAwayResult ~= v1) then
			Bar.springTo(1)
			
			if IsBottom1 then
				Bar1.springTo(1)
			end
			if Connection == nil and not Flag1 then
				Connection = HeartbeatFunction():Connect(function(p3)
					-- upvalues: SignalsExperimentalModule (upval), Bar (upval), Bar1 (upval), Connection (upval)
					local StepResult = false
					SignalsExperimentalModule.batch(function()
						-- upvalues: StepResult (ref), Bar (upval), p3 (copy), Bar1 (upval)
						StepResult = Bar.step(p3)
						StepResult = Bar1.step(p3) or StepResult
					end)
					
					if not StepResult and Connection then
						Connection:Disconnect()
						Connection = nil
					end
				end)
			end
		end
		Name = Name1
		v1 = ScrollAwayResult
		setListening(ScrollAwayResult and not ScrollAwayRulesResult.shouldDisableGlobalScrollAwayTouch)
		
		if ScrollAwayRulesResult.shouldDisableHeaderScrollAway and not ShouldDisableHeaderScrollAway then
			Bar.springTo(1)
			
			if Connection == nil and not Flag1 then
				Connection = HeartbeatFunction():Connect(function(p3)
					-- upvalues: SignalsExperimentalModule (upval), Bar (upval), Bar1 (upval), Connection (upval)
					local StepResult = false
					SignalsExperimentalModule.batch(function()
						-- upvalues: StepResult (ref), Bar (upval), p3 (copy), Bar1 (upval)
						StepResult = Bar.step(p3)
						StepResult = Bar1.step(p3) or StepResult
					end)
					
					if not StepResult and Connection then
						Connection:Disconnect()
						Connection = nil
					end
				end)
			end
		end
		ShouldDisableHeaderScrollAway = ScrollAwayRulesResult.shouldDisableHeaderScrollAway
	end))
	local v3 = nil
	table.insert(Effects, SignalsModule.createEffect(function(p2)
		-- upvalues: Bar (copy), Chrome (copy), PerHeaderModuleResult (copy), v3 (ref)
		local GetResult = Bar.get(p2)
		local ActiveHeaderKeyResult = Chrome.activeHeaderKey(p2)
		local PerHeaderModuleResultResult = PerHeaderModuleResult(ActiveHeaderKeyResult)
		
		if ActiveHeaderKeyResult ~= v3 then
			v3 = ActiveHeaderKeyResult
			
			if PerHeaderModuleResultResult.get(false) ~= nil then return end
		end
		PerHeaderModuleResultResult.set(GetResult)
	end))
	table.insert(Effects, SignalsModule.createEffect(function(p2)
		-- upvalues: Chrome (copy), IsBottom1 (ref), Bar1 (copy), Connection (ref), Flag1 (ref), HeartbeatFunction (upval), SignalsExperimentalModule (upval), Bar (copy)
		local IsBottom1: boolean = Chrome.isNavBarVisible(p2) and Chrome.navPlacement(p2) == "bottom"
		
		if IsBottom1 ~= IsBottom1 then
			IsBottom1 = IsBottom1
			Bar1.springTo(if IsBottom1 then 1 else 0)
			
			if Connection == nil then
				if Flag1 then return end
				Connection = HeartbeatFunction():Connect(function(p3)
					-- upvalues: SignalsExperimentalModule (upval), Bar (upval), Bar1 (upval), Connection (upval)
					local StepResult = false
					SignalsExperimentalModule.batch(function()
						-- upvalues: StepResult (ref), Bar (upval), p3 (copy), Bar1 (upval)
						StepResult = Bar.step(p3)
						StepResult = Bar1.step(p3) or StepResult
					end)
					
					if not StepResult and Connection then
						Connection:Disconnect()
						Connection = nil
					end
				end)
			end
		end
	end))
	table.insert(Effects, SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), Chrome (copy), IsContentHeightAbove (ref), v1 (ref), Bar (copy), IsBottom1 (ref), Bar1 (copy), Connection (ref), Flag1 (ref), HeartbeatFunction (upval), SignalsExperimentalModule (upval)
		local ScrollSourceResult = p1.scrollSource(p2)
		local IsContentHeightAbove1 = true
		
		if Chrome.scrollAwayRules(p2).shouldDisableGlobalScrollAwayTouch then
			IsContentHeightAbove1 = true
		elseif ScrollSourceResult then
			IsContentHeightAbove1 = ScrollSourceResult.getContentHeight(p2) > ScrollSourceResult.getViewportHeight(p2)
		end
		if IsContentHeightAbove1 == IsContentHeightAbove then return end
		IsContentHeightAbove = IsContentHeightAbove1
		
		if not IsContentHeightAbove1 and v1 then
			Bar.springTo(1)
			
			if IsBottom1 then
				Bar1.springTo(1)
			end
			if Connection == nil then
				if Flag1 then return end
				Connection = HeartbeatFunction():Connect(function(p3)
					-- upvalues: SignalsExperimentalModule (upval), Bar (upval), Bar1 (upval), Connection (upval)
					local StepResult = false
					SignalsExperimentalModule.batch(function()
						-- upvalues: StepResult (ref), Bar (upval), p3 (copy), Bar1 (upval)
						StepResult = Bar.step(p3)
						StepResult = Bar1.step(p3) or StepResult
					end)
					
					if not StepResult and Connection then
						Connection:Disconnect()
						Connection = nil
					end
				end)
			end
		end
	end))
	local v4 = nil
	local v5 = 0
	table.insert(Effects, SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), v4 (ref), v5 (ref), Enabled (ref), Bar (copy), IsBottom1 (ref), Bar1 (copy), Connection (ref), Flag1 (ref), HeartbeatFunction (upval), SignalsExperimentalModule (upval), Flag (ref), Chrome (copy), IsContentHeightAbove (ref), ShouldDisableHeaderScrollAway (ref)
		local ScrollSourceResult = p1.scrollSource(p2)
		
		if ScrollSourceResult == nil then
			v4 = nil
			
			return
		end
		local CanvasPosition: number = ScrollSourceResult.getCanvasPosition(p2)
		local IsScrollSourceResultMatch = ScrollSourceResult == v4
		local v6 = v5 - CanvasPosition
		v4 = ScrollSourceResult
		v5 = CanvasPosition
		
		if not Enabled then return end
		if CanvasPosition <= 0 then
			Bar.springTo(1)
			
			if IsBottom1 then
				Bar1.springTo(1)
			end
			if Connection == nil then
				if not Flag1 then
					Connection = HeartbeatFunction():Connect(function(p3)
						-- upvalues: SignalsExperimentalModule (upval), Bar (upval), Bar1 (upval), Connection (upval)
						local StepResult = false
						SignalsExperimentalModule.batch(function()
							-- upvalues: StepResult (ref), Bar (upval), p3 (copy), Bar1 (upval)
							StepResult = Bar.step(p3)
							StepResult = Bar1.step(p3) or StepResult
						end)
						
						if not StepResult and Connection then
							Connection:Disconnect()
							Connection = nil
						end
					end)
					
					return
				end
				return
			end
		elseif IsScrollSourceResultMatch and Flag and v6 ~= 0 then
			local v7 = Chrome.insetsOf(Chrome.activeHeaderKey(false))(false)
			local TopDelta = v7.top - v7.screenTop
			local v8 = v6 / (if TopDelta > 0 then TopDelta else 50)
			
			if not IsContentHeightAbove then return end
			SignalsExperimentalModule.batch(function()
				-- upvalues: IsBottom1 (upval), Bar1 (upval), v8 (copy), ShouldDisableHeaderScrollAway (upval), Bar (upval)
				if IsBottom1 then
					Bar1.nudge(v8)
				end
				if not ShouldDisableHeaderScrollAway then
					Bar.nudge(v8)
				end
			end)
		end
	end))
	table.insert(Effects, SignalsModule.createEffect(function(p2)
		-- upvalues: Bar (copy), Chrome (copy), ChromeLayoutOfFunction (copy), Shell (copy)
		local GetResult: number = Bar.get(p2)
		local ScrollAwayResult = Chrome.scrollAway(p2) or GetResult < 1
		local v6 = Chrome.insetsOf(Chrome.activeHeaderKey(p2))(p2)
		local Pinned = v6.pinned
		ChromeLayoutOfFunction(Shell.active(p2).activePage.key).setLiveHeight(if ScrollAwayResult then Pinned + GetResult * (v6.top - v6.screenTop - Pinned) else nil)
	end))
	
	return {
		getHeaderRatio = Bar.get,
		headerRatioOf = PerHeaderModuleResult1,
		getFooterRatio = Bar1.get,
		show = show,
		dragBy = function(p2)
			-- upvalues: v1 (ref), Chrome (copy), IsContentHeightAbove (ref), SignalsExperimentalModule (upval), IsBottom1 (ref), Bar1 (copy), ShouldDisableHeaderScrollAway (ref), Bar (copy)
			if v1 then
				local v6 = Chrome.insetsOf(Chrome.activeHeaderKey(false))(false)
				local TopDelta = v6.top - v6.screenTop
				local v7 = p2 / (if TopDelta > 0 then TopDelta else 50)
				
				if not IsContentHeightAbove then return end
				SignalsExperimentalModule.batch(function()
					-- upvalues: IsBottom1 (upval), Bar1 (upval), v7 (copy), ShouldDisableHeaderScrollAway (upval), Bar (upval)
					if IsBottom1 then
						Bar1.nudge(v7)
					end
					if not ShouldDisableHeaderScrollAway then
						Bar.nudge(v7)
					end
				end)
			end
		end,
		release = function()
			-- upvalues: v1 (ref), finishUp (copy)
			if v1 then
				finishUp()
			end
		end,
		destroy = function()
			-- upvalues: Flag1 (ref), Enabled (ref), List (copy), Flag (ref), Effects (copy), Connection (ref)
			Flag1 = true
			
			if Enabled ~= false then
				Enabled = false
				
				for _, Connection1 in List do
					Connection1:Disconnect()
				end
				table.clear(List)
				Flag = false
			end
			for _, effect in Effects do
				effect()
			end
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
	}
end