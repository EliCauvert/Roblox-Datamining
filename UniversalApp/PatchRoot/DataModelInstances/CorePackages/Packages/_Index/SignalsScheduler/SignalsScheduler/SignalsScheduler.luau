-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local SignalsSchedulerResetStateAfterErrors = require(script.Parent.Parent.SignalsFlags).SignalsSchedulerResetStateAfterErrors
local Flag = false
local Tbl = {}

local function noop() end

local OnBatch = noop
local OnContinuations = noop
local HasNextEntry = false

local function runWork() --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Tbl (copy)
	local Index = 1
	while Index <= #Tbl do
		Tbl[Index]()
		Index += 1
	end
end

local function runContinuations()
	-- upvalues: Tbl (copy)
	local v1 = nil
	local Index = 1
	while Index <= #Tbl do
		local Success, Result = xpcall(Tbl[Index], debug.traceback)
		
		if not Success and v1 == nil then
			v1 = Result
		end
		Index += 1
	end
	return v1 == nil, v1
end

local function batch(Callback: () -> ())
	-- upvalues: Flag (ref), SignalsSchedulerResetStateAfterErrors (copy), HasNextEntry (ref), Tbl (copy), OnBatch (ref), runContinuations (copy), OnContinuations (ref), runWork (copy)
	if Flag then
		Callback()
	else
		Flag = true
		
		if SignalsSchedulerResetStateAfterErrors then
			local Success, Result = xpcall(Callback, debug.traceback)
			local Enabled = true
			local v2 = nil
			
			if HasNextEntry and #Tbl > 0 then
				Enabled, v19 = xpcall(OnBatch, debug.traceback)
			end
			local RunContinuationsResult, RunContinuationsResult2 = runContinuations()
			local Enabled1 = true
			local v3 = nil
			
			if HasNextEntry and #Tbl > 0 then
				Enabled1, v23 = xpcall(OnContinuations, debug.traceback, #Tbl)
			end
			table.clear(Tbl)
			Flag = false
			
			if not Success then
				error(Result, 0)
			end
			if not Enabled then
				error(v2, 0)
			end
			if not RunContinuationsResult then
				error(RunContinuationsResult2, 0)
			end
			if not Enabled1 then
				error(v3, 0)
			end
		else
			Callback()
			
			if HasNextEntry and #Tbl > 0 then
				local Success1, Result1 = xpcall(OnBatch, debug.traceback)
				
				if not Success1 then
					table.clear(Tbl)
					Flag = false
					error(Result1, 0)
				end
			end
			runWork()
			local Enabled2 = true
			local v4 = nil
			
			if HasNextEntry and #Tbl > 0 then
				Enabled2, v27 = xpcall(OnContinuations, debug.traceback, #Tbl)
			end
			table.clear(Tbl)
			Flag = false
			
			if not Enabled2 then
				error(v4, 0)
			end
		end
	end
end

return {
	batch = batch,
	flush = function()
		-- upvalues: batch (copy)
		batch(function() end)
	end,
	schedule = function(p1)
		-- upvalues: Tbl (copy)
		table.insert(Tbl, p1)
	end,
	setHooks = function(p1)
		-- upvalues: OnBatch (ref), noop (copy), OnContinuations (ref), HasNextEntry (ref)
		local T = if p1 == nil then {} else p1
		OnBatch = T.onBatch or noop
		OnContinuations = T.onContinuations or noop
		HasNextEntry = next(T) ~= nil
	end
}