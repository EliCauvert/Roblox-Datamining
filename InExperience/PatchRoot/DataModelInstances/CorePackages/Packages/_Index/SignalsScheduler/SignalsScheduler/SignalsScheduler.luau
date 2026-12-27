local SignalsSchedulerResetStateAfterErrors = require(script.Parent.Parent.SignalsFlags).SignalsSchedulerResetStateAfterErrors
local Flag = false
local Tbl = {}

local function noop() end

local OnBatch = noop
local OnContinuations = noop
local HasNextEntry = false

local function _()
	-- upvalues: Tbl (copy)
	local Count = 1
	while Count <= #Tbl do
		Tbl[Count]()
		Count += 1
	end
end

local function runContinuations()
	-- upvalues: Tbl (copy)
	local v1 = nil
	local Count = 1
	while Count <= #Tbl do
		local Success, Result = xpcall(Tbl[Count], debug.traceback)
		
		if not Success and v1 == nil then
			v1 = Result
		end
		Count += 1
	end
	return v1 == nil, v1
end

local function batch(Callback: () -> ())
	-- upvalues: Flag (ref), SignalsSchedulerResetStateAfterErrors (copy), HasNextEntry (ref), Tbl (copy), OnBatch (ref), runContinuations (copy), OnContinuations (ref)
	if Flag then
		Callback()
	else
		Flag = true
		
		if SignalsSchedulerResetStateAfterErrors then
			local Success, Result = xpcall(Callback, debug.traceback)
			local v2 = true
			local v3 = nil
			
			if HasNextEntry and #Tbl > 0 then
				v2, v19 = xpcall(OnBatch, debug.traceback)
			end
			local RunContinuationsResult, RunContinuationsResult2 = runContinuations()
			local v4 = true
			local v5 = nil
			
			if HasNextEntry and #Tbl > 0 then
				v4, v23 = xpcall(OnContinuations, debug.traceback, #Tbl)
			end
			table.clear(Tbl)
			Flag = false
			
			if not Success then
				error(Result, 0)
			end
			if not v2 then
				error(v3, 0)
			end
			if not RunContinuationsResult then
				error(RunContinuationsResult2, 0)
			end
			if not v4 then
				error(v5, 0)
				
				return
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
			local Count = 1
			while Count <= #Tbl do
				Tbl[Count]()
				Count += 1
			end
			local v6 = true
			local v7 = nil
			
			if HasNextEntry and #Tbl > 0 then
				v6, v28 = xpcall(OnContinuations, debug.traceback, #Tbl)
			end
			table.clear(Tbl)
			Flag = false
			
			if not v6 then
				error(v7, 0)
				
				return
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