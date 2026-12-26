-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CreateSignalFunction = require(script:FindFirstAncestor("ExpChat").Parent.Signals).createSignal

local function findFirstChildByNameAndClass(Ter, Name, ClassName)
	if not Ter then
		return nil
	end
	for _, Child in ipairs(Ter:GetChildren()) do
		if Child.Name == Name and Child:IsA(ClassName) then
			return Child
		end
	end
	return nil
end

return function()
	-- upvalues: CreateSignalFunction (copy), findFirstChildByNameAndClass (copy)
	local T = {}
	
	local function getKey(p1): string --[[ Line: 37 | Recovered 5 calls inlined by the compiler ]]
		return (tostring(p1))
	end
	
	return {
		getAdornee = function(p1)
			-- upvalues: T (copy), CreateSignalFunction (upval), getKey (copy)
			local Key: string = getKey(p1)
			
			if not T[Key] then
				local Signal, Signal2 = CreateSignalFunction(nil)
				T[Key] = { getter = Signal, setter = Signal2 }
			end
			return T[Key].getter
		end,
		handleAdorneeAdded = function(p1, p2, Humanoid)
			-- upvalues: findFirstChildByNameAndClass (upval), T (copy), CreateSignalFunction (upval), getKey (copy)
			local Key: string = getKey(p1)
			local Head = findFirstChildByNameAndClass(p2, "Head", "BasePart")
			local Head1 = if Humanoid.Health == 0 then Head else p2
			
			if not T[Key] then
				local Key1: string = getKey(p1)
				
				if not T[Key1] then
					local Signal, Signal2 = CreateSignalFunction(nil)
					T[Key1] = { getter = Signal, setter = Signal2 }
				end
				local _ = T[Key1].getter
			end
			T[Key].setter(Head1)
		end,
		handleHumanoidDied = function(p1)
			-- upvalues: T (copy), findFirstChildByNameAndClass (upval), getKey (copy)
			local Key: string = getKey(p1)
			
			if T[Key] then
				local Ter = T[Key].getter(false)
				local Head = if Ter then findFirstChildByNameAndClass(Ter, "Head", "BasePart") or Ter else nil
				T[Key].setter(Head)
			end
		end,
		handlePlayerRemoved = function(p1)
			-- upvalues: T (copy), getKey (copy)
			local Key: string = getKey(p1)
			
			if T[Key] then
				T[Key].setter(nil)
			end
			T[Key] = nil
		end
	}
end