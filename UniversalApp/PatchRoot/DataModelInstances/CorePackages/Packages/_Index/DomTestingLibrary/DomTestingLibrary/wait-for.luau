local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local ClearIntervalFunction = LuauPolyfillModule.clearInterval
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout
local SetIntervalFunction = LuauPolyfillModule.setInterval
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local PromiseModule = require(Parent.Promise)
local IsCallableModule = require(script.Parent.jsHelpers.isCallable)
local TypeErrorModule = require(script.Parent.jsHelpers.typeError)
local _ = require(script.Parent.types["wait-for"])
local HelpersModule = require(script.Parent.helpers)
local _ = HelpersModule.getWindowFromNode
local GetDocumentFunction = HelpersModule.getDocument
local JestFakeTimersAreEnabledFunction = HelpersModule.jestFakeTimersAreEnabled
local CheckContainerType = HelpersModule.checkContainerType
local ConfigModule = require(script.Parent.config)
local GetConfigFunction = ConfigModule.getConfig
local RunWithExpensiveErrorDiagnosticsDisabledFunction = ConfigModule.runWithExpensiveErrorDiagnosticsDisabled

local function _(p1, p2)
	p1.stack = if p2.stack then p2.stack:gsub(p2.message, p1.message) else p1.message
end

local function waitFor(p1, AssignResult)
	-- upvalues: GetDocumentFunction (copy), GetConfigFunction (copy), IsCallableModule (copy), TypeErrorModule (copy), PromiseModule (copy), JestFakeTimersAreEnabledFunction (copy), ClearTimeoutFunction (copy), ClearIntervalFunction (copy), Boolean (copy), Error1 (copy), SetTimeoutFunction (copy), RunWithExpensiveErrorDiagnosticsDisabledFunction (copy), Parent (copy), CheckContainerType (copy), SetIntervalFunction (copy)
	local Document = if AssignResult.container == nil then GetDocumentFunction() else AssignResult.container
	local AsyncUtilTimeout = if AssignResult.timeout == nil then GetConfigFunction().asyncUtilTimeout else AssignResult.timeout
	local ShowOriginalStackTrace = if AssignResult.showOriginalStackTrace == nil then GetConfigFunction().showOriginalStackTrace else AssignResult.showOriginalStackTrace
	local StackTraceError = AssignResult.stackTraceError
	local Interval = if AssignResult.interval == nil then 50 else AssignResult.interval
	local OnTimeout = if AssignResult.onTimeout == nil then function(p2)
		-- upvalues: GetConfigFunction (upval), Document (copy)
		p2.message = GetConfigFunction().getElementError(p2.message, Document).message
		
		return p2
	end else AssignResult.onTimeout
	
	if AssignResult.mutationObserverOptions ~= nil then
		local _ = AssignResult.mutationObserverOptions
	end
	if not IsCallableModule(p1) then
		error(TypeErrorModule.new("Received `callback` arg must be a function"))
	end
	return PromiseModule.new(function(Callback1, Callback: (any) -> ())
		-- upvalues: JestFakeTimersAreEnabledFunction (upval), ClearTimeoutFunction (upval), ClearIntervalFunction (upval), Boolean (upval), ShowOriginalStackTrace (copy), StackTraceError (copy), Error1 (upval), OnTimeout (copy), SetTimeoutFunction (upval), AsyncUtilTimeout (copy), RunWithExpensiveErrorDiagnosticsDisabledFunction (upval), p1 (copy), IsCallableModule (upval), Parent (upval), GetConfigFunction (upval), Interval (copy), PromiseModule (upval), CheckContainerType (upval), Document (copy), SetIntervalFunction (upval)
		local v1 = nil
		local v2 = nil
		local Flag = false
		local v3 = "idle"
		local JestFakeTimersAreEnabledResult = JestFakeTimersAreEnabledFunction()
		local List = {}
		local v4 = nil
		
		local function onDone(p2, Promise)
			-- upvalues: Flag (ref), ClearTimeoutFunction (upval), v4 (ref), JestFakeTimersAreEnabledResult (copy), ClearIntervalFunction (upval), v2 (ref), List (ref), Boolean (upval), Callback (copy), Callback1 (copy)
			Flag = true
			ClearTimeoutFunction(v4)
			
			if not JestFakeTimersAreEnabledResult then
				ClearIntervalFunction(v2)
				
				for i = 1, #List do
					List[i]:Disconnect()
				end
				List = {}
			end
			if Boolean.toJSBoolean(p2) then
				Callback(p2)
				
				return
			else
				Callback1(Promise)
			end
		end
		
		v4 = SetTimeoutFunction(function()
			-- upvalues: Boolean (upval), v1 (ref), ShowOriginalStackTrace (upval), StackTraceError (upval), Error1 (upval), onDone (copy), OnTimeout (upval)
			local TimedOutInWaitFor = nil
			if Boolean.toJSBoolean(v1) then
				TimedOutInWaitFor = v1
				
				if not ShowOriginalStackTrace and TimedOutInWaitFor.name == "TestingLibraryElementError" then
					TimedOutInWaitFor.stack = if StackTraceError.stack then StackTraceError.stack:gsub(StackTraceError.message, TimedOutInWaitFor.message) else TimedOutInWaitFor.message
				end
			else
				TimedOutInWaitFor = Error1.new("Timed out in waitFor.")
				
				if not ShowOriginalStackTrace then
					TimedOutInWaitFor.stack = if StackTraceError.stack then StackTraceError.stack:gsub(StackTraceError.message, TimedOutInWaitFor.message) else TimedOutInWaitFor.message
				end
			end
			onDone(OnTimeout(TimedOutInWaitFor), nil)
		end, AsyncUtilTimeout)
		
		local function checkCallback()
			-- upvalues: v3 (ref), RunWithExpensiveErrorDiagnosticsDisabledFunction (upval), p1 (upval), IsCallableModule (upval), onDone (copy), v1 (ref)
			if v3 == "pending" then return end
			local Success, Result = pcall(function()
				-- upvalues: RunWithExpensiveErrorDiagnosticsDisabledFunction (upval), p1 (upval), IsCallableModule (upval), v3 (upval), onDone (upval), v1 (upval)
				local RunWithExpensiveErrorDiagnosticsDisabledResult = RunWithExpensiveErrorDiagnosticsDisabledFunction(p1)
				
				if IsCallableModule(if typeof(RunWithExpensiveErrorDiagnosticsDisabledResult) == "table" then RunWithExpensiveErrorDiagnosticsDisabledResult.andThen else nil) then
					v3 = "pending"
					RunWithExpensiveErrorDiagnosticsDisabledResult:andThen(function(Result)
						-- upvalues: v3 (upval), onDone (upval)
						v3 = "resolved"
						onDone(nil, Result)
					end, function(p3)
						-- upvalues: v3 (upval), v1 (upval)
						v3 = "rejected"
						v1 = p3
					end)
					
					return
				else
					onDone(nil, RunWithExpensiveErrorDiagnosticsDisabledResult)
				end
			end)
			
			if not Success then
				v1 = Result
			end
		end
		
		local function checkRealTimersCallback()
			-- upvalues: JestFakeTimersAreEnabledFunction (upval), Error1 (upval), ShowOriginalStackTrace (upval), StackTraceError (upval), Callback (copy), checkCallback (copy)
			if not JestFakeTimersAreEnabledFunction() then
				return checkCallback()
			end
			local _830 = Error1.new("Changed from using real timers to fake timers while using waitFor. This is not allowed and will result in very strange behavior. Please ensure you're awaiting all async things your test is doing before changing to fake timers. For more info, please go to https://github.com/testing-library/dom-testing-library/issues/830")
			
			if not ShowOriginalStackTrace then
				_830.stack = if StackTraceError.stack then StackTraceError.stack:gsub(StackTraceError.message, _830.message) else _830.message
			end
			return Callback(_830)
		end
		
		if JestFakeTimersAreEnabledResult then
			local Jest = require(Parent.JestGlobals).jest
			local UnstableAdvanceTimersWrapperFunction = GetConfigFunction().unstable_advanceTimersWrapper
			
			if v3 ~= "pending" then
				local Success1, Result1 = pcall(function()
					-- upvalues: RunWithExpensiveErrorDiagnosticsDisabledFunction (upval), p1 (upval), IsCallableModule (upval), v3 (ref), onDone (copy), v1 (ref)
					local RunWithExpensiveErrorDiagnosticsDisabledResult = RunWithExpensiveErrorDiagnosticsDisabledFunction(p1)
					
					if IsCallableModule(if typeof(RunWithExpensiveErrorDiagnosticsDisabledResult) == "table" then RunWithExpensiveErrorDiagnosticsDisabledResult.andThen else nil) then
						v3 = "pending"
						RunWithExpensiveErrorDiagnosticsDisabledResult:andThen(function(Result)
							-- upvalues: v3 (upval), onDone (upval)
							v3 = "resolved"
							onDone(nil, Result)
						end, function(p3)
							-- upvalues: v3 (upval), v1 (upval)
							v3 = "rejected"
							v1 = p3
						end)
						
						return
					else
						onDone(nil, RunWithExpensiveErrorDiagnosticsDisabledResult)
					end
				end)
				
				if not Success1 then
					v1 = Result1
				end
			end
			while not Flag do
				if not JestFakeTimersAreEnabledFunction() then
					local _830 = Error1.new("Changed from using fake timers to real timers while using waitFor. This is not allowed and will result in very strange behavior. Please ensure you're awaiting all async things your test is doing before changing to real timers. For more info, please go to https://github.com/testing-library/dom-testing-library/issues/830")
					
					if not ShowOriginalStackTrace then
						_830.stack = if StackTraceError.stack then StackTraceError.stack:gsub(StackTraceError.message, _830.message) else _830.message
					end
					Callback(_830)
					break
				end
				UnstableAdvanceTimersWrapperFunction(function()
					-- upvalues: Jest (copy), Interval (upval)
					Jest.advanceTimersByTime(Interval)
					task.defer(coroutine.running())
					coroutine.yield()
				end)
				local IsPending = v3 == "pending"
				local Result2 = nil
				
				if not IsPending then
					local Success2
					Success2, Result2 = pcall(function()
						-- upvalues: RunWithExpensiveErrorDiagnosticsDisabledFunction (upval), p1 (upval), IsCallableModule (upval), v3 (ref), onDone (copy), v1 (ref)
						local RunWithExpensiveErrorDiagnosticsDisabledResult = RunWithExpensiveErrorDiagnosticsDisabledFunction(p1)
						
						if IsCallableModule(if typeof(RunWithExpensiveErrorDiagnosticsDisabledResult) == "table" then RunWithExpensiveErrorDiagnosticsDisabledResult.andThen else nil) then
							v3 = "pending"
							RunWithExpensiveErrorDiagnosticsDisabledResult:andThen(function(Result)
								-- upvalues: v3 (upval), onDone (upval)
								v3 = "resolved"
								onDone(nil, Result)
							end, function(p3)
								-- upvalues: v3 (upval), v1 (upval)
								v3 = "rejected"
								v1 = p3
							end)
							
							return
						else
							onDone(nil, RunWithExpensiveErrorDiagnosticsDisabledResult)
						end
					end)
					IsPending = Success2
				end
				if not IsPending then
					v1 = Result2
				end
				if Flag then break end
				UnstableAdvanceTimersWrapperFunction(function()
					-- upvalues: PromiseModule (upval), SetTimeoutFunction (upval), Jest (copy)
					return PromiseModule.resolve():andThen(function()
						-- upvalues: PromiseModule (upval), SetTimeoutFunction (upval), Jest (upval)
						PromiseModule.new(function(p3)
							-- upvalues: SetTimeoutFunction (upval), Jest (upval)
							SetTimeoutFunction(p3, 0)
							pcall(Jest.advanceTimersByTime, 0)
						end):expect()
					end)
				end):expect()
			end
		else
			local Success, Result = pcall(CheckContainerType, Document)
			
			if not Success then
				Callback(Result)
				
				return
			end
			v2 = SetIntervalFunction(checkRealTimersCallback, Interval)
			
			local function observeDescendantsAddedRemoved(Container, Callback)
				-- upvalues: List (ref), observeDescendantsAddedRemoved (copy)
				table.insert(List, Container.ChildAdded:Connect(function(Child)
					-- upvalues: observeDescendantsAddedRemoved (upval), Callback (copy)
					observeDescendantsAddedRemoved(Child, Callback)
					Callback()
				end))
				table.insert(List, Container.ChildRemoved:Connect(function(_)
					-- upvalues: Callback (copy)
					Callback()
				end))
			end
			
			observeDescendantsAddedRemoved(Document, checkRealTimersCallback)
			
			if v3 ~= "pending" then
				local Success3, Result3 = pcall(function()
					-- upvalues: RunWithExpensiveErrorDiagnosticsDisabledFunction (upval), p1 (upval), IsCallableModule (upval), v3 (ref), onDone (copy), v1 (ref)
					local RunWithExpensiveErrorDiagnosticsDisabledResult = RunWithExpensiveErrorDiagnosticsDisabledFunction(p1)
					
					if IsCallableModule(if typeof(RunWithExpensiveErrorDiagnosticsDisabledResult) == "table" then RunWithExpensiveErrorDiagnosticsDisabledResult.andThen else nil) then
						v3 = "pending"
						RunWithExpensiveErrorDiagnosticsDisabledResult:andThen(function(Result)
							-- upvalues: v3 (upval), onDone (upval)
							v3 = "resolved"
							onDone(nil, Result)
						end, function(p3)
							-- upvalues: v3 (upval), v1 (upval)
							v3 = "rejected"
							v1 = p3
						end)
						
						return
					else
						onDone(nil, RunWithExpensiveErrorDiagnosticsDisabledResult)
					end
				end)
				
				if not Success3 then
					v1 = Result3
				end
			end
		end
	end)
end

return {
	waitFor = function(p2, p3)
		-- upvalues: Error1 (copy), GetConfigFunction (copy), waitFor (copy), Object (copy)
		local STACKTRACEMESSAGE = Error1.new("STACK_TRACE_MESSAGE")
		
		return GetConfigFunction().asyncWrapper(function()
			-- upvalues: waitFor (upval), p2 (copy), Object (upval), STACKTRACEMESSAGE (copy), p3 (copy)
			return waitFor(p2, Object.assign({}, { stackTraceError = STACKTRACEMESSAGE }, p3))
		end)
	end
}