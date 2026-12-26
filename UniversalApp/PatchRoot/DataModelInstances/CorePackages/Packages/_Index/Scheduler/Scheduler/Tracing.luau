-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Parent = script.Parent.Parent
local Set = require(Parent.LuauPolyfill).Set
local Module = {}
local EnableSchedulerTracing = require(Parent.Shared).ReactFeatureFlags.enableSchedulerTracing
local Id = 0
local Count = 0
local v1 = nil
local v2 = nil

if EnableSchedulerTracing then
	v1 = { current = Set.new() }
	v2 = { current = nil }
end
Module.__interactionsRef = v1
Module.__subscriberRef = v2

function Module.unstable_clear(Callback)
	-- upvalues: EnableSchedulerTracing (copy), v1 (ref), Set (copy)
	if not EnableSchedulerTracing then
		return Callback()
	end
	local Current = v1.current
	v1.current = Set.new()
	local Success, Result = pcall(Callback)
	v1.current = Current
	
	if not Success then
		error(Result)
	end
	return Result
end

function Module.unstable_getCurrent()
	-- upvalues: EnableSchedulerTracing (copy), v1 (ref)
	return if EnableSchedulerTracing then v1.current else nil
end

function Module.unstable_getThreadID(): number
	-- upvalues: Count (ref)
	Count += 1
	
	return Count
end

function Module.unstable_trace(Name, Timestamp, Callback, p1)
	-- upvalues: EnableSchedulerTracing (copy), Id (ref), v1 (ref), Set (copy), v2 (ref)
	local v3 = if p1 == nil then 0 else p1
	
	if not EnableSchedulerTracing then
		return Callback()
	end
	local Metatable = { __count = 1, id = Id, name = Name, timestamp = Timestamp }
	Id += 1
	local Current = v1.current
	local NewSet = Set.new(Current)
	NewSet:add(Metatable)
	v1.current = NewSet
	local Current1 = v2.current
	local v4 = nil
	local Success, Result = pcall(function()
		-- upvalues: Current1 (copy), Metatable (copy)
		if Current1 ~= nil then
			Current1.onInteractionTraced(Metatable)
		end
	end)
	local Success1, Result1 = pcall(function()
		-- upvalues: Current1 (copy), NewSet (copy), v3 (copy)
		if Current1 ~= nil then
			Current1.onWorkStarted(NewSet, v3)
		end
	end)
	local Success2, Result2 = pcall(function()
		-- upvalues: v4 (ref), Callback (copy)
		v4 = Callback()
	end)
	v1.current = Current
	local Success3, Result3 = pcall(function()
		-- upvalues: Current1 (copy), NewSet (copy), v3 (copy)
		if Current1 ~= nil then
			Current1.onWorkStopped(NewSet, v3)
		end
	end)
	Metatable.__count -= 1
	
	if Current1 ~= nil and Metatable.__count == 0 then
		Current1.onInteractionScheduledWorkCompleted(Metatable)
	end
	if not Success3 then
		error(Result3)
	end
	if not Success2 then
		error(Result2)
	end
	if not Success1 then
		error(Result1)
	end
	if not Success then
		error(Result)
	end
	return v4
end

function Module.unstable_wrap(Callback, A: number)
	-- upvalues: EnableSchedulerTracing (copy), v1 (ref), v2 (ref)
	if A == nil then
		A = 0
	end
	if not EnableSchedulerTracing then
		return Callback
	end
	local Current = v1.current
	local Current1 = v2.current
	
	if Current1 ~= nil then
		Current1.onWorkScheduled(Current, A)
	end
	for _, Value in Current do
		Value.__count += 1
	end
	local Flag = false
	
	local function Cancel()
		-- upvalues: Current1 (ref), v2 (upval), Current (copy), A (ref)
		Current1 = v2.current
		local Success, Result = pcall(function()
			-- upvalues: Current1 (upval), Current (upval), A (upval)
			if Current1 ~= nil then
				Current1.onWorkCanceled(Current, A)
			end
		end)
		
		for _, Value in Current do
			Value.__count -= 1
			
			if Current1 ~= nil and Value.__count == 0 then
				Current1.onInteractionScheduledWorkCompleted(Value)
			end
		end
		if not Success then
			error(Result)
		end
	end
	
	local T = {}
	setmetatable(T, {
		__call = function(_, ...)
			-- upvalues: v1 (upval), Current (copy), Current1 (ref), v2 (upval), A (ref), Callback (copy), Flag (ref)
			local Current2 = v1.current
			v1.current = Current
			Current1 = v2.current
			local Success, Result = pcall(function(...)
				-- upvalues: Current1 (upval), Current (upval), A (upval), Callback (upval), v1 (upval), Current2 (copy)
				local v3 = nil
				local Success, Result = pcall(function()
					-- upvalues: Current1 (upval), Current (upval), A (upval)
					if Current1 ~= nil then
						Current1.onWorkStarted(Current, A)
					end
				end)
				local Success1, Result1 = pcall(function(...)
					-- upvalues: v3 (ref), Callback (upval)
					v3 = Callback(...)
				end, ...)
				v1.current = Current2
				
				if Current1 ~= nil then
					Current1.onWorkStopped(Current, A)
				end
				if not Success1 then
					error(Result1)
				end
				if not Success then
					error(Result)
				end
				return v3
			end, ...)
			
			if not Flag then
				Flag = true
				
				for _, Value in Current do
					Value.__count -= 1
					
					if Current1 ~= nil and Value.__count == 0 then
						Current1.onInteractionScheduledWorkCompleted(Value)
					end
				end
			end
			if not Success then
				error(Result)
			end
			return Result
		end
	})
	T.cancel = Cancel
	
	return T
end

return Module