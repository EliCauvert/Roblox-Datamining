-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local _ = require(script.Parent.swipeMath)

return function(ReducedMotion)
	local Str = "idle"
	local Flag = false
	local Flag1 = false
	local ReducedMotion1 = ReducedMotion
	
	local function arrive(List)
		-- upvalues: Str (ref)
		if Str == "entering" or Str == "settling" then
			Str = "resting"
			table.insert(List, { kind = "restartTimer" })
			
			return
		end
		if Str == "leaving" then
			Str = "gone"
			table.insert(List, { kind = "exited" })
		end
	end
	
	local function moveTo(List, Target, CarryVelocity)
		-- upvalues: ReducedMotion1 (ref), arrive (copy)
		if ReducedMotion1 then
			table.insert(List, { kind = "jump", target = Target })
			arrive(List)
		else
			table.insert(List, {
				kind = "spring",
				target = Target,
				carryVelocity = CarryVelocity
			})
		end
	end
	
	local function collapse(List) --[[ Line: 87 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Flag1 (ref)
		if Flag1 then
			Flag1 = false
			table.insert(List, { kind = "collapse" })
		end
	end
	
	return {
		getPhase = function()
			-- upvalues: Str (ref)
			return Str
		end,
		isExpanded = function()
			-- upvalues: Flag1 (ref)
			return Flag1
		end,
		setReducedMotion = function(Value)
			-- upvalues: ReducedMotion1 (ref)
			ReducedMotion1 = Value
		end,
		start = function()
			-- upvalues: Str (ref), ReducedMotion1 (ref), moveTo (copy)
			local JumpInfos = {}
			
			if Str ~= "idle" then
				return JumpInfos
			end
			Str = "entering"
			
			if not ReducedMotion1 then
				table.insert(JumpInfos, { kind = "jump", target = "exit" })
			end
			moveTo(JumpInfos, "rest", false)
			
			return JumpInfos
		end,
		press = function()
			-- upvalues: Flag (ref), Str (ref)
			local StopSpringInfos = {}
			
			if Flag or Str == "idle" or Str == "leaving" or Str == "gone" then
				return StopSpringInfos
			end
			Flag = true
			
			if Str == "entering" or Str == "settling" then
				table.insert(StopSpringInfos, { kind = "stopSpring" })
			end
			return StopSpringInfos
		end,
		scroll = function()
			-- upvalues: Flag (ref), Flag1 (ref), Str (ref)
			local List = {}
			
			if Flag and not Flag1 then
				Str = "dragging"
				Flag1 = true
				table.insert(List, { kind = "expand" })
				table.insert(List, { kind = "pauseTimer" })
				
				return List
			else
				return List
			end
		end,
		release = function(p1)
			-- upvalues: Flag (ref), Str (ref), Flag1 (ref), moveTo (copy), collapse (copy)
			local DismissInfos = {}
			
			if not Flag then
				return DismissInfos
			end
			Flag = false
			
			if Str == "dragging" then
				collapse(DismissInfos)
				if p1 == "dismiss" then
					Str = "leaving"
					table.insert(DismissInfos, { kind = "dismiss" })
					moveTo(DismissInfos, "exit", true)
					
					return DismissInfos
				else
					Str = "settling"
					moveTo(DismissInfos, "rest", true)
					
					return DismissInfos
				end
			else
				if Str == "entering" or Str == "settling" then
					moveTo(DismissInfos, "rest", false)
				end
				return DismissInfos
			end
		end,
		requestExit = function()
			-- upvalues: Str (ref), Flag (ref), Flag1 (ref), moveTo (copy), collapse (copy)
			local List = {}
			
			if Str == "leaving" or Str == "gone" then
				return List
			end
			if Str == "idle" then
				Str = "gone"
				table.insert(List, { kind = "exited" })
				
				return List
			end
			Flag = false
			collapse(List)
			Str = "leaving"
			table.insert(List, { kind = "pauseTimer" })
			moveTo(List, "exit", false)
			
			return List
		end,
		settled = function()
			-- upvalues: Flag (ref), arrive (copy)
			local T = {}
			
			if not Flag then
				arrive(T)
			end
			return T
		end
	}
end