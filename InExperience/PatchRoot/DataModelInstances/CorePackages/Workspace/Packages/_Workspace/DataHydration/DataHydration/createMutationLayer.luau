-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local _ = require(DataHydration.DataHydrationTypes)

return function()
	-- upvalues: SignalsModule (copy), CryoModule (copy)
	local T = {}
	local T1 = {}
	local T2 = {}
	local T3 = {}
	
	local function getOrCreateMutationSignal(p1)
		-- upvalues: T (copy), T1 (copy), SignalsModule (upval)
		if not T[p1] then
			T[p1], T1[p1] = SignalsModule.createSignal(nil)
		end
		return T[p1], T1[p1]
	end
	
	return {
		set = function(p1, p2)
			-- upvalues: T (copy), T1 (copy), SignalsModule (upval), CryoModule (upval)
			if not T[p1] then
				T[p1], T1[p1] = SignalsModule.createSignal(nil)
			end
			local Entry: (any) -> () = T1[p1]
			local v1 = T[p1](false)
			
			if type(v1) == "table" and type(p2) == "table" then
				Entry((CryoModule.Dictionary.union(v1, p2)))
			else
				Entry(p2)
			end
		end,
		clear = function(Key)
			-- upvalues: T1 (copy), T3 (ref)
			if T1[Key] then
				T1[Key](nil)
			end
			T3[Key] = nil
		end,
		has = function(p1): boolean
			-- upvalues: T (copy)
			return if T[p1] then T[p1](false) ~= nil else false
		end,
		get = function(p1)
			-- upvalues: T (copy)
			if T[p1] then
				return T[p1](false)
			else
				return nil
			end
		end,
		markCommitted = function(Key)
			-- upvalues: T (copy), T3 (ref)
			if if T[Key] then T[Key](false) ~= nil else false then
				T3[Key] = true
			end
		end,
		isCommitted = function(p1): boolean
			-- upvalues: T3 (ref)
			return T3[p1] == true
		end,
		drainCommitted = function(List, Callback: (any, any) -> ())
			-- upvalues: T3 (ref), T (copy), T1 (copy)
			for _, Value in List do
				if T3[Value] then
					local v1 = T[Value] and T[Value](false) or nil
					
					if v1 ~= nil then
						Callback(Value, v1)
					end
					if T1[Value] then
						T1[Value](nil)
					end
					T3[Value] = nil
				end
			end
		end,
		getMergedResult = function(Key, p1)
			-- upvalues: T2 (ref), T (copy), T1 (copy), SignalsModule (upval), CryoModule (upval)
			if T2[Key] then
				return T2[Key]
			end
			if not T[Key] then
				T[Key], T1[Key] = SignalsModule.createSignal(nil)
			end
			local Entry = T[Key]
			local _ = T1[Key]
			T2[Key] = {
				data = SignalsModule.createComputed(function(p2)
					-- upvalues: Entry (copy), p1 (copy), CryoModule (upval)
					local EntryResult = Entry(p2)
					local DataResult = p1.data(p2)
					
					return if EntryResult == nil then DataResult elseif type(EntryResult) == "table" then CryoModule.Dictionary.join(if type(DataResult) == "table" then DataResult else {}, EntryResult) else EntryResult
				end),
				status = p1.status
			}
			
			return T2[Key]
		end,
		clearAll = function()
			-- upvalues: T1 (copy), T3 (ref), T2 (ref)
			for _, Value in T1 do
				Value(nil)
			end
			T3 = {}
			T2 = {}
		end
	}
end