local Parent = script:FindFirstAncestor("PageRuntime").Parent
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local HostScopeModule = require(Parent.Host.HostScope)
local PageRuntimeErrorsModule = require(script.Parent.Generated.PageRuntimeErrors)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local ViewModelTreeModule = require(script.Parent.ViewModelTree)
local FocusRuleOfModule = require(script.Parent.focusRuleOf)
local SourceProbeModule = require(script.Parent.sourceProbe)
local PageRuntime = require(Parent.Host.createLogger)("PageRuntime")
local Frozen = table.freeze({})
local UNCHANGING = SourceProbeModule.UNCHANGING
local PageRuntimeEnclosingCheck = HostScopeModule.declare("PageRuntime.enclosingCheck", function()
	return { watcher = nil, source = nil }
end)

local function _(Tbl)
	-- upvalues: Frozen (copy)
	setmetatable(Tbl, Frozen)
	table.freeze(Tbl)
	
	return Tbl
end

local Tbl = {}
setmetatable(Tbl, Frozen)
table.freeze(Tbl)

local _ = function(p1): boolean
	-- upvalues: Frozen (copy)
	return p1 ~= nil and getmetatable(p1) == Frozen
end

local function resolve(ParentRecordOfResult, p1, p2)
	-- upvalues: FocusRuleOfModule (copy), ViewModelTreeModule (copy), resolve (copy)
	p2[ParentRecordOfResult] = true
	local FocusRuleOfModuleResult = FocusRuleOfModule(ParentRecordOfResult, p1)
	
	if FocusRuleOfModuleResult == nil then
		return nil
	end
	if FocusRuleOfModuleResult.ready ~= nil and not FocusRuleOfModuleResult.ready(p1) then
		return nil
	end
	if FocusRuleOfModuleResult.self then
		return ParentRecordOfResult.viewModel
	end
	local function consider(TargetResult)
		-- upvalues: FocusRuleOfModuleResult (copy), p1 (copy), ParentRecordOfResult (copy), ViewModelTreeModule (upval), p2 (copy), FocusRuleOfModule (upval), resolve (upval)
		if TargetResult == nil then
			return nil
		elseif FocusRuleOfModuleResult.eligible == nil or FocusRuleOfModuleResult.eligible(TargetResult, p1) then
			local Owned = ParentRecordOfResult.owned
			local ParentRecordOfResult1 = if type(TargetResult) == "table" then if Owned == nil or Owned[TargetResult] == nil then ViewModelTreeModule.parentRecordOf(TargetResult) else Owned[TargetResult] else nil
			
			return if ParentRecordOfResult1 == nil or p2[ParentRecordOfResult1] or FocusRuleOfModule(ParentRecordOfResult1, p1) == nil then TargetResult else resolve(ParentRecordOfResult1, p1, p2)
		else
			return nil
		end
	end
	
	if FocusRuleOfModuleResult.target ~= nil then
		return consider(FocusRuleOfModuleResult.target(p1))
	end
	local FromFunction = FocusRuleOfModuleResult.from
	
	if FromFunction == nil then
		return nil
	end
	local ConsiderResult = nil
	for _, value in FromFunction(p1) do
		ConsiderResult = consider(value.viewModel)
		
		if ConsiderResult ~= nil then
			return ConsiderResult
		end
	end
	return nil
end

local function inheritedFor(p3, ContentWidth)
	local Inherited = p3.inherited
	local Page = Inherited.page
	
	if ContentWidth == nil or Page == nil then
		return Inherited
	else
		local config = {
			scrollStore = Page.scrollStore,
			pullToRefresh = Page.pullToRefresh,
			registrations = Page.registrations,
			layoutStore = Page.layoutStore,
			replacesBody = Page.replacesBody,
			contentWidth = ContentWidth,
			canvasPadding = Page.canvasPadding,
			canvasMargin = Page.canvasMargin,
			contentHeight = Page.contentHeight,
			showLoading = Page.showLoading,
			hasWaitedForLoading = Page.hasWaitedForLoading
		}
		local Copy = table.clone(Inherited)
		Copy.page = table.freeze(config)
		Copy.contextShared = nil
		
		return Copy
	end
end

local _ = function(p3, p4, p5, p6, p7, p8)
	return p3.inherited.create(p3, p4, p5, p6, p7, p8)
end

local _ = function(p3)
	-- upvalues: SourceProbeModule (copy)
	local TrackResult, TrackResult2 = SourceProbeModule.track(p3, false)
	
	return TrackResult, TrackResult2 ~= nil
end

local _ = function(Callback, p3, p4, p5)
	-- upvalues: SignalsModule (copy), PageRuntime (copy), PageRuntimeErrorsModule (copy), TypedTutilsModule (copy)
	local CallbackResult = Callback(false)
	
	return SignalsModule.createComputed(function(p6)
		-- upvalues: Callback (copy), p3 (copy), p4 (copy), CallbackResult (ref), p5 (copy), PageRuntime (upval), PageRuntimeErrorsModule (upval)
		local v1 = Callback(p6)
		
		if v1 == nil or p3 ~= nil and p3(v1) ~= p4 then
			if v1 == nil and p5 ~= nil then
				PageRuntime.warning(p5)
				PageRuntimeErrorsModule.report("child", p5, { source = "PageRuntime.child" })
			end
		else
			CallbackResult = v1
		end
		return CallbackResult
	end, TypedTutilsModule.shallowEqual)
end

local _ = function(Callback, p3, p4)
	local CallbackResult = Callback(false)
	
	return function(p5)
		-- upvalues: Callback (copy), p3 (copy), p4 (copy), CallbackResult (ref)
		local v1 = Callback(p5)
		
		if v1 ~= nil and (p3 == nil or p3(v1) == p4) then
			CallbackResult = v1
		end
		return CallbackResult
	end
end

local _ = function(p3, EnclosingSource, EnclosingSource1, p4)
	local EnclosingWatcher = p3.enclosingWatcher
	
	if EnclosingWatcher == nil or p4 then
		return p3
	end
	local OptionalSlots = EnclosingWatcher.optionalSlots
	local EnclosingSource2 = p3.enclosingSource
	local VersionSource = if OptionalSlots == nil then nil else OptionalSlots.versionSource
	
	if (EnclosingSource == nil or EnclosingSource == EnclosingSource2 or EnclosingSource == VersionSource) and (EnclosingSource1 == nil or EnclosingSource1 == EnclosingSource2 or EnclosingSource1 == VersionSource) then
		return EnclosingWatcher
	else
		return p3
	end
end

local function build(p3, p4, Computed, p5)
	-- upvalues: PageRuntime (copy), PageRuntimeErrorsModule (copy)
	local v1 = nil
	local v2 = nil
	local Success, Result = pcall(function()
		-- upvalues: v1 (ref), v2 (ref), p3 (copy), p4 (copy), Computed (copy), p5 (copy)
		v1, v72 = p3.inherited.create(p3, p4, Computed, nil, nil, p5)
	end)
	
	if Success then
		return v1, v2
	else
		PageRuntime.warning(`context.createChild({p4.name}): {tostring(Result)}`)
		PageRuntimeErrorsModule.report("child", tostring(Result), { source = "PageRuntime.child" })
		
		return nil, nil
	end
end

local _ = function(p3, p4)
	-- upvalues: PageRuntime (copy), PageRuntimeErrorsModule (copy)
	PageRuntime.warning(`context.createChild({p3}): {tostring(p4)}`)
	PageRuntimeErrorsModule.report("child", tostring(p4), { source = "PageRuntime.child" })
end

local v1 = nil

local function v28(Callback: (any) -> ())
	-- upvalues: UNCHANGING (copy), v1 (copy)
	if Callback then
		Callback(UNCHANGING)
	end
	return v1
end

local v2 = true

local function v30(Callback: (any) -> ())
	-- upvalues: UNCHANGING (copy), v2 (copy)
	if Callback then
		Callback(UNCHANGING)
	end
	return v2
end

local function DEAD_CHECK(_): boolean
	return false
end

local function compact(OptionalSlots)
	-- upvalues: DEAD_CHECK (copy)
	if OptionalSlots.dead == 0 then return end
	local Checks = OptionalSlots.checks
	local Count = 0
	
	for i = 1, #Checks do
		local Check = Checks[i]
		
		if Check ~= DEAD_CHECK then
			Count += 1
			Checks[Count] = Check
		end
	end
	for i1 = #Checks, Count + 1, -1 do
		Checks[i1] = nil
	end
	OptionalSlots.dead = 0
end

local function watch(p3, Callback: (any) -> ())
	-- upvalues: SignalsModule (copy), SourceProbeModule (copy), compact (copy)
	local OptionalSlots = p3.optionalSlots
	
	if OptionalSlots == nil then
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local OptionalSlots1 = {
			running = nil,
			dead = 0,
			checks = { Callback },
			version = Signal,
			versionSource = SourceProbeModule.onlySourceOf(Signal),
			setVersion = Signal2
		}
		p3.optionalSlots = OptionalSlots1
		local Checks = OptionalSlots1.checks
		p3.scope.effect(function(Running)
			-- upvalues: Signal (copy), OptionalSlots1 (copy), Checks (copy), compact (upval)
			Signal(Running)
			OptionalSlots1.running = Running
			local v3 = 1e999
			local Count = 0
			while Count < #Checks do
				Count += 1
				local v4 = 0
				local Count1 = 1
				while Count1 <= #Checks and Count1 <= v3 do
					if Checks[Count1](Running) then
						v4 = Count1
					end
					Count1 += 1
				end
				v3 = v4 - 1
				
				if v3 < 1 then break end
			end
			OptionalSlots1.running = nil
			compact(OptionalSlots1)
		end)
		
		return
	end
	table.insert(OptionalSlots.checks, Callback)
	local Running = OptionalSlots.running
	
	if Running == nil then
		Callback(false)
		OptionalSlots.setVersion(OptionalSlots.version(false) + 1)
		
		return
	else
		Callback(Running)
	end
end

local _ = function(OptionalSlots, Value)
	-- upvalues: DEAD_CHECK (copy), compact (copy)
	local FoundIndex: number? = table.find(OptionalSlots.checks, Value)
	
	if FoundIndex == nil then return end
	OptionalSlots.checks[FoundIndex] = DEAD_CHECK
	OptionalSlots.dead += 1
	
	if OptionalSlots.running == nil then
		compact(OptionalSlots)
	end
end

local function single(p4, p5, Callback, p6, p7)
	-- upvalues: inheritedFor (copy), SourceProbeModule (copy), UNCHANGING (copy), build (copy), PageRuntime (copy), PageRuntimeErrorsModule (copy), SignalsExperimentalModule (copy), SignalsModule (copy), TypedTutilsModule (copy), Frozen (copy), PageRuntimeEnclosingCheck (copy), watch (copy), DEAD_CHECK (copy), compact (copy)
	local KeyFunction = p5.key
	local InheritedForResult = inheritedFor(p4, if p7 then p7.contentWidth else nil)
	local TrackResult, TrackResult2, TrackResult3, TrackResult4, TrackResult5 = SourceProbeModule.track(Callback, false)
	
	if TrackResult2 ~= nil then
		if KeyFunction == nil and not p6 then
			local Message: string = `context.createChild({p5.name}): inputs are nil; use context.createOptionalChild`
			
			if TrackResult == nil then
				PageRuntime.warning(Message)
				PageRuntimeErrorsModule.report("child", Message, { source = "PageRuntime.child" })
				local v3 = nil
				
				return function(Callback: (any) -> ())
					-- upvalues: UNCHANGING (upval), v3 (copy)
					if Callback then
						Callback(UNCHANGING)
					end
					return v3
				end
			else
				local Computed = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: Computed (ref), build (upval), p4 (copy), p5 (copy), Callback (copy), Message (copy), SignalsModule (upval), PageRuntime (upval), PageRuntimeErrorsModule (upval), TypedTutilsModule (upval), InheritedForResult (copy)
					local CallbackResult = Callback(false)
					local Callback1 = nil
					local v4 = true
					Computed = build(p4, p5, SignalsModule.createComputed(function(p8)
						-- upvalues: Callback (copy), Callback1 (copy), v4 (copy), CallbackResult (ref), Message (copy), PageRuntime (upval), PageRuntimeErrorsModule (upval)
						local v5 = Callback(p8)
						
						if v5 == nil or Callback1 ~= nil and Callback1(v5) ~= v4 then
							if v5 == nil and Message ~= nil then
								PageRuntime.warning(Message)
								PageRuntimeErrorsModule.report("child", Message, { source = "PageRuntime.child" })
							end
						else
							CallbackResult = v5
						end
						return CallbackResult
					end, TypedTutilsModule.shallowEqual), InheritedForResult)
				end)
				local Computed1 = Computed
				
				return function(Callback: (any) -> ())
					-- upvalues: UNCHANGING (upval), Computed1 (copy)
					if Callback then
						Callback(UNCHANGING)
					end
					return Computed1
				end
			end
		else
			local Computed = nil
			local IsMetaMatch: boolean = p7 ~= nil and getmetatable(p7) == Frozen
			local v4 = TrackResult4 ~= nil or TrackResult5
			local EnclosingWatcher = p4.enclosingWatcher
			local v5 = nil
			
			if EnclosingWatcher == nil or v4 then
				v5 = p4
			else
				local OptionalSlots = EnclosingWatcher.optionalSlots
				local EnclosingSource = p4.enclosingSource
				local VersionSource = if OptionalSlots == nil then nil else OptionalSlots.versionSource
				v5 = if (TrackResult2 == nil or TrackResult2 == EnclosingSource or TrackResult2 == VersionSource) and (TrackResult3 == nil or TrackResult3 == EnclosingSource or TrackResult3 == VersionSource) then EnclosingWatcher else p4
			end
			v4 = nil
			
			local function identityOf(p8)
				-- upvalues: IsMetaMatch (copy), SourceProbeModule (upval), Callback (copy), v4 (ref), Computed (ref), KeyFunction (copy)
				local TrackResult = nil
				if IsMetaMatch then
					local TrackResult2, TrackResult3, _, TrackResult5
					TrackResult, TrackResult2, TrackResult3, _, TrackResult5 = SourceProbeModule.track(Callback, p8)
					v4 = if TrackResult3 == nil and not TrackResult5 then TrackResult2 else nil
				else
					TrackResult = if Computed == nil then Callback(p8) else Computed(p8)
				end
				if TrackResult == nil then
					Computed = nil
					
					return nil
				else
					return KeyFunction == nil or KeyFunction(TrackResult)
				end
			end
			
			local v6 = nil
			local v7 = nil
			local v8 = nil
			local Flag = false
			local Callback2 = nil
			
			local function check(p8): boolean
				-- upvalues: identityOf (copy), p5 (copy), PageRuntime (upval), PageRuntimeErrorsModule (upval), Computed (ref), IsMetaMatch (copy), Callback (copy), Callback2 (ref), v7 (ref), v6 (ref), SignalsExperimentalModule (upval), p6 (copy), SignalsModule (upval), v8 (ref), Flag (ref), TypedTutilsModule (upval), v4 (ref), SourceProbeModule (upval), PageRuntimeEnclosingCheck (upval), v5 (copy), build (upval), p4 (copy), KeyFunction (copy), InheritedForResult (copy)
				local Success, Result = pcall(identityOf, p8)
				
				if not Success then
					PageRuntime.warning(`context.createChild({p5.name}): {tostring(Result)}`)
					PageRuntimeErrorsModule.report("child", tostring(Result), { source = "PageRuntime.child" })
					
					if Computed ~= nil and not IsMetaMatch then
						pcall(Callback, p8)
					end
					return false
				elseif Callback2 == nil or Result ~= v7 then
					local v9 = v6
					SignalsExperimentalModule.batch(function()
						-- upvalues: Callback2 (upval), v7 (upval), Result (copy), p6 (upval), p5 (upval), PageRuntime (upval), PageRuntimeErrorsModule (upval), v6 (upval), Computed (upval), IsMetaMatch (upval), Callback (upval), SignalsModule (upval), v8 (upval), Flag (upval), TypedTutilsModule (upval), v4 (upval), SourceProbeModule (upval), PageRuntimeEnclosingCheck (upval), v5 (upval), build (upval), p4 (upval), KeyFunction (upval), InheritedForResult (upval), v9 (copy)
						if Callback2 ~= nil then
							Callback2()
							Callback2 = nil
						end
						v7 = Result
						
						if Result == nil then
							if not p6 then
								local Message: string = `context.createChild({p5.name}): inputs are nil; use context.createOptionalChild`
								PageRuntime.warning(Message)
								PageRuntimeErrorsModule.report("child", Message, { source = "PageRuntime.child" })
							end
							v6 = nil
						else
							if Computed == nil and IsMetaMatch then
								Computed = Callback
							elseif Computed == nil then
								Computed = SignalsModule.createComputed(function(p9)
									-- upvalues: Callback (upval), v8 (upval), Flag (upval), p5 (upval), PageRuntime (upval), PageRuntimeErrorsModule (upval), v6 (upval)
									local Success, Result = pcall(Callback, p9)
									
									if Success then
										v8 = Result
										
										return v8
									end
									if Flag then
										error(Result, 0)
									end
									PageRuntime.warning(`context.createChild({p5.name}): {tostring(Result)}`)
									PageRuntimeErrorsModule.report("child", tostring(Result), { source = "PageRuntime.child" })
									
									return if v6 == nil then nil else v8
								end, TypedTutilsModule.shallowEqual)
							end
							local Callback1 = Computed
							local v10 = true
							local Source = v4
							
							if not IsMetaMatch then
								Flag = true
								local Success, Result1 = pcall(SourceProbeModule.onlySourceOf, Callback1)
								Flag = false
								v10 = Success
								
								if Success then
									Source = Result1
								else
									Computed = nil
									PageRuntime.warning(`context.createChild({p5.name}): {tostring(Result1)}`)
									PageRuntimeErrorsModule.report("child", tostring(Result1), { source = "PageRuntime.child" })
								end
							end
							if v10 then
								local GetResult = PageRuntimeEnclosingCheck.get()
								local Watcher = GetResult.watcher
								local Source1 = GetResult.source
								GetResult.watcher = if Source == nil then nil else v5
								GetResult.source = Source
								local CallbackResult = Callback1(false)
								local BuildResult, BuildResult2 = build(p4, p5, function(p9)
									-- upvalues: Callback1 (copy), KeyFunction (copy), Result (copy), CallbackResult (ref)
									local v11 = Callback1(p9)
									
									if v11 ~= nil and (KeyFunction == nil or KeyFunction(v11) == Result) then
										CallbackResult = v11
									end
									return CallbackResult
								end, InheritedForResult)
								GetResult.watcher = Watcher
								GetResult.source = Source1
								Callback2 = BuildResult2
								v6 = BuildResult
							else
								v6 = nil
							end
						end
						if v6 ~= v9 then
							local OptionalSlots = v5.optionalSlots
							OptionalSlots.setVersion(OptionalSlots.version(false) + 1)
						end
					end)
					
					return v6 ~= v9
				else
					return false
				end
			end
			
			watch(v5, check)
			
			if v5 ~= p4 then
				p4.scope.onDispose(function()
					-- upvalues: v5 (copy), check (copy), DEAD_CHECK (upval), compact (upval)
					local OptionalSlots = v5.optionalSlots
					local FoundIndex: number? = table.find(OptionalSlots.checks, check)
					
					if FoundIndex == nil then return end
					OptionalSlots.checks[FoundIndex] = DEAD_CHECK
					OptionalSlots.dead += 1
					
					if OptionalSlots.running == nil then
						compact(OptionalSlots)
					end
				end)
			end
			return function(p8)
				-- upvalues: v5 (copy), v6 (ref)
				if p8 then
					v5.optionalSlots.version(p8)
				end
				return v6
			end
		end
	elseif TrackResult == nil then
		assert(p6, `context.createChild({p5.name}): inputs are nil; use context.createOptionalChild`)
		local v9 = nil
		
		return function(Callback: (any) -> ())
			-- upvalues: UNCHANGING (upval), v9 (copy)
			if Callback then
				Callback(UNCHANGING)
			end
			return v9
		end
	else
		local BuildResult = build(p4, p5, function(Callback: (any) -> ())
			-- upvalues: UNCHANGING (upval), TrackResult (copy)
			if Callback then
				Callback(UNCHANGING)
			end
			return TrackResult
		end, InheritedForResult)
		
		return function(Callback: (any) -> ())
			-- upvalues: UNCHANGING (upval), BuildResult (copy)
			if Callback then
				Callback(UNCHANGING)
			end
			return BuildResult
		end
	end
end

local function NOOP() end

local function lazy(p4, p5, Callback1, p6)
	-- upvalues: NOOP (copy), SourceProbeModule (copy), SignalsModule (copy), TypedTutilsModule (copy), UNCHANGING (copy), inheritedFor (copy), SignalsExperimentalModule (copy), build (copy)
	assert(p5.key == nil, `context.createLazyChild({p5.name}): a keyed definition needs createChild or createOptionalChild`)
	local v3 = nil
	local v4 = nil
	local Count = 0
	local v5 = nil
	local Callback = nil
	
	local function _()
		-- upvalues: v5 (ref), Callback (ref)
		local Callback1 = v5
		
		if Callback1 ~= nil then
			Callback(Callback1(false) + 1)
		end
	end
	
	return function(p7)
		-- upvalues: v5 (ref), Callback (ref), SignalsModule (upval), v3 (ref)
		if p7 then
			local Callback1: (any) -> () = v5
			
			if Callback1 == nil then
				local Signal, Signal2 = SignalsModule.createSignal(0)
				Callback = Signal2
				Callback1 = Signal
				v5 = Callback1
			end
			Callback1(p7)
		end
		return v3
	end, function()
		-- upvalues: p4 (copy), NOOP (upval), Count (ref), v4 (ref), Callback1 (copy), SourceProbeModule (upval), SignalsModule (upval), TypedTutilsModule (upval), UNCHANGING (upval), inheritedFor (upval), p6 (copy), SignalsExperimentalModule (upval), v3 (ref), build (upval), p5 (copy), v5 (ref), Callback (ref)
		if p4.hasBeenDisposed then
			return NOOP
		end
		Count += 1
		
		if v4 == nil then
			local TrackResult, TrackResult2 = SourceProbeModule.track(Callback1, false)
			local HasTrackResult = TrackResult2 ~= nil
			local Computed = if HasTrackResult then SignalsModule.createComputed(function(p7)
				-- upvalues: Callback1 (upval)
				return Callback1(p7)
			end, TypedTutilsModule.shallowEqual) else function(Callback: (any) -> ())
				-- upvalues: UNCHANGING (upval), TrackResult (copy)
				if Callback then
					Callback(UNCHANGING)
				end
				return TrackResult
			end
			local InheritedForResult = inheritedFor(p4, if p6 then p6.contentWidth else nil)
			SignalsExperimentalModule.batch(function()
				-- upvalues: v3 (upval), v4 (upval), build (upval), p4 (upval), p5 (upval), Computed (copy), InheritedForResult (copy), v5 (upval), Callback (upval)
				v3, v142 = build(p4, p5, Computed, InheritedForResult)
				local Callback1 = v5
				
				if Callback1 ~= nil then
					Callback(Callback1(false) + 1)
				end
			end)
		end
		local Flag = false
		
		return function()
			-- upvalues: Flag (ref), Count (upval), v4 (upval), v3 (upval), SignalsExperimentalModule (upval), v5 (upval), Callback (upval)
			if Flag then return end
			Flag = true
			Count -= 1
			local Callback1 = v4
			
			if Count == 0 and Callback1 ~= nil then
				v4 = nil
				v3 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: Callback1 (copy), v5 (upval), Callback (upval)
					Callback1()
					local Callback2 = v5
					
					if Callback2 ~= nil then
						Callback(Callback2(false) + 1)
					end
				end)
			end
		end
	end
end

local _ = function(p4, p5)
	local t = {}
	
	for i = 1, p5 do
		t[i] = p4[i]
	end
	return t
end

local _ = function(p6, p7)
	-- upvalues: TypedTutilsModule (copy)
	return TypedTutilsModule.shallowEqual(p6, p7)
end

local function indexedChildren(p6, p7, p8)
	-- upvalues: PageRuntime (copy), PageRuntimeErrorsModule (copy), inheritedFor (copy), SignalsModule (copy), TypedTutilsModule (copy), SignalsExperimentalModule (copy)
	local Frozens = {}
	local t = {}
	local t1 = {}
	local t2 = {}
	local InputsResults = {}
	local t3 = {}
	local Tbl = {}
	local Tbl1 = {}
	local HasLazy = p8.lazy ~= nil
	local AttachedAtFunction = p8.attachedAt
	
	if p8.attached ~= nil or p8.mounts ~= nil then
		PageRuntime.warning("createChildren with identity \"index\" takes attachedAt, not attached or mounts: they are ignored")
		PageRuntimeErrorsModule.report("children", "createChildren with identity \"index\" takes attachedAt, not attached or mounts: they are ignored", { source = "PageRuntime.children" })
	end
	local InheritedForResult = inheritedFor(p6, p8.contentWidth)
	local t4 = {}
	local t5 = {}
	local Flag = false
	local Flag1 = false
	local List = {}
	local Flag2 = false
	local Flag3 = false
	local v3 = nil
	local Callback = nil
	
	local function _(p9)
		-- upvalues: p8 (copy)
		local DefinitionFunction = p8.definition
		
		return if typeof(DefinitionFunction) == "function" then DefinitionFunction(p9) else DefinitionFunction
	end
	
	local _ = function(p9, p10)
		local KeyFunction = p9.key
		
		return if KeyFunction == nil then nil else KeyFunction(p10)
	end
	
	local _ = function(Key)
		-- upvalues: t (copy), Frozens (copy), t2 (copy), t1 (copy), InputsResults (copy), t3 (copy), Flag (ref)
		local Entry: () -> () = t[Key]
		Frozens[Key] = nil
		t[Key] = nil
		t2[Key] = nil
		t1[Key] = nil
		InputsResults[Key] = nil
		t3[Key] = nil
		Flag = true
		
		if Entry ~= nil then
			Entry()
		end
	end
	
	local function createItem(Key)
		-- upvalues: t4 (ref), Tbl1 (copy), Tbl (copy), p8 (copy), InputsResults (copy), t3 (copy), SignalsModule (upval), Callback (ref), TypedTutilsModule (upval), AttachedAtFunction (copy), p6 (copy), InheritedForResult (copy), Frozens (copy), t (copy), t1 (copy), t2 (copy), Flag (ref)
		local Entry = t4[Key]
		
		if Entry == nil then
			return nil
		end
		if Tbl1[Key] then
			return nil
		end
		Tbl1[Key] = true
		local Entry1 = Tbl[Key]
		Tbl[Key] = nil
		
		if Entry1 == nil then
			Entry1 = p8.inputs(Entry, Key)
		end
		if Entry1 == nil then
			return nil
		end
		Tbl1[Key] = nil
		local DefinitionFunction = p8.definition
		local DefinitionResult = if typeof(DefinitionFunction) == "function" then DefinitionFunction(Entry) else DefinitionFunction
		local KeyFunction = DefinitionResult.key
		local KeyResult = if KeyFunction == nil then nil else KeyFunction(Entry1)
		local InputsResult = Entry1
		InputsResults[Key] = Entry1
		local t6 = {}
		t3[Key] = t6
		local Text = tostring(Key)
		local CreateResult, CreateResult2 = p6.inherited.create(p6, DefinitionResult, SignalsModule.createComputed(function(p9)
			-- upvalues: Callback (upval), t3 (upval), Key (copy), t6 (copy), InputsResults (upval), InputsResult (ref)
			Callback(p9)
			local InputsResult1 = if t3[Key] == t6 then InputsResults[Key] else nil
			
			if InputsResult1 ~= nil then
				InputsResult = InputsResult1
			end
			return InputsResult
		end, TypedTutilsModule.shallowEqual), if AttachedAtFunction == nil then nil else function(p9)
			-- upvalues: AttachedAtFunction (upval), Key (copy)
			return AttachedAtFunction(Key, p9)
		end, Text, InheritedForResult)
		local Frozen = table.freeze({ identity = Text, viewModel = CreateResult })
		Frozens[Key] = Frozen
		t[Key] = CreateResult2
		t1[Key] = DefinitionResult
		
		if KeyResult ~= nil then
			t2[Key] = KeyResult
		end
		Flag = true
		
		return Frozen
	end
	
	local function reconcileOnce(p9)
		-- upvalues: p7 (copy), List (ref), t4 (ref), HasLazy (copy), p6 (copy), v3 (ref), Flag3 (ref), Flag1 (ref), SignalsExperimentalModule (upval), Tbl1 (copy), Frozens (copy), t (copy), t2 (copy), t1 (copy), InputsResults (copy), t3 (copy), Flag (ref), p8 (copy), Tbl (copy), AttachedAtFunction (copy), createItem (copy), TypedTutilsModule (upval), t5 (ref)
		local Success, Result = pcall(p7, p9)
		
		if not Success then
			table.insert(List, Result)
			
			return
		end
		t4 = Result
		local NoHasLazy = not HasLazy or p6.attached(p9)
		local IsNotTMatch = v3 ~= t4
		
		if IsNotTMatch then
			Flag3 = true
		end
		v3 = t4
		Flag1 = true
		SignalsExperimentalModule.batch(function()
			-- upvalues: t4 (upval), IsNotTMatch (copy), Tbl1 (upval), Frozens (upval), t (upval), t2 (upval), t1 (upval), InputsResults (upval), t3 (upval), Flag (upval), p8 (upval), List (upval), Tbl (upval), NoHasLazy (copy), AttachedAtFunction (upval), p9 (copy), createItem (upval), TypedTutilsModule (upval), t5 (upval)
			local Success, Result = pcall(function()
				-- upvalues: t4 (upval), IsNotTMatch (upval), Tbl1 (upval), Frozens (upval), t (upval), t2 (upval), t1 (upval), InputsResults (upval), t3 (upval), Flag (upval), p8 (upval), List (upval), Tbl (upval), NoHasLazy (upval), AttachedAtFunction (upval), p9 (upval), createItem (upval), TypedTutilsModule (upval), t5 (upval)
				local CountT4 = #t4
				
				if IsNotTMatch then
					table.clear(Tbl1)
					
					for frozen in Frozens do
						local Entry = t4[frozen]
						
						if Entry == nil then
							local Entry1: () -> () = t[frozen]
							Frozens[frozen] = nil
							t[frozen] = nil
							t2[frozen] = nil
							t1[frozen] = nil
							InputsResults[frozen] = nil
							t3[frozen] = nil
							Flag = true
							
							if Entry1 ~= nil then
								Entry1()
								continue
							end
							continue
						end
						local Success, Result = pcall(p8.inputs, Entry, frozen)
						
						if not Success then
							table.insert(List, Result)
							Result = nil
						end
						local DefinitionResult = nil
						if Result == nil then
							DefinitionResult = nil
						else
							local DefinitionFunction = p8.definition
							DefinitionResult = if typeof(DefinitionFunction) == "function" then DefinitionFunction(Entry) else DefinitionFunction
						end
						if Result ~= nil and DefinitionResult ~= nil and t1[frozen] == DefinitionResult then
							local KeyFunction = DefinitionResult.key
							
							if t2[frozen] == (if KeyFunction == nil then nil else KeyFunction(Result)) then
								InputsResults[frozen] = Result
								continue
							end
						end
						Tbl1[frozen] = Result == nil
						Tbl[frozen] = Result
						local Entry2: () -> () = t[frozen]
						Frozens[frozen] = nil
						t[frozen] = nil
						t2[frozen] = nil
						t1[frozen] = nil
						InputsResults[frozen] = nil
						t3[frozen] = nil
						Flag = true
						
						if Entry2 ~= nil then
							Entry2()
						end
					end
				end
				if NoHasLazy then
					for i = 1, CountT4 do
						if Frozens[i] == nil and (AttachedAtFunction == nil or AttachedAtFunction(i, p9)) then
							local Success1, Result1 = pcall(createItem, i)
							
							if not Success1 then
								table.insert(List, Result1)
							end
						end
					end
				end
				if Flag then
					Flag = false
					local List1 = {}
					
					for i1 = 1, CountT4 do
						local Frozen = Frozens[i1]
						
						if Frozen ~= nil then
							table.insert(List1, Frozen)
						end
					end
					if not TypedTutilsModule.shallowEqual(t5, List1) then
						t5 = List1
					end
				end
			end)
			
			if not Success then
				table.insert(List, Result)
			end
		end)
		table.clear(Tbl)
		Flag1 = false
	end
	
	Callback = SignalsModule.createComputed(function(p10)
		-- upvalues: Flag1 (ref), Flag2 (ref), p7 (copy), t5 (ref), Flag3 (ref), reconcileOnce (copy)
		if Flag1 then
			Flag2 = true
			pcall(p7, p10)
			
			return t5
		end
		Flag3 = false
		local Count = 0
		repeat
			Flag2 = false
			Count += 1
			reconcileOnce(p10)
		until not Flag2 or Count >= 2
		Flag2 = false
		
		return t5
	end, function(p10, p11)
		-- upvalues: List (ref), Flag3 (ref), TypedTutilsModule (upval)
		return #List == 0 and (not Flag3 and TypedTutilsModule.shallowEqual(p10, p11))
	end)
	
	local function report()
		-- upvalues: List (ref), PageRuntime (upval), PageRuntimeErrorsModule (upval)
		local List1 = List
		List = {}
		
		for _, value in List1 do
			PageRuntime.warning(`context.createChildren: {tostring(value)}`)
			PageRuntimeErrorsModule.report("children", tostring(value), { source = "PageRuntime.children" })
		end
	end
	
	local function read(p10)
		-- upvalues: p6 (copy), t5 (ref), SignalsExperimentalModule (upval), Callback (ref), report (copy), Flag1 (ref)
		if p6.hasBeenDisposed then
			return t5
		else
			local t = t5
			SignalsExperimentalModule.batch(function()
				-- upvalues: t (ref), Callback (upval), p10 (copy)
				t = Callback(p10)
			end)
			report()
			
			return if Flag1 then t5 else t
		end
	end
	
	p6.scope.effect(function(p10)
		-- upvalues: Callback (ref), report (copy)
		Callback(p10)
		report()
	end)
	
	return read, function(p10)
		-- upvalues: p6 (copy), t5 (ref), SignalsExperimentalModule (upval), Callback (ref), report (copy), Flag1 (ref), Frozens (copy), p8 (copy), t4 (ref), createItem (copy), List (ref)
		if not p6.hasBeenDisposed then
			local t = t5
			local v4 = false
			SignalsExperimentalModule.batch(function()
				-- upvalues: t (ref), Callback (upval), v4 (copy)
				t = Callback(v4)
			end)
			report()
			
		end
		local Number: number? = tonumber(p10)
		
		if Number == nil then
			return nil
		end
		local Frozen = Frozens[Number]
		
		if Frozen == nil and p8.lazy == "onRead" and not p6.hasBeenDisposed and not Flag1 and t4[Number] ~= nil and p6.attached(false) then
			Flag1 = true
			SignalsExperimentalModule.batch(function()
				-- upvalues: Frozen (ref), createItem (upval), Number (copy), List (upval)
				local Success, Result = pcall(function()
					-- upvalues: Frozen (upval), createItem (upval), Number (upval)
					Frozen = createItem(Number)
				end)
				
				if not Success then
					table.insert(List, Result)
				end
			end)
			Flag1 = false
		end
		return if Frozen == nil then nil else Frozen.viewModel
	end
end

local function children(p10, Callback, p11)
	-- upvalues: indexedChildren (copy), inheritedFor (copy), TypedTutilsModule (copy), SignalsModule (copy), SignalsExperimentalModule (copy), PageRuntime (copy), PageRuntimeErrorsModule (copy)
	local IdentityFunction = p11.identity
	
	if IdentityFunction == "index" then
		return indexedChildren(p10, Callback, p11)
	else
		local Frozens = {}
		local t = {}
		local IsFunction = typeof(p11.definition) == "function"
		local Definitions = {}
		local Keys = {}
		local HasLazy = p11.lazy ~= nil
		
		local function _(Key)
			-- upvalues: t (copy), Frozens (copy), Keys (copy), Definitions (copy)
			local Entry: () -> () = t[Key]
			Frozens[Key] = nil
			t[Key] = nil
			Keys[Key] = nil
			Definitions[Key] = nil
			
			if Entry ~= nil then
				Entry()
			end
		end
		
		local AttachedFunction = p11.attached
		local Mounts = p11.mounts
		local AttachedFunction1 = if Mounts == nil then AttachedFunction else function(p12, p13)
			-- upvalues: Mounts (copy), AttachedFunction (copy)
			return Mounts.attached(p12, p13) and (AttachedFunction == nil or AttachedFunction(p12, p13))
		end
		local InheritedForResult = inheritedFor(p10, p11.contentWidth)
		
		local _ = function(p12)
			-- upvalues: p11 (copy)
			local DefinitionFunction = p11.definition
			
			return if typeof(DefinitionFunction) == "function" then DefinitionFunction(p12) else DefinitionFunction
		end
		
		local _ = function(p12, p13)
			local KeyFunction = p12.key
			
			return if p13 == nil or KeyFunction == nil then nil else KeyFunction(p13)
		end
		
		local _ = function(p12, p13)
			-- upvalues: TypedTutilsModule (upval)
			return if p12 == nil or p13 == nil then p12 == p13 else TypedTutilsModule.shallowEqual(p12, p13)
		end
		
		local _ = function(p12)
			-- upvalues: p11 (copy)
			if p12.deferred then
				p12.deferred = false
				local InputsResult = p11.inputs(p12.entry, p12.index)
				p12.inputs = InputsResult
				local KeyFunction = p12.definition.key
				p12.key = if InputsResult == nil or KeyFunction == nil then nil else KeyFunction(InputsResult)
				
				return
			end
		end
		
		local t6 = {}
		local Flag = false
		local v4 = nil
		
		local function prefix(Ordered, p12)
			local t = {}
			local t7 = {}
			
			for i = 1, p12 do
				local OrderedEntry = Ordered[i]
				t[i] = OrderedEntry
				
				if t7[OrderedEntry.identity] == nil then
					t7[OrderedEntry.identity] = OrderedEntry
				end
			end
			return t, t7
		end
		
		local v5 = nil
		
		local function derive(p13)
			-- upvalues: v5 (ref), Flag (ref), Callback (copy), p11 (copy), IdentityFunction (copy), HasLazy (copy), Frozens (copy), prefix (copy), TypedTutilsModule (upval)
			local v6 = v5
			local ByIdentity = if v6 == nil then nil else v6.byIdentity
			local v7 = if v6 == nil or v6.problem ~= nil or Flag then nil else v6
			local T = if v7 == nil then {} else v7.ordered
			local T1 = if v7 == nil then {} else v7.byIdentity
			local Flag1 = v7 ~= nil
			local NoFlag1 = not Flag1
			local v8 = 0
			local Success, Result = pcall(function()
				-- upvalues: Callback (upval), p13 (copy), p11 (upval), IdentityFunction (upval), HasLazy (upval), Frozens (upval), Flag1 (ref), T (ref), T1 (ref), prefix (upval), v8 (ref), NoFlag1 (ref), ByIdentity (copy), TypedTutilsModule (upval)
				local v9 = nil
				for Index, Entry in Callback(p13) do
					local DefinitionFunction = p11.definition
					local DefinitionResult = if typeof(DefinitionFunction) == "function" then DefinitionFunction(Entry) else DefinitionFunction
					local IdentityResult = IdentityFunction(Entry, Index)
					local NoFrozen: boolean = HasLazy and Frozens[IdentityResult] == nil
					local InputsResult = if NoFrozen then nil else p11.inputs(Entry, Index)
					local KeyFunction = DefinitionResult.key
					local KeyResult = if InputsResult == nil or KeyFunction == nil then nil else KeyFunction(InputsResult)
					v9 = nil
					
					if Flag1 then
						v9 = T[Index]
						
						if v9 == nil or v9.identity ~= IdentityResult then
							T, T1 = prefix(T, v8)
							Flag1 = false
							NoFlag1 = true
							v9 = nil
						end
					end
					local config = nil
					if v9 == nil and ByIdentity ~= nil and T1[IdentityResult] == nil then
						v9 = ByIdentity[IdentityResult]
					end
					repeat
						if v9 ~= nil and v9.definition == DefinitionResult then
							local IsIndexMatch = nil
							if NoFrozen then
								IsIndexMatch = v9.deferred and (v9.entry == Entry and v9.index == Index)
							else
								IsIndexMatch = not v9.deferred
								
								if IsIndexMatch then
									IsIndexMatch = false
									
									if v9.key == KeyResult then
										local Inputs = v9.inputs
										IsIndexMatch = if Inputs == nil or InputsResult == nil then Inputs == InputsResult else TypedTutilsModule.shallowEqual(Inputs, InputsResult)
									end
								end
							end
							if IsIndexMatch then
								config = v9
								break
							end
						end
						config = {
							identity = IdentityResult,
							definition = DefinitionResult,
							entry = Entry,
							index = Index,
							inputs = InputsResult,
							key = KeyResult,
							deferred = NoFrozen
						}
					until true
					if Flag1 then
						if config ~= v9 then
							NoFlag1 = true
							
							if T1[IdentityResult] == v9 then
								T1[IdentityResult] = config
							end
							T[Index] = config
						end
					else
						T[Index] = config
						
						if T1[IdentityResult] == nil then
							T1[IdentityResult] = config
						end
					end
					v8 = Index
				end
			end)
			
			if Flag1 and (not Success or v8 < #T) then
				T, T1 = prefix(T, v8)
				NoFlag1 = true
			end
			if Success and not NoFlag1 then
				local v10 = v5
				
				if v10 ~= nil then
					return v10
				end
			end
			local config = {
				ordered = T,
				byIdentity = T1,
				problem = if Success then nil else tostring(Result)
			}
			v5 = config
			
			return config
		end
		
		local Computed = if HasLazy then SignalsModule.createComputed(derive) else derive
		local Flag1 = false
		local v9 = nil
		local Flag2 = false
		local Callback1 = nil
		
		local function createItem(Key, ByIdentityEntry)
			-- upvalues: p11 (copy), SignalsModule (upval), Callback1 (ref), v5 (ref), TypedTutilsModule (upval), AttachedFunction1 (ref), p10 (copy), InheritedForResult (copy), Frozens (copy), t (copy), IsFunction (copy), Definitions (copy), Keys (copy)
			if ByIdentityEntry.deferred then
				ByIdentityEntry.deferred = false
				local InputsResult = p11.inputs(ByIdentityEntry.entry, ByIdentityEntry.index)
				ByIdentityEntry.inputs = InputsResult
				local KeyFunction = ByIdentityEntry.definition.key
				ByIdentityEntry.key = if InputsResult == nil or KeyFunction == nil then nil else KeyFunction(InputsResult)
			end
			local Inputs = ByIdentityEntry.inputs
			
			if Inputs == nil then
				return nil
			end
			local Definition = ByIdentityEntry.definition
			local Key1 = ByIdentityEntry.key
			local Inputs1 = Inputs
			local CreateResult, CreateResult2 = p10.inherited.create(p10, Definition, SignalsModule.createComputed(function(p14)
				-- upvalues: Callback1 (upval), v5 (upval), Key (copy), Definition (copy), Key1 (copy), Inputs1 (ref)
				Callback1(p14)
				local v10 = v5
				local ByIdentityEntry = if v10 == nil then nil else v10.byIdentity[Key]
				
				if ByIdentityEntry ~= nil then
					local Inputs = ByIdentityEntry.inputs
					
					if Inputs ~= nil and ByIdentityEntry.definition == Definition and ByIdentityEntry.key == Key1 then
						Inputs1 = Inputs
					end
				end
				return Inputs1
			end, TypedTutilsModule.shallowEqual), if AttachedFunction1 == nil then nil else function(p14)
				-- upvalues: AttachedFunction1 (upval), Key (copy)
				return AttachedFunction1(Key, p14)
			end, Key, InheritedForResult)
			local Frozen = table.freeze({ identity = Key, viewModel = CreateResult })
			Frozens[Key] = Frozen
			t[Key] = CreateResult2
			
			if IsFunction then
				Definitions[Key] = Definition
			end
			if Key1 ~= nil then
				Keys[Key] = Key1
			end
			return Frozen
		end
		
		local _ = function(p14, p15)
			-- upvalues: HasLazy (copy), p10 (copy), v4 (ref), Flag (ref), SignalsExperimentalModule (upval), t7 (ref), Frozens (copy), p11 (copy), IsFunction (copy), Definitions (copy), Keys (copy), t (copy), AttachedFunction1 (ref), createItem (copy)
			local NoHasLazy = not HasLazy or p10.attached(p15)
			v4 = nil
			Flag = true
			SignalsExperimentalModule.batch(function()
				-- upvalues: p14 (copy), t7 (upval), Frozens (upval), p11 (upval), IsFunction (upval), Definitions (upval), Keys (upval), t (upval), HasLazy (upval), NoHasLazy (copy), AttachedFunction1 (upval), p15 (copy), createItem (upval), v4 (upval)
				local Success, Result = pcall(function()
					-- upvalues: p14 (upval), t7 (upval), Frozens (upval), p11 (upval), IsFunction (upval), Definitions (upval), Keys (upval), t (upval), HasLazy (upval), NoHasLazy (upval), AttachedFunction1 (upval), p15 (upval), createItem (upval)
					local ByIdentity = p14.byIdentity
					local v10 = t7
					local Flag = false
					local Count = 0
					
					for i, value in p14.ordered do
						local Identity = value.identity
						assert(ByIdentity[Identity] == value, `context.createChildren: duplicate identity {Identity}`)
						local v11 = Frozens[Identity]
						
						if v11 ~= nil then
							if value.deferred then
								value.deferred = false
								local InputsResult = p11.inputs(value.entry, value.index)
								value.inputs = InputsResult
								local KeyFunction = value.definition.key
								value.key = if InputsResult == nil or KeyFunction == nil then nil else KeyFunction(InputsResult)
							end
							if value.inputs == nil or IsFunction and Definitions[Identity] ~= value.definition or Keys[Identity] ~= value.key then
								local Callback: () -> () = t[Identity]
								Frozens[Identity] = nil
								t[Identity] = nil
								Keys[Identity] = nil
								Definitions[Identity] = nil
								
								if Callback ~= nil then
									Callback()
								end
								v11 = nil
							end
						end
						if v11 == nil and (not HasLazy or NoHasLazy and (AttachedFunction1 == nil or AttachedFunction1(Identity, p15))) then
							v11 = createItem(Identity, value)
						end
						if v11 ~= nil then
							Count += 1
							
							if not Flag and t7[Count] ~= v11 then
								local v12 = t7
								v10 = {}
								
								for i1 = 1, Count - 1 do
									v10[i1] = v12[i1]
								end
								Flag = true
							end
							if Flag then
								v10[Count] = v11
							end
						end
					end
					if p14.problem ~= nil then
						error(p14.problem, 0)
					end
					for i in Frozens do
						if ByIdentity[i] == nil then
							local Callback1: () -> () = t[i]
							Frozens[i] = nil
							t[i] = nil
							Keys[i] = nil
							Definitions[i] = nil
							
							if Callback1 ~= nil then
								Callback1()
							end
						end
					end
					if Flag then
						t7 = v10
						
						return
					end
					if Count ~= #t7 then
						local v13 = t7
						local t = {}
						
						for i2 = 1, Count do
							t[i2] = v13[i2]
						end
						t7 = t
					end
				end)
				
				if not Success then
					v4 = Result
				end
			end)
			Flag = false
		end
		
		Callback1 = SignalsModule.createComputed(function(p16)
			-- upvalues: Flag (ref), Flag2 (ref), Computed (copy), t7 (ref), Flag1 (ref), v9 (ref), HasLazy (copy), p10 (copy), v4 (ref), SignalsExperimentalModule (upval), Frozens (copy), p11 (copy), IsFunction (copy), Definitions (copy), Keys (copy), t (copy), AttachedFunction1 (ref), createItem (copy)
			if Flag then
				Flag2 = true
				Computed(p16)
				
				return t7
			end
			Flag1 = false
			local Count = 0
			repeat
				Flag2 = false
				Count += 1
				local ComputedResult = Computed(p16)
				if ComputedResult ~= v9 then
					Flag1 = true
				end
				v9 = ComputedResult
				local NoHasLazy = not HasLazy or p10.attached(p16)
				v4 = nil
				Flag = true
				SignalsExperimentalModule.batch(function()
					-- upvalues: ComputedResult (copy), t7 (upval), Frozens (upval), p11 (upval), IsFunction (upval), Definitions (upval), Keys (upval), t (upval), HasLazy (upval), NoHasLazy (copy), AttachedFunction1 (upval), p16 (copy), createItem (upval), v4 (upval)
					local Success, Result = pcall(function()
						-- upvalues: ComputedResult (upval), t7 (upval), Frozens (upval), p11 (upval), IsFunction (upval), Definitions (upval), Keys (upval), t (upval), HasLazy (upval), NoHasLazy (upval), AttachedFunction1 (upval), p16 (upval), createItem (upval)
						local ByIdentity = ComputedResult.byIdentity
						local v14 = t7
						local Flag = false
						local Count = 0
						
						for i, value in ComputedResult.ordered do
							local Identity = value.identity
							assert(ByIdentity[Identity] == value, `context.createChildren: duplicate identity {Identity}`)
							local v15 = Frozens[Identity]
							
							if v15 ~= nil then
								if value.deferred then
									value.deferred = false
									local InputsResult = p11.inputs(value.entry, value.index)
									value.inputs = InputsResult
									local KeyFunction = value.definition.key
									value.key = if InputsResult == nil or KeyFunction == nil then nil else KeyFunction(InputsResult)
								end
								if value.inputs == nil or IsFunction and Definitions[Identity] ~= value.definition or Keys[Identity] ~= value.key then
									local Callback: () -> () = t[Identity]
									Frozens[Identity] = nil
									t[Identity] = nil
									Keys[Identity] = nil
									Definitions[Identity] = nil
									
									if Callback ~= nil then
										Callback()
									end
									v15 = nil
								end
							end
							if v15 == nil and (not HasLazy or NoHasLazy and (AttachedFunction1 == nil or AttachedFunction1(Identity, p16))) then
								v15 = createItem(Identity, value)
							end
							if v15 ~= nil then
								Count += 1
								
								if not Flag and t7[Count] ~= v15 then
									local v16 = t7
									v14 = {}
									
									for i1 = 1, Count - 1 do
										v14[i1] = v16[i1]
									end
									Flag = true
								end
								if Flag then
									v14[Count] = v15
								end
							end
						end
						if ComputedResult.problem ~= nil then
							error(ComputedResult.problem, 0)
						end
						for i in Frozens do
							if ByIdentity[i] == nil then
								local Callback1: () -> () = t[i]
								Frozens[i] = nil
								t[i] = nil
								Keys[i] = nil
								Definitions[i] = nil
								
								if Callback1 ~= nil then
									Callback1()
								end
							end
						end
						if Flag then
							t7 = v14
							
							return
						end
						if Count ~= #t7 then
							local v17 = t7
							local t = {}
							
							for i2 = 1, Count do
								t[i2] = v17[i2]
							end
							t7 = t
						end
					end)
					
					if not Success then
						v4 = Result
					end
				end)
				Flag = false
			until not Flag2 or Count >= 2
			Flag2 = false
			
			return t7
		end, function(p16, p17)
			-- upvalues: v4 (ref), Flag1 (ref), TypedTutilsModule (upval)
			return v4 == nil and (not Flag1 and TypedTutilsModule.shallowEqual(p16, p17))
		end)
		
		local function read(p16)
			-- upvalues: p10 (copy), t7 (ref), SignalsExperimentalModule (upval), Callback1 (ref), v4 (ref), PageRuntime (upval), PageRuntimeErrorsModule (upval), Flag (ref)
			if p10.hasBeenDisposed then
				return t7
			end
			local t = t7
			SignalsExperimentalModule.batch(function()
				-- upvalues: t (ref), Callback1 (upval), p16 (copy)
				t = Callback1(p16)
			end)
			
			if v4 ~= nil then
				local v14 = v4
				v4 = nil
				PageRuntime.warning(`context.createChildren: {tostring(v14)}`)
				PageRuntimeErrorsModule.report("children", tostring(v14), { source = "PageRuntime.children" })
			end
			return if Flag then t7 else t
		end
		
		p10.scope.effect(function(p16)
			-- upvalues: Callback1 (ref), v4 (ref), PageRuntime (upval), PageRuntimeErrorsModule (upval)
			Callback1(p16)
			
			if v4 ~= nil then
				local v14 = v4
				v4 = nil
				PageRuntime.warning(`context.createChildren: {tostring(v14)}`)
				PageRuntimeErrorsModule.report("children", tostring(v14), { source = "PageRuntime.children" })
			end
		end)
		
		return read, function(Key)
			-- upvalues: read (copy), Frozens (copy), p11 (copy), p10 (copy), Flag (ref), v5 (ref), SignalsExperimentalModule (upval), createItem (copy), v4 (ref)
			read(false)
			local Frozen = Frozens[Key]
			
			if Frozen == nil and p11.lazy == "onRead" and not p10.hasBeenDisposed and not Flag then
				local v14 = v5
				local ByIdentityEntry = if v14 == nil then nil else v14.byIdentity[Key]
				
				if ByIdentityEntry ~= nil and p10.attached(false) then
					Flag = true
					SignalsExperimentalModule.batch(function()
						-- upvalues: Frozen (ref), createItem (upval), Key (copy), ByIdentityEntry (copy), v4 (upval)
						local Success, Result = pcall(function()
							-- upvalues: Frozen (upval), createItem (upval), Key (upval), ByIdentityEntry (upval)
							Frozen = createItem(Key, ByIdentityEntry)
						end)
						
						if not Success then
							v4 = Result
						end
					end)
					Flag = false
				end
			end
			return if Frozen == nil then nil else Frozen.viewModel
		end
	end
end

local _ = function(p16, Callback)
	local CallbackResult = Callback(p16)
	
	if CallbackResult ~= nil then
		p16.onDispose(CallbackResult)
	end
end

local function whileAttached(p16, Callback)
	-- upvalues: SignalsExperimentalModule (copy)
	local AttachedBlocks = p16.attachedBlocks
	
	if AttachedBlocks == nil then
		local AttachedBlocks1 = { Callback }
		p16.attachedBlocks = AttachedBlocks1
		local CreateScopeModule = require(script.Parent.createScope)
		p16.scope.effect(function(p17)
			-- upvalues: p16 (copy), CreateScopeModule (copy), SignalsExperimentalModule (upval), AttachedBlocks1 (copy)
			if p16.attached(p17) then
				local ScopeModule, ScopeModule2 = CreateScopeModule()
				p16.attachedScope = ScopeModule
				SignalsExperimentalModule.onDisposed(p17, function()
					-- upvalues: p16 (upval), ScopeModule (copy), ScopeModule2 (copy)
					if p16.attachedScope == ScopeModule then
						p16.attachedScope = nil
					end
					ScopeModule2()
				end)
				
				for i = 1, #AttachedBlocks1 do
					local v10 = AttachedBlocks1[i](ScopeModule)
					
					if v10 ~= nil then
						ScopeModule.onDispose(v10)
					end
				end
			end
		end)
		
		return
	end
	table.insert(AttachedBlocks, Callback)
	local AttachedScope = p16.attachedScope
	
	if AttachedScope ~= nil then
		local CallbackResult = Callback(AttachedScope)
		
		if CallbackResult ~= nil then
			AttachedScope.onDispose(CallbackResult)
		end
	end
end

local _ = function(p17, p18)
	task.defer(function()
		-- upvalues: p17 (copy), p18 (copy)
		if not p17.hasBeenDisposed then
			p18()
		end
	end)
end

return table.freeze({
	stableInputsOptions = function(ContentWidth)
		-- upvalues: Tbl (copy), Frozen (copy)
		if ContentWidth == nil then
			return Tbl
		else
			local config = { contentWidth = ContentWidth }
			setmetatable(config, Frozen)
			table.freeze(config)
			
			return config
		end
	end,
	newParent = function(Scope, Node, Attached, Inherited, Built, p17)
		-- upvalues: PageRuntimeEnclosingCheck (copy)
		local GetResult = if p17 then nil else PageRuntimeEnclosingCheck.get()
		local config = {
			rule = nil,
			owned = nil,
			live = nil,
			viewModel = nil,
			hasBeenDisposed = false,
			enclosingWatcher = if GetResult == nil then nil else GetResult.watcher,
			enclosingSource = if GetResult == nil then nil else GetResult.source,
			scope = Scope,
			node = Node,
			attached = Attached,
			inherited = Inherited,
			built = Built
		}
		Scope.onDispose(function()
			-- upvalues: config (copy)
			config.hasBeenDisposed = true
			local Live = config.live
			
			if Live ~= nil then
				for _, value in Live do
					value()
				end
			end
		end)
		
		return config
	end,
	newRoot = function(Scope, Node, Callback, Inherited)
		-- upvalues: SignalsModule (copy), v28 (copy), CreateChromeLayoutStoreModule (copy), v30 (copy), resolve (copy), GetAppActiveModule (copy)
		local v10 = nil
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local Inherited1 = {
			host = Inherited.host,
			create = Inherited.create,
			entryKey = Inherited.entryKey,
			entry = Inherited.entry,
			tethered = Inherited.tethered,
			focusFrames = Inherited.focusFrames,
			companion = Inherited.companion,
			page = Inherited.page,
			defaultFocusRef = Inherited.defaultFocusRef,
			navPlacement = Inherited.navPlacement or v28,
			chromeLayout = Inherited.chromeLayout or CreateChromeLayoutStoreModule(),
			paneBounds = Inherited.paneBounds,
			isEntryActive = Inherited.isEntryActive or v30,
			ruleVersion = Signal,
			setRuleVersion = Signal2,
			focusTarget = SignalsModule.createComputed(function(p18)
				-- upvalues: resolve (upval), v10 (ref)
				return resolve(v10, p18, {})
			end)
		}
		local AppActiveModule = GetAppActiveModule()
		local config = {
			enclosingWatcher = nil,
			enclosingSource = nil,
			rule = nil,
			built = true,
			owned = nil,
			live = nil,
			viewModel = nil,
			hasBeenDisposed = false,
			scope = Scope,
			node = Node,
			attached = if Callback == nil then AppActiveModule else SignalsModule.createComputed(function(p18)
				-- upvalues: Callback (copy), AppActiveModule (copy)
				return Callback(p18) and AppActiveModule(p18)
			end),
			inherited = Inherited1
		}
		Scope.onDispose(function()
			-- upvalues: config (copy)
			config.hasBeenDisposed = true
			local Live = config.live
			
			if Live ~= nil then
				for _, value in Live do
					value()
				end
			end
		end)
		v10 = config
		
		return v10
	end,
	registerNode = function(p18, Value)
		-- upvalues: ViewModelTreeModule (copy)
		if p18.inherited.host == nil then
			local Children = p18.node.children
			table.insert(Children, Value)
			
			return function()
				-- upvalues: Children (copy), Value (copy)
				local FoundIndex: number? = table.find(Children, Value)
				
				if FoundIndex ~= nil then
					table.remove(Children, FoundIndex)
				end
			end
		else
			return ViewModelTreeModule.register(p18.node, Value)
		end
	end,
	disposeChildren = function(p18)
		local Live = p18.live
		
		if Live ~= nil then
			for _, value in Live do
				value()
			end
		end
	end,
	fields = function(p19)
		-- upvalues: whileAttached (copy), single (copy), lazy (copy), children (copy), PageRuntime (copy), PageRuntimeErrorsModule (copy)
		local Inherited = p19.inherited
		local Inherited1 = p19.inherited
		
		return {
			attached = p19.attached,
			whileAttached = function(p20)
				-- upvalues: whileAttached (upval), p19 (copy)
				whileAttached(p19, p20)
			end,
			defer = function(Callback)
				-- upvalues: p19 (copy)
				task.defer(function()
					-- upvalues: p19 (copy), Callback (copy)
					if not p19.hasBeenDisposed then
						Callback()
					end
				end)
			end,
			createChild = function(p20, p21, p22)
				-- upvalues: single (upval), p19 (copy)
				return (single(p19, p20, p21, false, p22))
			end,
			createOptionalChild = function(p20, p21, p22)
				-- upvalues: single (upval), p19 (copy)
				return (single(p19, p20, p21, true, p22))
			end,
			createLazyChild = function(p20, p21, p22)
				-- upvalues: lazy (upval), p19 (copy)
				return lazy(p19, p20, p21, p22)
			end,
			createChildren = function(p20, p21)
				-- upvalues: children (upval), p19 (copy)
				return children(p19, p20, p21)
			end,
			defaultFocus = function(Rule)
				-- upvalues: PageRuntime (upval), PageRuntimeErrorsModule (upval), p19 (copy)
				if (if Rule.from == nil then 0 else 1) + (if Rule.target == nil then 0 else 1) + (if Rule.self then 1 else 0) ~= 1 then
					PageRuntime.warning("context.defaultFocus: give exactly one of from, target and self")
					PageRuntimeErrorsModule.report("defaultFocus", "context.defaultFocus: give exactly one of from, target and self", { source = "PageRuntime.defaultFocus" })
					
					return
				end
				p19.rule = Rule
				
				if p19.built then
					local Inherited = p19.inherited
					Inherited.setRuleVersion(Inherited.ruleVersion(false) + 1)
				end
			end,
			defaultFocusRef = function(p20)
				-- upvalues: Inherited1 (copy), p19 (copy)
				local FocusTargetResult = Inherited1.focusTarget(p20)
				local DefaultFocusRef = Inherited1.defaultFocusRef
				
				return if DefaultFocusRef == nil or FocusTargetResult == nil or FocusTargetResult ~= p19.viewModel then nil else DefaultFocusRef
			end,
			entryKey = Inherited.entryKey,
			focusFrames = Inherited.focusFrames,
			page = Inherited.page,
			navPlacement = Inherited.navPlacement,
			chromeLayout = Inherited.chromeLayout,
			paneBounds = Inherited.paneBounds,
			isEntryActive = Inherited.isEntryActive
		}
	end,
	constantSource = function(p19)
		-- upvalues: UNCHANGING (copy)
		return function(Callback: (any) -> ())
			-- upvalues: UNCHANGING (upval), p19 (copy)
			if Callback then
				Callback(UNCHANGING)
			end
			return p19
		end
	end,
	makeWhileAttached = function(p19)
		-- upvalues: whileAttached (copy)
		return function(p20)
			-- upvalues: whileAttached (upval), p19 (copy)
			whileAttached(p19, p20)
		end
	end,
	makeDefer = function(p19)
		return function(Callback)
			-- upvalues: p19 (copy)
			task.defer(function()
				-- upvalues: p19 (copy), Callback (copy)
				if not p19.hasBeenDisposed then
					Callback()
				end
			end)
		end
	end,
	makeCreateChild = function(p19)
		-- upvalues: single (copy)
		return function(p20, p21, p22)
			-- upvalues: single (upval), p19 (copy)
			return (single(p19, p20, p21, false, p22))
		end
	end,
	makeCreateOptionalChild = function(p19)
		-- upvalues: single (copy)
		return function(p20, p21, p22)
			-- upvalues: single (upval), p19 (copy)
			return (single(p19, p20, p21, true, p22))
		end
	end,
	makeCreateLazyChild = function(p19)
		-- upvalues: lazy (copy)
		return function(p20, p21, p22)
			-- upvalues: lazy (upval), p19 (copy)
			return lazy(p19, p20, p21, p22)
		end
	end,
	makeCreateChildren = function(p19)
		-- upvalues: children (copy)
		return function(p20, p21)
			-- upvalues: children (upval), p19 (copy)
			return children(p19, p20, p21)
		end
	end,
	makeDefaultFocus = function(p19)
		-- upvalues: PageRuntime (copy), PageRuntimeErrorsModule (copy)
		return function(Rule)
			-- upvalues: PageRuntime (upval), PageRuntimeErrorsModule (upval), p19 (copy)
			if (if Rule.from == nil then 0 else 1) + (if Rule.target == nil then 0 else 1) + (if Rule.self then 1 else 0) ~= 1 then
				PageRuntime.warning("context.defaultFocus: give exactly one of from, target and self")
				PageRuntimeErrorsModule.report("defaultFocus", "context.defaultFocus: give exactly one of from, target and self", { source = "PageRuntime.defaultFocus" })
				
				return
			end
			p19.rule = Rule
			
			if p19.built then
				local Inherited = p19.inherited
				Inherited.setRuleVersion(Inherited.ruleVersion(false) + 1)
			end
		end
	end,
	makeDefaultFocusRef = function(p19)
		local Inherited = p19.inherited
		
		return function(p20)
			-- upvalues: Inherited (copy), p19 (copy)
			local FocusTargetResult = Inherited.focusTarget(p20)
			local DefaultFocusRef = Inherited.defaultFocusRef
			
			return if DefaultFocusRef == nil or FocusTargetResult == nil or FocusTargetResult ~= p19.viewModel then nil else DefaultFocusRef
		end
	end
})