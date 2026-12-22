local Parent = script.Parent.Parent.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Console = LuauPolyfillModule.console
local PromiseModule = require(Parent.Promise)
local SharedModule = require(Parent.Shared)
local ReactSharedInternals = SharedModule.ReactSharedInternals
local EnqueueTask = SharedModule.enqueueTask
local SchedulerModule = require(Parent.Scheduler)
local ReactRobloxModule = require(Parent.ReactRoblox)
local Events = ReactRobloxModule.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.Events
local IsThisRendererActing = Events.IsThisRendererActing
local FlushPassiveEffects = Events.flushPassiveEffects
local UnstableBatchedUpdatesFunction = ReactRobloxModule.unstable_batchedUpdates
local IsSomeRendererActing = ReactSharedInternals.IsSomeRendererActing
local RealTaskDelayRobloxGlobalModule = require(script.Parent["realTaskDelay.roblox.global"])
local IsFunction = typeof(SchedulerModule.unstable_flushAllWithoutAsserting) == "function"

local function _(): boolean
	-- upvalues: FlushPassiveEffects (copy)
	local Flag = false
	while FlushPassiveEffects() do
		Flag = true
	end
	return Flag
end

local function flushWorkAndMicroTasks(Callback: (any) -> ())
	-- upvalues: FlushPassiveEffects (copy), EnqueueTask (copy), RealTaskDelayRobloxGlobalModule (copy), flushWorkAndMicroTasks (copy)
	local Success, Result = pcall(function()
		-- upvalues: FlushPassiveEffects (upval), EnqueueTask (upval), RealTaskDelayRobloxGlobalModule (upval), flushWorkAndMicroTasks (upval), Callback (copy)
		while FlushPassiveEffects() do
		end;
		(if type(task.delay) == "table" then function(p1)
			-- upvalues: RealTaskDelayRobloxGlobalModule (upval)
			return RealTaskDelayRobloxGlobalModule(0, p1)
		end else EnqueueTask)(function()
			-- upvalues: FlushPassiveEffects (upval), flushWorkAndMicroTasks (upval), Callback (upval)
			local Flag = false
			while FlushPassiveEffects() do
				Flag = true
			end
			if Flag then
				flushWorkAndMicroTasks(Callback)
				
				return
			else
				Callback()
			end
		end)
	end)
	
	if not Success then
		Callback(Result)
	end
end

local Count = 0
local Enabled = false

return {
	default = function(p1)
		-- upvalues: Enabled (ref), Console (copy), Count (ref), IsSomeRendererActing (copy), IsThisRendererActing (copy), UnstableBatchedUpdatesFunction (copy), PromiseModule (copy), IsFunction (copy), Boolean (copy), FlushPassiveEffects (copy), EnqueueTask (copy), RealTaskDelayRobloxGlobalModule (copy), flushWorkAndMicroTasks (copy)
		if not _G.__DEV__ and Enabled == false then
			Enabled = true
			Console.error("act(...) is not supported in production builds of React, and might not behave as expected.")
		end
		local Count1: number = Count
		Count += 1
		local Current = IsSomeRendererActing.current
		local Current1 = IsThisRendererActing.current
		IsSomeRendererActing.current = true
		IsThisRendererActing.current = true
		
		local function _()
			-- upvalues: Count (upval), IsSomeRendererActing (upval), Current (copy), IsThisRendererActing (upval), Current1 (copy), Count1 (copy), Console (upval)
			Count -= 1
			IsSomeRendererActing.current = Current
			IsThisRendererActing.current = Current1
			
			if _G.__DEV__ and Count1 < Count then
				Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
			end
		end
		
		local Promise = nil
		local Success, Result = pcall(function()
			-- upvalues: Promise (ref), UnstableBatchedUpdatesFunction (upval), p1 (copy)
			Promise = UnstableBatchedUpdatesFunction(p1)
		end)
		
		if not Success then
			Count -= 1
			IsSomeRendererActing.current = Current
			IsThisRendererActing.current = Current1
			
			if _G.__DEV__ and Count1 < Count then
				Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
			end
			error(Result)
		end
		if Promise == nil or typeof(Promise) ~= "table" or typeof(Promise.andThen) ~= "function" then
			local Enabled1 = _G
			Enabled1 = Enabled1.__DEV__
			
			if Enabled1 and Promise ~= nil then
				Enabled1 = Console
				Enabled1 = Enabled1.error
				Enabled1("The callback passed to act(...) function must return undefined, or a Promise. You returned %s", Promise)
			end
			Enabled1 = pcall
			local CallbackResult, CallbackResult2 = Enabled1(function()
				-- upvalues: Count (upval), IsFunction (upval), Current (copy), FlushPassiveEffects (upval), IsSomeRendererActing (upval), IsThisRendererActing (upval), Current1 (copy), Count1 (copy), Console (upval)
				if Count == 1 and (IsFunction == false or Current == false) then
					while FlushPassiveEffects() do
					end
				end
				Count -= 1
				IsSomeRendererActing.current = Current
				IsThisRendererActing.current = Current1
				
				if _G.__DEV__ and Count1 < Count then
					Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
				end
			end)
			
			if not CallbackResult then
				Count -= 1
				IsSomeRendererActing.current = Current
				IsThisRendererActing.current = Current1
				
				if _G.__DEV__ and Count1 < Count then
					Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
				end
				error(CallbackResult2)
			end
			return {
				andThen = function(_, Callback: () -> ())
					-- upvalues: Console (upval)
					if _G.__DEV__ then
						Console.error("Do not await the result of calling act(...) with sync logic, it is not a Promise.")
					end
					Callback()
				end
			}
		else
			local Enabled1 = false
			
			if _G.__DEV__ and typeof(PromiseModule) ~= "nil" then
				PromiseModule.delay(0):andThen(function()
					-- upvalues: Enabled1 (ref), Console (upval)
					if Enabled1 == false then
						Console.error("You called act(async () => ...) without await. This could lead to unexpected testing behaviour, interleaving multiple act calls and mixing their scopes. You should - await act(async () => ...);")
					end
				end)
			end
			return PromiseModule.new(function(Callback1, Callback)
				-- upvalues: Enabled1 (ref), Promise (ref), Count (upval), IsFunction (upval), Current (copy), IsSomeRendererActing (upval), IsThisRendererActing (upval), Current1 (copy), Count1 (copy), Console (upval), Boolean (upval), FlushPassiveEffects (upval), EnqueueTask (upval), RealTaskDelayRobloxGlobalModule (upval), flushWorkAndMicroTasks (upval)
				Enabled1 = true
				Promise:andThen(function()
					-- upvalues: Count (upval), IsFunction (upval), Current (upval), IsSomeRendererActing (upval), IsThisRendererActing (upval), Current1 (upval), Count1 (upval), Console (upval), Callback1 (copy), Boolean (upval), Callback (copy), FlushPassiveEffects (upval), EnqueueTask (upval), RealTaskDelayRobloxGlobalModule (upval), flushWorkAndMicroTasks (upval)
					if Count > 1 or IsFunction == true and Current == true then
						Count -= 1
						IsSomeRendererActing.current = Current
						IsThisRendererActing.current = Current1
						
						if _G.__DEV__ and Count1 < Count then
							Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
						end
						Callback1()
						
						return
					else
						local function v32(p2)
							-- upvalues: Count (upval), IsSomeRendererActing (upval), Current (upval), IsThisRendererActing (upval), Current1 (upval), Count1 (upval), Console (upval), Boolean (upval), Callback (upval), Callback1 (upval)
							Count -= 1
							IsSomeRendererActing.current = Current
							IsThisRendererActing.current = Current1
							
							if _G.__DEV__ and Count1 < Count then
								Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
							end
							if Boolean.toJSBoolean(p2) then
								Callback(p2)
								
								return
							else
								Callback1()
							end
						end
						
						local Success, Result = pcall(function()
							-- upvalues: FlushPassiveEffects (upval), EnqueueTask (upval), RealTaskDelayRobloxGlobalModule (upval), flushWorkAndMicroTasks (upval), v32 (copy)
							while FlushPassiveEffects() do
							end;
							(if type(task.delay) == "table" then function(p2)
								-- upvalues: RealTaskDelayRobloxGlobalModule (upval)
								return RealTaskDelayRobloxGlobalModule(0, p2)
							end else EnqueueTask)(function()
								-- upvalues: FlushPassiveEffects (upval), flushWorkAndMicroTasks (upval), v32 (upval)
								local Flag = false
								while FlushPassiveEffects() do
									Flag = true
								end
								if Flag then
									flushWorkAndMicroTasks(v32)
									
									return
								else
									v32()
								end
							end)
						end)
						
						if not Success then
							Count -= 1
							IsSomeRendererActing.current = Current
							IsThisRendererActing.current = Current1
							
							if _G.__DEV__ and Count1 < Count then
								Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
							end
							if Boolean.toJSBoolean(Result) then
								Callback(Result)
								
								return
							end
							Callback1()
						end
					end
				end, function(p2)
					-- upvalues: Count (upval), IsSomeRendererActing (upval), Current (upval), IsThisRendererActing (upval), Current1 (upval), Count1 (upval), Console (upval), Callback (copy)
					Count -= 1
					IsSomeRendererActing.current = Current
					IsThisRendererActing.current = Current1
					
					if _G.__DEV__ and Count1 < Count then
						Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
					end
					Callback(p2)
				end)
			end)
		end
	end
}