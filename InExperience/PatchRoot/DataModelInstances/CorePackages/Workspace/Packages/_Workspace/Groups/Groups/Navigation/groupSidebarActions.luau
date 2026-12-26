-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local T = {}
local T1 = {}
local T2 = {}

local function add(p1, Key, Value) --[[ Line: 16 | Recovered 3 calls inlined by the compiler ]]
	local List = p1[Key]
	
	if not List then
		List = {}
		p1[Key] = List
	end
	table.insert(List, Value)
	
	return function()
		-- upvalues: List (ref), Value (copy), p1 (copy), Key (copy)
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex then
			table.remove(List, FoundIndex)
		end
		if #List == 0 and p1[Key] == List then
			p1[Key] = nil
		end
	end
end

local function latest(p1, p2) --[[ Line: 34 | Recovered 4 calls inlined by the compiler ]]
	local v1 = if p2 then p1[p2] else nil
	
	return if v1 then v1[#v1] else nil
end

local function linkedHandler(p1)
	-- upvalues: T1 (copy), T (copy), latest (copy)
	local Entry = if p1 then T1[p1] else nil
	
	if not Entry then
		return nil
	end
	local LatestResult = nil
	for i = #Entry, 1, -1 do
		local Entry1 = Entry[i]
		LatestResult = latest(T, Entry1)
		
		if LatestResult then
			return LatestResult
		end
	end
	return nil
end

return {
	register = function(p2, p3)
		-- upvalues: T (copy), add (copy)
		return add(T, p2, p3)
	end,
	link = function(p2, p3)
		-- upvalues: T1 (copy), add (copy)
		return add(T1, p2, p3)
	end,
	openGroup = function(p2, p3, p4, p5, p6)
		-- upvalues: T (copy), T1 (copy), latest (copy)
		local LatestResult: (any, any, any, any) -> () = latest(T, p2)
		
		if not LatestResult then
			local Entry = if p2 then T1[p2] else nil
			
			if Entry then
				LatestResult = nil
				local LatestResult1 = nil
				
				for i = #Entry, 1, -1 do
					local Entry1 = Entry[i]
					LatestResult1 = latest(T, Entry1)
					
					if not LatestResult1 then
						continue
					end
					LatestResult = LatestResult1
					break
				end
			else
				LatestResult = nil
			end
		end
		if LatestResult then
			LatestResult(p3, p4, p5, p6)
		end
	end,
	registerExplore = function(p7, p8)
		-- upvalues: T2 (copy), add (copy)
		return add(T2, p7, p8)
	end,
	exploreClicked = function(p7)
		-- upvalues: T2 (copy), latest (copy)
		local LatestResult: () -> () = latest(T2, p7)
		
		if LatestResult then
			LatestResult()
		end
	end
}