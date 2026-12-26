-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Console = require(script.Parent.Parent.Shared).console
local Module = {}
local _ = require(script.Parent.SchedulerPriorities)
local EnableProfiling = require(script.Parent.SchedulerFeatureFlags).enableProfiling
local Count = 0
local Count1 = 0
local A = 0
local T = nil
local List = nil
local Total = 1

local function logEvent(p1)
	-- upvalues: List (ref), Total (ref), A (ref), Console (copy), Module (copy), T (ref)
	if List ~= nil then
		Total += #p1
		
		if A < Total + 1 then
			A *= 2
			
			if A > 524288 then
				Console.error("Scheduler Profiling: Event log exceeded maximum size. Don't forget to call `stopLoggingProfilingEvents()`.")
				Module.stopLoggingProfilingEvents()
				
				return
			end
			local List1 = {}
			table.insert(List1, List)
			T = List1
			List = List1
		end
		table.insert(List, p1)
	end
end

function Module.startLoggingProfilingEvents()
	-- upvalues: A (ref), T (ref), List (ref), Total (ref)
	A = 131072
	T = {}
	List = T
	Total = 1
end

function Module.stopLoggingProfilingEvents()
	-- upvalues: T (ref), A (ref), List (ref), Total (ref)
	local T1 = T
	A = 0
	T = nil
	List = nil
	Total = 1
	
	return T1
end

function Module.markTaskStart(p1, Scale: number)
	-- upvalues: EnableProfiling (copy), List (ref), logEvent (copy)
	if EnableProfiling and List ~= nil then
		logEvent({ 1, Scale * 1000, p1.id, p1.priorityLevel })
	end
end

function Module.markTaskCompleted(p1, Scale: number)
	-- upvalues: EnableProfiling (copy), List (ref), logEvent (copy)
	if EnableProfiling and List ~= nil then
		logEvent({ 2, Scale * 1000, p1.id })
	end
end

function Module.markTaskCanceled(p1, Scale: number)
	-- upvalues: EnableProfiling (copy), List (ref), logEvent (copy)
	if EnableProfiling and List ~= nil then
		logEvent({ 4, Scale * 1000, p1.id })
	end
end

function Module.markTaskErrored(p1, Scale: number)
	-- upvalues: EnableProfiling (copy), List (ref), logEvent (copy)
	if EnableProfiling and List ~= nil then
		logEvent({ 3, Scale * 1000, p1.id })
	end
end

function Module.markTaskRun(p1, Scale: number)
	-- upvalues: EnableProfiling (copy), Count (ref), List (ref), logEvent (copy)
	if EnableProfiling then
		Count += 1
		
		if List ~= nil then
			logEvent({ 5, Scale * 1000, p1.id, Count })
		end
	end
end

function Module.markTaskYield(p1, Scale: number)
	-- upvalues: EnableProfiling (copy), List (ref), logEvent (copy), Count (ref)
	if EnableProfiling and List ~= nil then
		logEvent({ 6, Scale * 1000, p1.id, Count })
	end
end

function Module.markSchedulerSuspended(Scale: number)
	-- upvalues: EnableProfiling (copy), Count1 (ref), List (ref), logEvent (copy)
	if EnableProfiling then
		Count1 += 1
		
		if List ~= nil then
			logEvent({ 7, Scale * 1000, Count1 })
		end
	end
end

function Module.markSchedulerUnsuspended(Scale: number)
	-- upvalues: EnableProfiling (copy), List (ref), logEvent (copy), Count1 (ref)
	if EnableProfiling and List ~= nil then
		logEvent({ 8, Scale * 1000, Count1 })
	end
end

return Module