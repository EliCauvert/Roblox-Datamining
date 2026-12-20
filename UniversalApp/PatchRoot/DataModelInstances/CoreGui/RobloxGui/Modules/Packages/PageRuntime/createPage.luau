local Parent = script:FindFirstAncestor("PageRuntime").Parent
local CreateQueryStoreModule = require(Parent.Data.createQueryStore)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local BuildFetchOptionsFunction = require(Parent.HttpClient.buildRequest).buildFetchOptions
local CreateHttpClientModule = require(Parent.HttpClient.createHttpClient)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local CreatePageHoldersModule = require(script.Parent.createPageHolders)
local LoadTimerModule = require(script.Parent.LoadTimer)
local PageRuntimeErrorsModule = require(script.Parent.Generated.PageRuntimeErrors)
local ResolvePageLayoutModule = require(script.Parent.resolvePageLayout)
local PageRuntime = require(Parent.Host.createLogger)("PageRuntime")
local PageRuntimePageCache = require(Parent.Host.HostScope).declare("PageRuntime.pageCache", function()
	-- upvalues: RuntimeHostModule (copy), CreateQueryStoreModule (copy), CreateHttpClientModule (copy)
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	
	return {
		store = CreateQueryStoreModule(RuntimeHost),
		http = CreateHttpClientModule({ host = RuntimeHost }),
		resources = {},
		pagesLoaded = {},
		rebuildEffects = {}
	}
end)
local Signal = SignalsModule.createSignal(nil)
local config = {
	NotReady = "Loading",
	Ready = "Resolved",
	Failed = "Error"
}

local function _(p1, p2, p3, p4)
	return function(p5)
		-- upvalues: p1 (copy), p3 (copy), p2 (copy), p4 (copy)
		local Definition = p1.definition
		
		if not p3.pagesLoaded[Definition] then
			p3.pagesLoaded[Definition] = true
			p2.lifecycle.markPageLoaded(Definition.name)
		end
		if p4 then
			p4(p5)
		end
	end
end

local function createStaticResource(p1, p2, p3)
	-- upvalues: PromiseModule (copy), PageRuntimeErrorsModule (copy), SignalsModule (copy), CreatePageHoldersModule (copy), ResolvePageLayoutModule (copy), Signal (copy)
	local ResolveResult = PromiseModule.resolve()
	local DeriveData = p1.adapter.deriveData
	local Build = if DeriveData then DeriveData.build else nil
	
	local function buildData()
		-- upvalues: Build (copy), PageRuntimeErrorsModule (upval), p1 (copy)
		if Build == nil then
			return nil
		end
		local Success, Result = pcall(Build)
		
		if Success then
			return Result
		else
			PageRuntimeErrorsModule.report("derive", `Page {p1.definition.name}: deriveData.build threw {Result}`, { source = "PageRuntime.deriveData" })
			
			return nil
		end
	end
	
	local function _(p4): string
		-- upvalues: Build (copy)
		return if Build == nil or p4 ~= nil then "Resolved" else "Error"
	end
	
	local Data = buildData()
	local Signal1, Signal2 = SignalsModule.createSignal(if Build == nil or Data ~= nil then "Resolved" else "Error")
	local Signal3, Signal2_1 = SignalsModule.createSignal(Data)
	
	local _ = function()
		-- upvalues: buildData (copy), Signal2_1 (copy), Signal2 (copy), Build (copy)
		local Data = buildData()
		Signal2_1(Data)
		Signal2(if Build == nil or Data ~= nil then "Resolved" else "Error")
	end
	
	local Rebuild = p1.adapter.rebuild
	
	if Build and Rebuild then
		local RevisionResult = Rebuild.revision(false)
		table.insert(p3.rebuildEffects, SignalsModule.createEffect(function(p4)
			-- upvalues: Rebuild (copy), RevisionResult (ref), buildData (copy), Signal2_1 (copy), Signal2 (copy), Build (copy)
			local RevisionResult1 = Rebuild.revision(p4)
			
			if RevisionResult1 ~= RevisionResult then
				RevisionResult = RevisionResult1
				local Data = buildData()
				Signal2_1(Data)
				Signal2(if Build == nil or Data ~= nil then "Resolved" else "Error")
			end
		end))
	end
	local Signal4 = SignalsModule.createSignal(false)
	local Signal5 = SignalsModule.createSignal(0)
	local Network = SignalsModule.createSignal("network")
	local Signal6, Signal2_2 = SignalsModule.createSignal(0)
	local v1 = nil
	
	return {
		page = p1.definition.name,
		layout = ResolvePageLayoutModule(p1.definition.layout),
		load = function()
			-- upvalues: ResolveResult (copy)
			return ResolveResult
		end,
		refresh = function(p4)
			-- upvalues: DeriveData (copy), ResolveResult (copy), Build (copy), Signal3 (copy), buildData (copy), Signal2_1 (copy), Signal2 (copy), Signal2_2 (copy), Signal6 (copy)
			local Cause = if p4 and p4.cause then p4.cause else "refresh"
			local Refresh = if DeriveData then DeriveData.refresh else nil
			
			if Refresh and Cause ~= "retry" then
				local Success, Result = pcall(Refresh, Cause, if p4 then p4.input else nil)
				
				return if Success and Result ~= nil then Result else ResolveResult
			end
			if Build and Signal3(false) == nil then
				local Data = buildData()
				Signal2_1(Data)
				Signal2(if Build == nil or Data ~= nil then "Resolved" else "Error")
			end
			Signal2_2(Signal6(false) + 1)
			
			return ResolveResult
		end,
		canLoadMore = function(_): boolean
			return false
		end,
		loadMore = function(_)
			-- upvalues: ResolveResult (copy)
			return ResolveResult
		end,
		uiStatus = Signal1,
		servedFrom = Network,
		data = Signal3,
		generation = Signal5,
		refreshGeneration = Signal6,
		isLoadingMore = Signal4,
		updatedAt = function()
			return nil
		end,
		isInFlight = function(): boolean
			return false
		end,
		markPageLoaded = function(p4)
			-- upvalues: p1 (copy), p3 (copy), p2 (copy), v1 (copy)
			local Definition = p1.definition
			
			if not p3.pagesLoaded[Definition] then
				p3.pagesLoaded[Definition] = true
				p2.lifecycle.markPageLoaded(Definition.name)
			end
			if v1 then
				v1(p4)
			end
		end,
		markMounted = function() end,
		startPageTimer = function(_, _) end,
		openEntry = function(_, _, _) end,
		holders = CreatePageHoldersModule({
			name = p1.definition.name,
			generation = Signal5,
			reload = function() end
		}),
		pageTimerOf = function(_)
			-- upvalues: Signal (upval)
			return Signal
		end,
		preload = function(_)
			-- upvalues: ResolveResult (copy)
			return ResolveResult
		end,
		refreshItem = function(_)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve(false)
		end
	}
end

local function reportBeforePageBuildFailed(Err)
	-- upvalues: PageRuntime (copy), PageRuntimeErrorsModule (copy)
	PageRuntime.warning(`beforePageBuild failed; the page loads without it: {tostring(Err)}`)
	PageRuntimeErrorsModule.report("beforePageBuild", tostring(Err), { source = "PageRuntime.beforePageBuild" })
end

local function createResource(p1, RuntimeHost, GetResult)
	-- upvalues: reportBeforePageBuildFailed (copy), createStaticResource (copy), SignalsModule (copy), Parent (copy), LoadTimerModule (copy), BuildFetchOptionsFunction (copy), PageRuntimeErrorsModule (copy), PromiseModule (copy), config (copy), CreatePageHoldersModule (copy), ResolvePageLayoutModule (copy)
	local Definition = p1.definition
	local Adapter = p1.adapter
	local BeforePageBuild = p1.beforePageBuild
	
	local function _(p2, p3)
		-- upvalues: BeforePageBuild (copy), reportBeforePageBuildFailed (upval)
		if BeforePageBuild ~= nil then
			xpcall(BeforePageBuild, reportBeforePageBuildFailed, p2, p3)
		end
	end
	
	if Definition.data == nil then
		return (createStaticResource(p1, RuntimeHost, GetResult))
	end
	local Data = Definition.data
	local Request = Data.request
	local Key = p1.key or (Data.key or Definition.name)
	local Store = GetResult.store
	local EntryResult = Store.entry(Key)
	local Network, Network2 = SignalsModule.createSignal("network")
	local Recover = Data.recover
	local Persisted = if Recover == nil or Recover == "keepShown" then nil else Recover.persisted
	local v1 = nil
	local Flag = false
	
	local function persisted()
		-- upvalues: v1 (ref), Persisted (copy), Parent (upval), RuntimeHost (copy)
		local v2 = v1
		
		if v2 == nil then
			local TimeToLiveDaysFunction = Persisted.timeToLiveDays
			v2 = require(Parent.Data.createPersistedValue)(RuntimeHost, {
				scope = "user",
				key = Persisted.key,
				version = Persisted.version,
				timeToLiveSec = (if typeof(TimeToLiveDaysFunction) == "function" then TimeToLiveDaysFunction() else TimeToLiveDaysFunction) * 86400,
				onError = Persisted.payload.onStorageError
			})
			v1 = v2
		end
		return v2
	end
	
	local Timing = Adapter.timing
	local self = setmetatable({}, { __mode = "k" })
	
	local function addTimedSinks(CreateResult, Source, p2, IsNotRetry)
		-- upvalues: Definition (copy), Timing (copy), RuntimeHost (copy), self (copy)
		local SurfaceLoadTime = Definition.surfaceLoadTime
		local CreateResult1 = nil
		
		if SurfaceLoadTime and Source then
			CreateResult1 = require(script.Parent.SurfaceLoadTime).create(SurfaceLoadTime, Source, Definition.route, if Timing then Timing.mountedMilestone else nil, RuntimeHost, p2)
			CreateResult.addSink(CreateResult1.before)
			self[CreateResult] = CreateResult1
		end
		if IsNotRetry and Timing and Timing.sink then
			CreateResult.addSink(Timing.sink)
		end
		if CreateResult1 then
			CreateResult.addSink(CreateResult1.after)
		end
	end
	
	local CreateResults = {}
	local t = {}
	
	local _ = function(Key)
		-- upvalues: t (copy), SignalsModule (upval)
		local Entry = t[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			Entry = { get = Signal, set = Signal2 }
			t[Key] = Entry
		end
		return Entry
	end
	
	local v2 = nil
	local CreateResults1 = {}
	local Holders = nil
	
	local _ = function(p2, Key)
		-- upvalues: CreateResults (copy), self (copy), Timing (copy)
		local CreateResult = CreateResults[Key]
		
		if CreateResult and CreateResult ~= p2 and self[CreateResult] then
			self[CreateResult].retire()
		end
		CreateResults[Key] = p2
		
		if Timing and Timing.bodyReady then
			Timing.bodyReady(p2)
		end
	end
	
	local _ = function(p2, Key)
		-- upvalues: LoadTimerModule (upval), RuntimeHost (copy), addTimedSinks (copy), CreateResults (copy), self (copy), Timing (copy)
		local NewLoadTimer = LoadTimerModule.create(RuntimeHost.clock)
		
		if p2 then
			NewLoadTimer.start(p2.source, p2.at)
		end
		addTimedSinks(NewLoadTimer, if p2 then p2.source else "mount", true, true)
		local CreateResult = CreateResults[Key]
		
		if CreateResult and CreateResult ~= NewLoadTimer and self[CreateResult] then
			self[CreateResult].retire()
		end
		CreateResults[Key] = NewLoadTimer
		
		if Timing and Timing.bodyReady then
			Timing.bodyReady(NewLoadTimer)
		end
		return NewLoadTimer
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local v3 = nil
	
	local _ = function()
		-- upvalues: v3 (ref), Signal2 (copy)
		if v3 == nil then
			v3 = require(script.Parent.createNextPageState)(Signal2)
		end
		return v3.begin()
	end
	
	local function fetchEncoded(Request1, Headers, OnMessage, Decode)
		-- upvalues: BuildFetchOptionsFunction (upval), Request (copy), Adapter (copy), Definition (copy), GetResult (copy)
		local FetchOptions = BuildFetchOptionsFunction(Request, Request1, {
			retry = Adapter.retry,
			priority = Adapter.priority,
			analyticsKey = Adapter.analyticsKey or Definition.name,
			onMessage = OnMessage,
			decode = Decode
		})
		
		if Headers then
			local Copy = table.clone(FetchOptions.headers or {})
			
			for i, header in Headers do
				Copy[i] = header
			end
			FetchOptions.headers = Copy
		end
		return GetResult.http.fetch(FetchOptions)
	end
	
	local function fetch(Cause, ShouldForce, NextPageResult, Timer, Key1, Input)
		-- upvalues: Signal (copy), Store (copy), Key (copy), Data (copy), Definition (copy), LoadTimerModule (upval), RuntimeHost (copy), addTimedSinks (copy), Holders (ref), CreateResults (copy), self (copy), Timing (copy), v2 (ref), Adapter (copy), Request (copy), fetchEncoded (copy), GetResult (copy), PageRuntimeErrorsModule (upval), PromiseModule (upval), BeforePageBuild (copy), reportBeforePageBuildFailed (upval), Recover (copy), Network2 (copy), Persisted (copy), Flag (ref), persisted (copy), v3 (ref), Signal2 (copy)
		local SignalResult = ShouldForce and (NextPageResult == nil and Signal(false))
		local SignalResult1 = if ShouldForce then SignalResult or not Store.isInFlight(Key) else Store.peek(Key, Data.staleTimeSec) and (SignalResult or not Store.isInFlight(Key))
		local v4 = nil
		local IsNotLoadMore: boolean = not ShouldForce and Cause ~= "loadMore"
		local v5 = true
		local Flag1 = false
		local v6 = nil
		
		if Cause == "retry" and not SignalResult1 and Definition.surfaceLoadTime then
			local NewLoadTimer = LoadTimerModule.create(RuntimeHost.clock)
			addTimedSinks(NewLoadTimer, "refresh", false, false)
			NewLoadTimer.mark(LoadTimerModule.Milestone.UiRequestQueued)
		end
		if IsNotLoadMore then
			local FrontResult = Holders.front(false)
			local Key1_1 = Key1 or ((if FrontResult then FrontResult.key else nil) or "")
			local CreateResult = CreateResults[Key1_1]
			
			if not CreateResult then
				CreateResult = LoadTimerModule.create(RuntimeHost.clock)
				addTimedSinks(CreateResult, "mount", true, true)
				local CreateResult1 = CreateResults[Key1_1]
				
				if CreateResult1 and CreateResult1 ~= CreateResult and self[CreateResult1] then
					self[CreateResult1].retire()
				end
				CreateResults[Key1_1] = CreateResult
				
				if Timing and Timing.bodyReady then
					Timing.bodyReady(CreateResult)
				end
			end
			v6 = CreateResult
			
			if not SignalResult1 and v6 then
				v6.mark(LoadTimerModule.Milestone.UiRequestQueued)
				
				if Cause == "preload" and not Store.isInFlight(Key) and Timing and Timing.servedFromCache then
					Timing.servedFromCache(v6)
				end
			end
		end
		if SignalResult1 then
			local v7 = nil
			if IsNotLoadMore then
				v7 = v6
			else
				local Timer1 = if NextPageResult then NextPageResult.timer else Timer
				v5 = Timer1 == nil
				v7 = Timer1 or LoadTimerModule.create(RuntimeHost.clock)
				
				if v5 then
					if Cause == "retry" or Cause == "tab-retap" or Cause == "auto" then
						v7.start("refresh")
					end
					addTimedSinks(v7, if Cause == "retry" then "refresh" else nil, false, Cause ~= "retry")
				end
			end
			v4 = v7
			v2 = v7
		end
		local function _(p2)
			-- upvalues: v4 (ref)
			if v4 then
				v4.mark(p2)
			end
		end
		
		local _ = function(p2, Callback)
			-- upvalues: v4 (ref)
			local MarkedAtResult = if v4 then v4.markedAt(p2) else nil
			local CallbackResult = Callback()
			
			if (v4 == nil or v4.markedAt(p2) == MarkedAtResult) and v4 then
				v4.mark(p2)
			end
			return CallbackResult
		end
		
		local v8 = nil
		local NextPageResult1 = NextPageResult
		local Page = nil
		local Flag2 = false
		local Flag3 = false
		local v9 = nil
		local config = {
			send = function(p2)
				-- upvalues: Page (ref), NextPageResult1 (ref), Flag2 (ref), Flag3 (ref), LoadTimerModule (upval), v4 (ref), Adapter (upval), Request (upval), Cause (copy), Input (copy), fetchEncoded (upval), v8 (ref), GetResult (upval), ShouldForce (copy), PageRuntimeErrorsModule (upval), Key (upval), PromiseModule (upval)
				Page = NextPageResult1
				NextPageResult1 = nil
				Flag2 = false
				Flag3 = false
				local UiRequestQueued = LoadTimerModule.Milestone.UiRequestQueued
				
				if v4 then
					v4.mark(UiRequestQueued)
				end
				local Request1 = {}
				local Headers = nil
				local OnMessage = nil
				
				if Adapter.encodeRequest then
					local EncodeRequestResult = Adapter.encodeRequest(Request, Page, v4, {
						publish = p2.publish,
						refresh = Cause == "store",
						cause = Cause,
						input = Input
					})
					Request1 = EncodeRequestResult.request or Request1
					Headers = EncodeRequestResult.headers
					local OnMessage1 = EncodeRequestResult.onMessage
					
					if OnMessage1 then
						Flag2 = true
						OnMessage = OnMessage1
					end
				end
				local UiRequestSent = LoadTimerModule.Milestone.UiRequestSent
				
				if v4 then
					v4.mark(UiRequestSent)
				end
				local Encoded = fetchEncoded(Request1, Headers, OnMessage, function(p3)
					-- upvalues: LoadTimerModule (upval), v4 (upval), Flag2 (upval), p2 (copy), Adapter (upval), Request (upval), Flag3 (upval)
					local UiResponseReceived = LoadTimerModule.Milestone.UiResponseReceived
					
					if v4 then
						v4.mark(UiResponseReceived)
					end
					if not Flag2 then
						local ResponseDecodeBegin = LoadTimerModule.Milestone.ResponseDecodeBegin
						
						if v4 then
							v4.mark(ResponseDecodeBegin)
						end
						local ResponseDecodeEnd = LoadTimerModule.Milestone.ResponseDecodeEnd
						
						local function _()
							-- upvalues: Adapter (upval), p3 (copy), Request (upval)
							return Adapter.decode(p3, Request)
						end
						
						local MarkedAtResult = if v4 then v4.markedAt(ResponseDecodeEnd) else nil
						local DecodeResult = Adapter.decode(p3, Request)
						
						if (v4 == nil or v4.markedAt(ResponseDecodeEnd) == MarkedAtResult) and v4 then
							v4.mark(ResponseDecodeEnd)
						end
						return DecodeResult
					elseif p2.isCurrent() then
						Flag3 = true
						
						return (Adapter.decode(p3, Request))
					else
						return nil
					end
				end)
				v8 = Encoded
				local AsPromiseResult = GetResult.http.asPromise(Encoded)
				local ApplyWith = Adapter.applyWith
				
				if ApplyWith == nil or Page ~= nil then
					return AsPromiseResult
				end
				local Success, Result = pcall(ApplyWith.begin, Cause, Input, ShouldForce)
				
				if not Success then
					PageRuntimeErrorsModule.report("waitingSend", `Page {Key}: applyWith.begin threw {Result}`, { source = "PageRuntime.applyWith" })
				end
				return PromiseModule.all({
					AsPromiseResult,
					(PromiseModule.new(function(Callback: () -> ())
						-- upvalues: Success (copy), PromiseModule (upval), Result (copy)
						if Success and PromiseModule.is(Result) then
							Result:finally(Callback)
							
							return
						else
							Callback()
						end
					end))
				}):andThen(function(Entry)
					-- upvalues: ApplyWith (copy), PromiseModule (upval), Key (upval)
					return if ApplyWith.isReady() then Entry[1] else PromiseModule.reject(`Page {Key}: the resource it applies with has no data`)
				end)
			end,
			requestTimeoutSec = Adapter.requestTimeoutSec or Request.timeoutSec,
			userScoped = Request.userScoped,
			onStale = Adapter.onStale,
			apply = function(p2, p3)
				-- upvalues: Page (ref), v9 (ref), Flag3 (ref), BeforePageBuild (upval), reportBeforePageBuildFailed (upval), Adapter (upval), LoadTimerModule (upval), v4 (ref)
				if Page == nil then
					v9 = p2
				end
				if Flag3 then
					if BeforePageBuild ~= nil then
						xpcall(BeforePageBuild, reportBeforePageBuildFailed, p2, false)
					end
					return Adapter.apply(p2, p3, Page)
				else
					local ResponseDataUpdateBegin = LoadTimerModule.Milestone.ResponseDataUpdateBegin
					
					if v4 then
						v4.mark(ResponseDataUpdateBegin)
					end
					local ResponseDataUpdateEnd = LoadTimerModule.Milestone.ResponseDataUpdateEnd
					
					local function _()
						-- upvalues: p2 (copy), BeforePageBuild (upval), reportBeforePageBuildFailed (upval), Adapter (upval), p3 (copy), Page (upval)
						if BeforePageBuild ~= nil then
							xpcall(BeforePageBuild, reportBeforePageBuildFailed, p2, false)
						end
						return Adapter.apply(p2, p3, Page)
					end
					
					local MarkedAtResult = if v4 then v4.markedAt(ResponseDataUpdateEnd) else nil
					
					if BeforePageBuild ~= nil then
						xpcall(BeforePageBuild, reportBeforePageBuildFailed, p2, false)
					end
					local ApplyResult = Adapter.apply(p2, p3, Page)
					
					if (v4 == nil or v4.markedAt(ResponseDataUpdateEnd) == MarkedAtResult) and v4 then
						v4.mark(ResponseDataUpdateEnd)
					end
					return ApplyResult
				end
			end,
			onSettled = function(p2)
				-- upvalues: Flag1 (ref), Page (ref), Recover (upval), Network2 (upval), v9 (ref), Adapter (upval), Persisted (upval), Flag (upval), PageRuntimeErrorsModule (upval), Key (upval), persisted (upval), v8 (ref), v4 (ref), IsNotLoadMore (copy), v5 (ref)
				Flag1 = true
				
				if p2.isOk and Page == nil and Recover ~= nil then
					Network2("network")
					local v10 = v9
					local SnapshotFunction = Adapter.snapshot
					
					if Persisted ~= nil and v10 ~= nil and SnapshotFunction ~= nil then
						local SnapshotResult = SnapshotFunction(v10)
						local BuildResult = if SnapshotResult == nil then nil else Persisted.payload.build(SnapshotResult)
						
						if SnapshotResult == nil and not Flag then
							Flag = true
							PageRuntimeErrorsModule.report("notPersisted", `Page {Key} declares data.recover.persisted but its adapter has no stored form of the response (streamed pages are not persisted yet)`, { source = "PageRuntime.persisted" })
						end
						if type(BuildResult) == "string" then
							persisted().write(BuildResult)
						end
					end
				end
				local Response = if v8 then v8.state(false).response else nil
				
				if v4 and not IsNotLoadMore then
					v4.setOutcome(if p2.isOk then "success" else "error")
				end
				if v4 and Response and Response.timing then
					v4.set("netTiming", Response.timing)
				end
				local OnSettledFunction: (any) -> () = Adapter.onSettled
				
				if OnSettledFunction then
					OnSettledFunction({ isOk = p2.isOk, response = Response, page = Page })
				end
				if v4 and not IsNotLoadMore and v5 then
					v4.finish()
				end
			end,
			keepStatusOnFailure = function(): boolean
				-- upvalues: Page (ref)
				return Page ~= nil
			end
		}
		local DeriveData = Adapter.deriveData
		
		if DeriveData and NextPageResult == nil then
			config.waitUntil = DeriveData.status
			local Begin = DeriveData.begin
			
			if SignalResult1 and Begin then
				local Success, Result = pcall(Begin)
				
				if not Success then
					PageRuntimeErrorsModule.report("waitingSend", `Page {Key}: deriveData.begin threw {Result}`, { source = "PageRuntime.deriveData" })
				end
			end
		end
		if Recover ~= nil then
			function config.recover()
				-- upvalues: Persisted (upval), NextPageResult (copy), persisted (upval), BeforePageBuild (upval), reportBeforePageBuildFailed (upval), Adapter (upval), Network2 (upval)
				if Persisted == nil or NextPageResult ~= nil then
					return nil
				end
				local Payload = Persisted.payload
				local ReadResult = persisted().read()
				
				if type(ReadResult) ~= "string" then
					return nil
				end
				local RestoreResult = Payload.restore(ReadResult)
				
				if RestoreResult == nil then
					return nil
				end
				if type(RestoreResult) == "table" and BeforePageBuild ~= nil then
					xpcall(BeforePageBuild, reportBeforePageBuildFailed, RestoreResult, true)
				end
				local RecoverResult = if Adapter.recover then Adapter.recover(RestoreResult) else nil
				
				if RecoverResult ~= nil then
					Network2("persisted")
				end
				return RecoverResult
			end
		end
		local Callback = nil
		if NextPageResult == nil or not SignalResult1 then
			Callback = nil
		else
			if v3 == nil then
				v3 = require(script.Parent.createNextPageState)(Signal2)
			end
			Callback = v3.begin()
		end
		return Store.fetchIfNeeded(Key, config, {
			shouldForce = ShouldForce,
			staleTimeSec = Data.staleTimeSec,
			shouldSupersede = SignalResult
		}):catch(function() end):andThen(function()
			-- upvalues: Callback (copy), v4 (ref), v2 (upval), Flag1 (ref), IsNotLoadMore (copy), v5 (ref)
			if Callback then
				Callback()
			end
			if v4 and v2 == v4 then
				v2 = nil
			end
			if v4 and not Flag1 and not IsNotLoadMore then
				if v5 then
					v4.stop("cancelled")
					
					return
				end
				v4.setOutcome("cancelled")
			end
		end)
	end
	
	local StatusResult = Store.status(Key)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: config (upval), StatusResult (copy)
		return config[StatusResult(p2)]
	end)
	Holders = CreatePageHoldersModule({
		name = Definition.name,
		generation = Store.generation,
		reload = function()
			-- upvalues: fetch (copy)
			fetch("account", false)
		end,
		onReleased = function(Key)
			-- upvalues: CreateResults1 (copy), CreateResults (copy), t (copy)
			local CreateResult = CreateResults1[Key]
			CreateResults1[Key] = nil
			CreateResults[Key] = nil
			t[Key] = nil
			
			if CreateResult then
				CreateResult.stop("cancelled")
			end
		end
	})
	
	local function preload(p2)
		-- upvalues: Holders (ref), LoadTimerModule (upval), RuntimeHost (copy), addTimedSinks (copy), CreateResults (copy), self (copy), Timing (copy), CreateResults1 (copy), Store (copy), Key (copy), v2 (ref), fetch (copy), t (copy), SignalsModule (upval)
		local Key1 = p2.key
		local IsHeld = Holders.isHeld(Key1)
		local config = { source = p2.source, at = p2.at }
		local NewLoadTimer = LoadTimerModule.create(RuntimeHost.clock)
		
		if config then
			NewLoadTimer.start(config.source, config.at)
		end
		addTimedSinks(NewLoadTimer, if config then config.source else "mount", true, true)
		local CreateResult = CreateResults[Key1]
		
		if CreateResult and CreateResult ~= NewLoadTimer and self[CreateResult] then
			self[CreateResult].retire()
		end
		CreateResults[Key1] = NewLoadTimer
		
		if Timing and Timing.bodyReady then
			Timing.bodyReady(NewLoadTimer)
		end
		CreateResults1[Key1] = NewLoadTimer
		
		if p2.scope then
			Holders.hold(Key1, p2.scope)
		end
		local v4 = if IsHeld and Store.isInFlight(Key) then v2 else nil
		local Preload = fetch("preload", false, nil, nil, Key1)
		
		return if IsHeld then Preload:andThen(function()
			-- upvalues: v4 (copy), NewLoadTimer (copy), CreateResults (upval), Key1 (copy), t (upval), SignalsModule (upval), Holders (upval)
			if v4 and v4 ~= NewLoadTimer then
				for i, value in v4.values() do
					NewLoadTimer.set(i, value)
				end
			end
			if CreateResults[Key1] == NewLoadTimer then
				local Entry = t[Key1]
				
				if Entry == nil then
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					Entry = { get = Signal, set = Signal2 }
					t[Key1] = Entry
				end
				Entry.set(NewLoadTimer)
				
				return
			elseif Holders.isHeld(Key1) then
				NewLoadTimer.finish()
				
				return
			else
				NewLoadTimer.stop("cancelled")
			end
		end) else Preload
	end
	
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	
	local function v87(p3)
		-- upvalues: CreateResults (copy), Timing (copy)
		local CreateResult = CreateResults[p3 or ""]
		
		if CreateResult and (not Timing or not Timing.bodyReady) then
			CreateResult.finish()
		end
	end
	
	local config1 = {
		page = Definition.name,
		servedFrom = Network,
		layout = ResolvePageLayoutModule(Definition.layout),
		autoRefresh = if Adapter.deriveData then nil else Definition.autoRefresh,
		load = function(p3)
			-- upvalues: fetch (copy)
			return fetch(p3 or "mount", false)
		end,
		refresh = function(p3)
			-- upvalues: Adapter (copy), PromiseModule (upval), Signal2_1 (copy), Signal1 (copy), fetch (copy)
			local Cause = if p3 and p3.cause then p3.cause else "refresh"
			local Refresh = if Adapter.deriveData then Adapter.deriveData.refresh else nil
			
			if Refresh and Cause ~= "retry" then
				local Success, Result = pcall(Refresh, Cause, if p3 then p3.input else nil)
				
				return if Success and Result ~= nil then Result else PromiseModule.resolve()
			else
				Signal2_1(Signal1(false) + 1)
				
				return fetch(if p3 and p3.cause then p3.cause else "refresh", true, nil, if p3 then p3.timer else nil, nil, if p3 then p3.input else nil)
			end
		end,
		refreshItem = function(Item)
			-- upvalues: Adapter (copy), PromiseModule (upval), EntryResult (copy), PageRuntimeErrorsModule (upval), Key (copy), Request (copy), fetchEncoded (copy), GetResult (copy), LoadTimerModule (upval), BeforePageBuild (copy), reportBeforePageBuildFailed (upval), Store (copy)
			local BeginItem = Adapter.beginItem
			local ApplyItemFunction = Adapter.applyItem
			
			if BeginItem == nil or ApplyItemFunction == nil then
				return PromiseModule.resolve(false)
			end
			local Success, Result = pcall(BeginItem, Item, EntryResult.data(false))
			
			if not Success then
				PageRuntimeErrorsModule.report("itemRefresh", `Page {Key}: beginItem threw {Result}`, { source = "PageRuntime.refreshItem" })
				
				return PromiseModule.resolve(false)
			elseif Result == nil then
				return PromiseModule.resolve(false)
			else
				local v5 = nil
				local v6 = true
				
				return Store.fetchLatest(`{Key}/{Item.key}`, Key, {
					send = function(p3)
						-- upvalues: Adapter (upval), Request (upval), Item (copy), fetchEncoded (upval), v5 (ref), GetResult (upval)
						local Request1 = {}
						local Headers = nil
						
						if Adapter.encodeRequest then
							local EncodeRequestResult = Adapter.encodeRequest(Request, nil, Item.timer, {
								refresh = false,
								cause = "item",
								publish = p3.publish,
								input = Item.input,
								item = Item
							})
							Request1 = EncodeRequestResult.request or Request1
							Headers = EncodeRequestResult.headers
						end
						local Encoded = fetchEncoded(Request1, Headers, nil, function(p4)
							-- upvalues: Adapter (upval), Request (upval), Item (upval)
							return Adapter.decode(p4, Request, Item)
						end)
						v5 = Encoded
						
						return GetResult.http.asPromise(Encoded)
					end,
					requestTimeoutSec = Adapter.requestTimeoutSec or Request.timeoutSec,
					userScoped = Request.userScoped,
					onStale = Adapter.onStale,
					apply = function(p3, p4)
						-- upvalues: Item (copy), LoadTimerModule (upval), BeforePageBuild (upval), reportBeforePageBuildFailed (upval), ApplyItemFunction (copy), v6 (ref)
						local Timer = Item.timer
						
						if Timer then
							Timer.mark(LoadTimerModule.Milestone.ResponseDataUpdateBegin)
						end
						if BeforePageBuild ~= nil then
							xpcall(BeforePageBuild, reportBeforePageBuildFailed, p3, false)
						end
						local ApplyItemResult, ApplyItemResult2 = ApplyItemFunction(p3, p4, Item)
						v6 = ApplyItemResult2 ~= false
						
						if Timer and Timer.markedAt(LoadTimerModule.Milestone.ResponseDataUpdateEnd) == nil then
							Timer.mark(LoadTimerModule.Milestone.ResponseDataUpdateEnd)
						end
						return ApplyItemResult
					end,
					onSettled = function(p3)
						-- upvalues: Adapter (upval), v5 (ref), Item (copy)
						local OnSettledFunction: (any) -> () = Adapter.onSettled
						
						if OnSettledFunction then
							OnSettledFunction({
								isOk = p3.isOk,
								response = if v5 then v5.state(false).response else nil,
								item = Item,
								isDropped = p3.isDropped
							})
						end
					end
				}, function(): boolean
					-- upvalues: Result (copy), EntryResult (upval)
					local Success, Result1 = pcall(Result, EntryResult.data(false))
					
					return Success and Result1 == true
				end):andThen(function(Result)
					-- upvalues: v6 (ref)
					return Result ~= nil and v6
				end, function(): boolean
					return false
				end)
			end
		end,
		canLoadMore = function(p3): boolean
			-- upvalues: Adapter (copy), EntryResult (copy)
			return Adapter.nextPage ~= nil and Adapter.nextPage(EntryResult.data(false), p3) ~= nil
		end,
		loadMore = function(p3)
			-- upvalues: Adapter (copy), EntryResult (copy), PromiseModule (upval), Store (copy), Key (copy), fetch (copy)
			local NextPageResult = if Adapter.nextPage then Adapter.nextPage(EntryResult.data(false), p3) else nil
			
			return if NextPageResult == nil then PromiseModule.resolve() elseif Store.isInFlight(Key) then fetch("loadMore", false) else fetch("loadMore", true, NextPageResult)
		end,
		uiStatus = Computed,
		data = EntryResult.data,
		generation = Store.generation,
		refreshGeneration = Signal1,
		isLoadingMore = Signal,
		updatedAt = function()
			-- upvalues: Store (copy), Key (copy)
			return Store.updatedAt(Key)
		end,
		isInFlight = function()
			-- upvalues: Store (copy), Key (copy)
			return Store.isInFlight(Key)
		end,
		markPageLoaded = function(p3)
			-- upvalues: p1 (copy), GetResult (copy), RuntimeHost (copy), v87 (copy)
			local Definition = p1.definition
			
			if not GetResult.pagesLoaded[Definition] then
				GetResult.pagesLoaded[Definition] = true
				RuntimeHost.lifecycle.markPageLoaded(Definition.name)
			end
			if v87 then
				v87(p3)
			end
		end,
		markMounted = function(p3)
			-- upvalues: Timing (copy), CreateResults (copy)
			local MountedMilestone = if Timing then Timing.mountedMilestone else nil
			local CreateResult = CreateResults[p3 or ""]
			
			if MountedMilestone and CreateResult then
				CreateResult.mark(MountedMilestone)
			end
		end,
		startPageTimer = function(p3, p4)
			-- upvalues: CreateResults1 (copy), CreateResults (copy), self (copy), Timing (copy), LoadTimerModule (upval), RuntimeHost (copy), addTimedSinks (copy), Holders (ref)
			local CreateResult = if p3 then CreateResults1[p3] else nil
			local P69 = p3 or ""
			
			if CreateResult then
				local CreateResult1 = CreateResults[P69]
				
				if CreateResult1 and CreateResult1 ~= CreateResult and self[CreateResult1] then
					self[CreateResult1].retire()
				end
				CreateResults[P69] = CreateResult
				
				if Timing and Timing.bodyReady then
					Timing.bodyReady(CreateResult)
				end
			else
				local NewLoadTimer = LoadTimerModule.create(RuntimeHost.clock)
				addTimedSinks(NewLoadTimer, "mount", true, true)
				local CreateResult2 = CreateResults[P69]
				
				if CreateResult2 and CreateResult2 ~= NewLoadTimer and self[CreateResult2] then
					self[CreateResult2].retire()
				end
				CreateResults[P69] = NewLoadTimer
				
				if Timing and Timing.bodyReady then
					Timing.bodyReady(NewLoadTimer)
				end
			end
			if p3 and p4 then
				Holders.hold(p3, p4)
			end
		end,
		holders = Holders,
		pageTimerOf = function(Key)
			-- upvalues: t (copy), SignalsModule (upval)
			local Entry = t[Key]
			
			if Entry == nil then
				local Signal, Signal2 = SignalsModule.createSignal(nil)
				Entry = { get = Signal, set = Signal2 }
				t[Key] = Entry
			end
			return Entry.get
		end,
		openEntry = function(Key, Scope, At)
			-- upvalues: CreateResults1 (copy), CreateResults (copy), self (copy), Timing (copy), preload (copy), Definition (copy), RuntimeHost (copy), LoadTimerModule (upval), addTimedSinks (copy), Holders (ref), fetch (copy)
			local CreateResult = CreateResults1[Key]
			
			if CreateResult then
				local CreateResult1 = CreateResults[Key]
				
				if CreateResult1 and CreateResult1 ~= CreateResult and self[CreateResult1] then
					self[CreateResult1].retire()
				end
				CreateResults[Key] = CreateResult
				
				if Timing and Timing.bodyReady then
					Timing.bodyReady(CreateResult)
				end
			else
				if At then
					preload({ source = "navigate", key = Key, at = At, scope = Scope })
					
					return
				end
				local FallbackTimerStart = Definition.fallbackTimerStart
				local Config = if FallbackTimerStart then {
					source = FallbackTimerStart,
					at = RuntimeHost.clock.now()
				} else nil
				local NewLoadTimer = LoadTimerModule.create(RuntimeHost.clock)
				
				if Config then
					NewLoadTimer.start(Config.source, Config.at)
				end
				addTimedSinks(NewLoadTimer, if Config then Config.source else "mount", true, true)
				local CreateResult2 = CreateResults[Key]
				
				if CreateResult2 and CreateResult2 ~= NewLoadTimer and self[CreateResult2] then
					self[CreateResult2].retire()
				end
				CreateResults[Key] = NewLoadTimer
				
				if Timing and Timing.bodyReady then
					Timing.bodyReady(NewLoadTimer)
				end
				CreateResults1[Key] = NewLoadTimer
			end
			if Scope then
				Holders.hold(Key, Scope)
			end
			fetch("mount", false, nil, nil, Key)
		end,
		preload = preload
	}
	EntryResult.setRefreshHandler(function(_)
		-- upvalues: config1 (copy)
		return config1.refresh({ cause = "store" })
	end)
	local Rebuild = Adapter.rebuild
	
	if Rebuild then
		local RevisionResult = Rebuild.revision(false)
		table.insert(GetResult.rebuildEffects, SignalsModule.createEffect(function(p3)
			-- upvalues: Rebuild (copy), RevisionResult (ref), EntryResult (copy), PageRuntimeErrorsModule (upval), Key (copy)
			local RevisionResult1 = Rebuild.revision(p3)
			
			if RevisionResult1 == RevisionResult then return end
			RevisionResult = RevisionResult1
			local DataResult = EntryResult.data(false)
			
			if DataResult == nil then return end
			local Success, Result = pcall(Rebuild.apply, DataResult)
			
			if not Success then
				PageRuntimeErrorsModule.report("rebuild", `Page {Key}: rebuild.apply threw {Result}`, { source = "PageRuntime.rebuild" })
				
				return
			end
			if Result ~= nil then
				EntryResult.replaceData(Result)
			end
		end))
	end
	return config1
end

return {
	createPage = function(p2)
		-- upvalues: RuntimeHostModule (copy), PageRuntimePageCache (copy), createResource (copy)
		local RuntimeHost = RuntimeHostModule.getRuntimeHost()
		local GetResult = PageRuntimePageCache.get()
		local Definition = p2.definition
		local Key = p2.key or ((if Definition.data then Definition.data.key else nil) or Definition.name)
		local Resource = GetResult.resources[Definition] or {}
		GetResult.resources[Definition] = Resource
		local ResourceEntry = Resource[Key]
		
		if ResourceEntry then
			return ResourceEntry
		else
			local Resource1 = createResource(p2, RuntimeHost, GetResult)
			Resource[Key] = Resource1
			
			return Resource1
		end
	end
}