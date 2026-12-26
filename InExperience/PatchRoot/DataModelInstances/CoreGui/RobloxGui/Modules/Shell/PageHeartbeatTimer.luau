-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AnalyticsModule = require(script.Parent.Analytics)
local Delays = { 2, 10 }
local T = {}

local function createDelayedTask(Delay, p1, p2)
	local Enabled = false
	task.delay(Delay, function()
		-- upvalues: Enabled (ref), p2 (copy), p1 (copy)
		if not Enabled then
			p2(p1)
		end
	end)
	
	return function()
		-- upvalues: Enabled (ref)
		Enabled = true
	end
end

local function cancelTasks()
	-- upvalues: T (ref)
	for _, Value in ipairs(T) do
		if Value ~= nil then
			Value()
		end
	end
	T = {}
end

return {
	onPageChanged = function(p1)
		-- upvalues: cancelTasks (copy), Delays (copy), T (ref), AnalyticsModule (copy)
		cancelTasks()
		
		for i, Delay in ipairs(Delays) do
			local T1 = T
			
			local function v7(p2)
				-- upvalues: AnalyticsModule (upval), p1 (copy)
				AnalyticsModule.reportPageHeartbeat(p2, p1)
			end
			
			local Enabled = false
			task.delay(Delay, function()
				-- upvalues: Enabled (ref), v7 (copy), i (copy)
				if not Enabled then
					v7(i)
				end
			end)
			
			T1[i] = function()
				-- upvalues: Enabled (ref)
				Enabled = true
			end
		end
	end
}