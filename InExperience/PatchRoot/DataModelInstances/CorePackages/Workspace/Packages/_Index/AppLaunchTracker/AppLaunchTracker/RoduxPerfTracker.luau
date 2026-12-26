-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local _ = require(script.Parent.AppLaunchTrackerTypes)
local Module = { __className = "Devtools" }
Module.__index = Module

local function createTable() --[[ Line: 43 | Recovered 8 calls inlined by the compiler ]]
	return (table.create(100))
end

function Module.new(ReportTopAction, ReportTopThunk, StartImmediately)
	-- upvalues: Module (copy), createTable (copy)
	return (setmetatable({
		shouldTrack = false,
		flushCount = 0,
		totalFlushTimeMs = 0,
		reduceCount = 0,
		totalReduceTimeMs = 0,
		maxListenerCount = 0,
		totalThunkTimeMs = 0,
		thunkCount = 0,
		reportTopAction = ReportTopAction,
		reportTopThunk = ReportTopThunk,
		startImmediately = StartImmediately,
		actionCounts = if ReportTopAction then createTable() else nil,
		actionTotalTimes = if ReportTopAction then createTable() else nil,
		thunkCounts = if ReportTopThunk then createTable() else nil,
		thunkTotalTimes = if ReportTopThunk then createTable() else nil
	}, Module))
end

function Module:_hookIntoStore(Store)
	self.store = Store
	self.originalReducer = Store._reducer
	self.originalFlushHandler = Store._flushHandler
	
	if self.startImmediately then
		self:startTracking()
	end
end

function Module:trackingReducer(p1, p2)
	assert(self.originalReducer, "self.originalReducer must exist")
	local ClockTime = os.clock()
	local OriginalReducerResult = self.originalReducer(p1, p2)
	local ScaledClockTime = (os.clock() - ClockTime) * 1000
	self.totalReduceTimeMs += ScaledClockTime
	self.reduceCount += 1
	
	if self.reportTopAction and self.actionCounts and self.actionTotalTimes then
		local Type = p2.type or tostring(p2)
		
		if Type then
			self.actionCounts[Type] = (self.actionCounts[Type] or 0) + 1
			self.actionTotalTimes[Type] = (self.actionTotalTimes[Type] or 0) + ScaledClockTime
		end
	end
	return OriginalReducerResult
end

function Module:trackingFlush(...)
	local ClockTime = os.clock()
	self.originalFlushHandler(...)
	self.totalFlushTimeMs += (os.clock() - ClockTime) * 1000
	self.flushCount += 1
	local CountListeners = #self.store.changed._listeners
	
	if self.maxListenerCount < CountListeners then
		self.maxListenerCount = CountListeners
	end
end

function Module:startTracking()
	function self.store._flushHandler(...)
		-- upvalues: self (copy)
		return self:trackingFlush(...)
	end
	
	function self.store._reducer(...)
		-- upvalues: self (copy)
		return self:trackingReducer(...)
	end
	
	self.shouldTrack = true
end

function Module:stopTracking()
	if self.shouldTrack then
		self.shouldTrack = false
		self.store._flushHandler = self.originalFlushHandler
		self.store._reducer = self.originalReducer
	end
end

function Module:clear()
	-- upvalues: createTable (copy)
	self.flushCount = 0
	self.totalFlushTimeMs = 0
	self.reduceCount = 0
	self.totalReduceTimeMs = 0
	self.maxListenerCount = 0
	self.totalThunkTimeMs = 0
	self.thunkCount = 0
	
	if self.reportTopAction then
		self.actionCounts = createTable()
		self.actionTotalTimes = createTable()
	end
	if self.reportTopThunk then
		self.thunkCounts = createTable()
		self.thunkTotalTimes = createTable()
	end
end

local function getRelevantLineFromTrace(Text: string): string?
	local Parts = string.split(Text, "\n")
	local Text1 = nil
	
	for i = 3, #Parts do
		Text1 = Parts[i]
		
		if not string.find(Text1, "AppLaunchTracker") and not string.find(Text1, "_Index.Rodux") and not string.find(Text1, "_Index.RoactRodux") and not string.find(Text1, "_Index.Promise") and not string.find(Text1, ".RoactRodux") then
			return Text1
		end
	end
	return nil
end

local function getThunkName(p1)
	-- upvalues: getRelevantLineFromTrace (copy)
	local RelevantLineFromTrace = getRelevantLineFromTrace(debug.traceback())
	
	if RelevantLineFromTrace then
		return RelevantLineFromTrace
	else
		return debug.info(p1, "slf")
	end
end

function Module.makeThunkMiddleware(p1, p2)
	-- upvalues: getRelevantLineFromTrace (copy)
	local function tracebackReporter(Err)
		return debug.traceback(Err)
	end
	
	return function(Callback, p3)
		-- upvalues: p1 (copy), p2 (copy), getRelevantLineFromTrace (upval), tracebackReporter (copy)
		return function(Callback1)
			-- upvalues: p1 (upval), p3 (copy), p2 (upval), getRelevantLineFromTrace (upval), tracebackReporter (upval), Callback (copy)
			if typeof(Callback1) ~= "function" then
				return Callback(Callback1)
			end
			local Success, Result = xpcall(function()
				-- upvalues: p1 (upval), Callback1 (copy), p3 (upval), p2 (upval), getRelevantLineFromTrace (upval)
				if not p1.shouldTrack then
					return Callback1(p3, p2)
				end
				local ClockTime = os.clock()
				local CallbackResult = Callback1(p3, p2)
				local ScaledClockTime = (os.clock() - ClockTime) * 1000
				p1.totalThunkTimeMs += ScaledClockTime
				p1.thunkCount += 1
				
				if p1.reportTopThunk and p1.thunkCounts and p1.thunkTotalTimes then
					local RelevantLineFromTrace = getRelevantLineFromTrace(debug.traceback())
					local RelevantLineFromTrace1 = if RelevantLineFromTrace then RelevantLineFromTrace else debug.info(Callback1, "slf")
					p1.thunkCounts[RelevantLineFromTrace1] = (p1.thunkCounts[RelevantLineFromTrace1] or 0) + 1
					p1.thunkTotalTimes[RelevantLineFromTrace1] = (p1.thunkTotalTimes[RelevantLineFromTrace1] or 0) + ScaledClockTime
				end
				return CallbackResult
			end, tracebackReporter)
			
			if Success then
				return Result
			else
				p3._errorReporter.reportReducerError(p3:getState(), Callback1, { message = "Caught error in thunk", thrownValue = Result })
				
				return nil
			end
		end
	end
end

local function getTopValue(List)
	local v1 = nil
	local v2 = nil
	
	for i, Value in List do
		if (v1 or -1) < Value then
			v1 = Value
			v2 = i
		end
	end
	return v2, v1
end

local function fixThunkName(Text: string)
	return Text:gsub("CoreGui.RobloxGui.Modules.", ""):gsub("CorePackages.Workspace.Packages._Workspace.", "")
end

function Module:getStats()
	local TopActionName = nil
	local TopActionDurationMs = nil
	local ActionCount = nil
	local Text = nil
	local TopThunkDurationMs = nil
	local ThunkCount = nil
	
	if self.reportTopAction and self.actionCounts and self.actionTotalTimes then
		local v3 = nil
		local v4 = nil
		
		for i, ActionTotalTime in self.actionTotalTimes do
			if (v3 or -1) < ActionTotalTime then
				v3 = ActionTotalTime
				v4 = i
			end
		end
		TopActionName = v4
		TopActionDurationMs = v3
		
		if TopActionName then
			ActionCount = self.actionCounts[TopActionName]
		end
	end
	if self.reportTopThunk and self.thunkCounts and self.thunkTotalTimes then
		local v5 = nil
		local v6 = nil
		
		for i, ThunkTotalTime in self.thunkTotalTimes do
			if (v5 or -1) < ThunkTotalTime then
				v5 = ThunkTotalTime
				v6 = i
			end
		end
		Text = v6
		TopThunkDurationMs = v5
		
		if Text then
			ThunkCount = self.thunkCounts[Text]
			Text = Text:gsub("CoreGui.RobloxGui.Modules.", ""):gsub("CorePackages.Workspace.Packages._Workspace.", "")
		end
	end
	return {
		flushCount = self.flushCount,
		totalFlushTimeMs = self.totalFlushTimeMs,
		reduceCount = self.reduceCount,
		totalReduceTimeMs = self.totalReduceTimeMs,
		maxListenerCount = self.maxListenerCount,
		totalThunkTimeMs = self.totalThunkTimeMs,
		thunkCount = self.thunkCount,
		topActionName = TopActionName,
		topActionDurationMs = TopActionDurationMs,
		topActionCount = ActionCount,
		topThunkName = Text,
		topThunkDurationMs = TopThunkDurationMs,
		topThunkCount = ThunkCount
	}
end

return Module