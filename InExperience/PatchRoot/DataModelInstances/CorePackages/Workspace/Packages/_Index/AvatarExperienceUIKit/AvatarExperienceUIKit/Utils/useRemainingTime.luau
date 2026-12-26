-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceUIKit").Parent.React)
local GetRemainingTimeModule = require(script.Parent.getRemainingTime)
local Config = { days = 86400, hours = 3600, minutes = 60, seconds = 1 }

local function getNextTickInterval(p1): number --[[ Line: 56 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config (copy)
	return (math.max(p1.secondsRemaining - p1.value * Config[p1.unit] + 1, 0.05))
end

return function(p1)
	-- upvalues: ReactModule (copy), GetRemainingTimeModule (copy), Config (copy), getNextTickInterval (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: GetRemainingTimeModule (upval), p1 (copy)
		return GetRemainingTimeModule(p1)
	end)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), GetRemainingTimeModule (upval), Config (upval), getNextTickInterval (upval)
		if not p1 then
			UseStateResult2(nil)
			
			return
		end
		local Flag = false
		local DelayedThread = nil
		
		local function tick() --[[ Line: 76 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Flag (ref), GetRemainingTimeModule (upval), p1 (upval), UseStateResult2 (upval), DelayedThread (ref), Config (upval), tick (copy), getNextTickInterval (upval)
			if Flag then return end
			local RemainingTimeModule = GetRemainingTimeModule(p1)
			UseStateResult2(RemainingTimeModule)
			
			if RemainingTimeModule and not (RemainingTimeModule.value < 0) then
				DelayedThread = task.delay(getNextTickInterval(RemainingTimeModule), tick)
			end
		end
		
		
		tick()
		return function()
			-- upvalues: Flag (ref), DelayedThread (ref)
			Flag = true
			
			if DelayedThread then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
		end
	end, { p1 })
	
	return UseStateResult
end