-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CreateSignalFunction = require(script:FindFirstAncestor("ExpChat").Parent.Signals).createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local T = {}
	local Flags = {
		isInsideRenderDistance = false,
		isInsideMaximizeDistance = false
	}
	
	local function getKey(p1): string --[[ Line: 38 | Recovered 4 calls inlined by the compiler ]]
		return (tostring(p1))
	end
	
	return {
		getUserProximityState = function(p1)
			-- upvalues: T (copy), CreateSignalFunction (upval), Flags (copy), getKey (copy)
			local Key: string = getKey(p1)
			
			if not T[Key] then
				local Signal, Signal2 = CreateSignalFunction(Flags)
				T[Key] = { getter = Signal, setter = Signal2 }
			end
			return T[Key].getter
		end,
		updateProximity = function(p1, IsInsideRenderDistance, IsInsideMaximizeDistance)
			-- upvalues: T (copy), CreateSignalFunction (upval), Flags (copy), getKey (copy)
			local Key: string = getKey(p1)
			
			if not T[Key] then
				local Key1: string = getKey(p1)
				
				if not T[Key1] then
					local Signal, Signal2 = CreateSignalFunction(Flags)
					T[Key1] = { getter = Signal, setter = Signal2 }
				end
				local _ = T[Key1].getter
			end
			T[Key].setter({
				isInsideRenderDistance = IsInsideRenderDistance,
				isInsideMaximizeDistance = IsInsideMaximizeDistance
			})
		end,
		removeUser = function(p1)
			-- upvalues: T (copy), Flags (copy), getKey (copy)
			local Key: string = getKey(p1)
			
			if T[Key] then
				T[Key].setter(Flags)
				T[Key] = nil
			end
		end
	}
end