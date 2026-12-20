local Parent = script.Parent
local GetTypeFunction = require(Parent.JestGetType).getType
local ModuleMocker = require(Parent.JestMock).ModuleMocker
local Delay = task.delay
local v1 = tick
local v2 = time
local DateTimeOverride = DateTime
local OsOverride = os
local TaskOverride = task
local JestFakeTimersModule = {}
JestFakeTimersModule.__index = JestFakeTimersModule

function JestFakeTimersModule.new()
	-- upvalues: ModuleMocker (copy), Delay (copy), v1 (copy), v2 (copy), DateTimeOverride (copy), OsOverride (copy), TaskOverride (copy), JestFakeTimersModule (copy)
	local NewModuleMocker = ModuleMocker.new()
	local DelayOverride = NewModuleMocker:fn(Delay)
	local TickOverride = NewModuleMocker:fn(v1)
	local TimeOverride = NewModuleMocker:fn(v2)
	local DateTimeOverride1 = {
		now = NewModuleMocker:fn(DateTimeOverride.now),
		fromUnixTimestamp = DateTimeOverride.fromUnixTimestamp,
		fromUnixTimestampMillis = DateTimeOverride.fromUnixTimestampMillis,
		fromUniversalTime = DateTimeOverride.fromUniversalTime,
		fromLocalTime = DateTimeOverride.fromLocalTime,
		fromIsoDate = DateTimeOverride.fromIsoDate
	}
	local OsOverride1 = {
		time = NewModuleMocker:fn(OsOverride.time),
		clock = NewModuleMocker:fn(OsOverride.clock)
	}
	setmetatable(OsOverride1, { __index = OsOverride })
	local TaskOverride1 = {
		delay = NewModuleMocker:fn(TaskOverride.delay),
		cancel = NewModuleMocker:fn(TaskOverride.cancel),
		wait = NewModuleMocker:fn(TaskOverride.wait)
	}
	setmetatable(TaskOverride1, { __index = TaskOverride })
	local config = {
		_fakingTime = false,
		_mockTimeMs = 0,
		_engineFrameTime = 0,
		_timeouts = {},
		_mock = NewModuleMocker,
		_mockSystemTime = DateTimeOverride.now().UnixTimestamp,
		delayOverride = DelayOverride,
		tickOverride = TickOverride,
		timeOverride = TimeOverride,
		dateTimeOverride = DateTimeOverride1,
		osOverride = OsOverride1,
		taskOverride = TaskOverride1
	}
	setmetatable(config, JestFakeTimersModule)
	
	return config
end

function JestFakeTimersModule:_advanceToTime(NewTime)
	local ScaledFloored = NewTime
	
	if self._mockTimeMs < NewTime then
		if self._engineFrameTime > 0 then
			ScaledFloored = math.floor(NewTime / self._engineFrameTime) * self._engineFrameTime
		end
		self._mockTimeMs = ScaledFloored
		self._mockSystemTime += (ScaledFloored - self._mockTimeMs) / 1000
	end
end

function JestFakeTimersModule:clearAllTimers()
	if self._fakingTime then
		self._timeouts = {}
	end
end

function JestFakeTimersModule:dispose()
	self:useRealTimers()
end

function JestFakeTimersModule:runAllTimers()
	if self:_checkFakeTimers() then
		for _, timeout in self._timeouts do
			self:_advanceToTime(timeout.time + self._engineFrameTime)
			timeout.callback(unpack(timeout.args))
		end
	end
	self._timeouts = {}
end

function JestFakeTimersModule:runOnlyPendingTimers()
	if self:_checkFakeTimers() then
		local List = {}
		
		for _, timeout in self._timeouts do
			table.insert(List, timeout)
		end
		self._timeouts = {}
		
		for _, value in List do
			self:_advanceToTime(value.time + self._engineFrameTime)
			value.callback(unpack(value.args))
		end
	end
end

function JestFakeTimersModule:advanceTimersToNextTimer(p1)
	local P7 = p1 or 1
	
	if self:_checkFakeTimers() then
		local _timeouts = {}
		local ScaledFloored = -1
		
		for _, timeout in self._timeouts do
			if ScaledFloored < timeout.time and P7 > 0 then
				ScaledFloored = if self._engineFrameTime > 0 then math.floor(timeout.time / self._engineFrameTime + 1) * self._engineFrameTime else timeout.time
				self:_advanceToTime(ScaledFloored)
				P7 -= 1
			end
			if timeout.time <= self._mockTimeMs then
				timeout.callback(unpack(timeout.args))
			else
				table.insert(_timeouts, timeout)
			end
		end
		self._timeouts = _timeouts
	end
end

function JestFakeTimersModule:advanceTimersByTime(p2)
	if self:_checkFakeTimers() then
		local NewMockTimeMs = self._mockTimeMs + p2
		
		if self._engineFrameTime > 0 then
			NewMockTimeMs = (math.floor(NewMockTimeMs / self._engineFrameTime) + 1) * self._engineFrameTime
		end
		local _timeouts = {}
		
		for _, timeout in self._timeouts do
			if timeout.time <= NewMockTimeMs then
				self:_advanceToTime(timeout.time + self._engineFrameTime)
				timeout.callback(unpack(timeout.args))
			else
				table.insert(_timeouts, timeout)
			end
		end
		self:_advanceToTime(NewMockTimeMs)
		self._timeouts = _timeouts
	end
end

function JestFakeTimersModule:useRealTimers()
	-- upvalues: Delay (copy), v1 (copy), v2 (copy), DateTimeOverride (copy), OsOverride (copy), TaskOverride (copy)
	if self._fakingTime then
		self.delayOverride.mockImplementation(Delay)
		self.tickOverride.mockImplementation(v1)
		self.timeOverride.mockImplementation(v2)
		self.dateTimeOverride.now.mockImplementation(DateTimeOverride.now)
		self.osOverride.time.mockImplementation(OsOverride.time)
		self.osOverride.clock.mockImplementation(OsOverride.clock)
		self.taskOverride.delay.mockImplementation(TaskOverride.delay)
		self.taskOverride.cancel.mockImplementation(TaskOverride.cancel)
		self.taskOverride.wait.mockImplementation(TaskOverride.wait)
		self._fakingTime = false
	end
end

local function _(p3)
	return p3._mockTimeMs / 1000
end

local function fakeDelay(p3, p4: number, Callback, ...)
	if p4 == 0 and p3._engineFrameTime == 0 then
		warn("Undefined behavior with a delay of 0 seconds and no engine frame time set.")
	end
	local NewMockTimeMs = p3._mockTimeMs + (p3._engineFrameTime / 1000 + p4 * 1000)
	local config = {
		time = NewMockTimeMs,
		callback = Callback,
		args = { ... }
	}
	local v3 = #p3._timeouts + 1
	
	for i, timeout in p3._timeouts do
		if NewMockTimeMs < timeout.time then
			v3 = i
			break
		end
	end
	table.insert(p3._timeouts, v3, config)
	
	return config
end

local function fakeCancel(p5, p6)
	for i, timeout in p5._timeouts do
		if timeout == p6 then
			table.remove(p5._timeouts, i)
			break
		end
	end
end

local function fakeWait(p7, p8)
	-- upvalues: fakeDelay (copy)
	local CurrentThread = coroutine.running()
	local MockTimeMsRatio = p7._mockTimeMs / 1000
	fakeDelay(p7, p8 or 0, function()
		-- upvalues: CurrentThread (copy), p7 (copy), MockTimeMsRatio (copy)
		task.spawn(CurrentThread, p7._mockTimeMs / 1000 - MockTimeMsRatio)
	end)
	
	return coroutine.yield()
end

function JestFakeTimersModule:useFakeTimers()
	-- upvalues: fakeDelay (copy), DateTimeOverride (copy), fakeCancel (copy), fakeWait (copy)
	if not self._fakingTime then
		self.delayOverride.mockImplementation(function(p7, Callback)
			-- upvalues: fakeDelay (upval), self (copy)
			return fakeDelay(self, p7, Callback)
		end)
		self.tickOverride.mockImplementation(function()
			-- upvalues: self (copy)
			return self._mockSystemTime
		end)
		self.timeOverride.mockImplementation(function()
			-- upvalues: self (copy)
			return self._mockTimeMs / 1000
		end)
		self.dateTimeOverride.now.mockImplementation(function()
			-- upvalues: DateTimeOverride (upval), self (copy)
			return DateTimeOverride.fromUnixTimestamp(self._mockSystemTime)
		end)
		self.osOverride.time.mockImplementation(function(p7)
			-- upvalues: DateTimeOverride (upval), self (copy)
			return if typeof(p7) == "table" then self._mockSystemTime - DateTimeOverride.fromUniversalTime(p7.year or 1970, p7.month or 1, p7.day or 1, p7.hour or 0, p7.min or 0, p7.sec or 0).UnixTimestamp else self._mockSystemTime
		end)
		self.osOverride.clock.mockImplementation(function()
			-- upvalues: self (copy)
			return self._mockTimeMs / 1000
		end)
		self.taskOverride.delay.mockImplementation(function(p7, Callback, ...)
			-- upvalues: fakeDelay (upval), self (copy)
			return fakeDelay(self, p7, Callback, ...)
		end)
		self.taskOverride.cancel.mockImplementation(function(p7)
			-- upvalues: fakeCancel (upval), self (copy)
			fakeCancel(self, p7)
		end)
		self.taskOverride.wait.mockImplementation(function(p7)
			-- upvalues: fakeWait (upval), self (copy)
			return fakeWait(self, p7)
		end)
		self._fakingTime = true
		self:reset()
	end
end

function JestFakeTimersModule:reset()
	-- upvalues: DateTimeOverride (copy)
	if self:_checkFakeTimers() then
		self._mock:clearAllMocks()
		self._timeouts = {}
		self._mockTimeMs = 0
		self._mockSystemTime = DateTimeOverride.now().UnixTimestamp
		self._engineFrameTime = 0
	end
end

function JestFakeTimersModule:setSystemTime(UnixTimestamp)
	-- upvalues: DateTimeOverride (copy), GetTypeFunction (copy)
	if self:_checkFakeTimers() then
		if not UnixTimestamp then
			UnixTimestamp = DateTimeOverride.now()
		end
		if GetTypeFunction(UnixTimestamp) == "DateTime" then
			UnixTimestamp = UnixTimestamp.UnixTimestamp
		end
		self._mockSystemTime = UnixTimestamp
	end
end

function JestFakeTimersModule:setEngineFrameTime(_engineFrameTime: number)
	if self:_checkFakeTimers() then
		if _engineFrameTime < 0 then
			error("Frame Time should be greater than 0")
		end
		self._engineFrameTime = _engineFrameTime
	end
end

function JestFakeTimersModule.getEngineFrameTime(p7)
	return if p7:_checkFakeTimers() then p7._engineFrameTime else 0
end

function JestFakeTimersModule:getRealSystemTime()
	-- upvalues: DateTimeOverride (copy)
	return DateTimeOverride.now()
end

function JestFakeTimersModule.getTimerCount(p7): number
	return if p7:_checkFakeTimers() then #p7._timeouts else 0
end

function JestFakeTimersModule:_checkFakeTimers()
	if not self._fakingTime then
		error("A function to advance timers was called but the timers API is not mocked with fake timers. Call `jest.useFakeTimers()` in this test.")
	end
	return self._fakingTime
end

return JestFakeTimersModule