-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local Signal = require(Parent.AppCommonLib).Signal

return function()
	-- upvalues: ReactModule (copy), Signal (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		UseRefResult.current = Signal.new()
	end
	local Current = UseRefResult.current
	ReactModule.useEffect(function()
		-- upvalues: Current (copy)
		Current:fire()
		local Flag = false
		local DelayedThread = nil
		
		local function scheduleNext() --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Flag (ref), DelayedThread (ref), Current (upval), scheduleNext (copy)
			if not Flag then
				DelayedThread = task.delay(1, function()
					-- upvalues: Flag (upval), Current (upval), scheduleNext (upval)
					if not Flag then
						Current:fire()
						scheduleNext()
					end
				end)
			end
		end
		
		
		scheduleNext()
		return function()
			-- upvalues: Flag (ref), DelayedThread (ref)
			Flag = true
			
			if DelayedThread then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
		end
	end, {})
	
	return Current
end