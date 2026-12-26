-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local function getOverflowWindowStart(ClampedValue: number): number --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	return (math.max(ClampedValue - 2, 1))
end

local function getDefaultDots(ClampedValue, Smallest, Size)
	local List = {}
	
	for i = 1, Smallest do
		local Data = { isActive = i == ClampedValue }
		Data.page = i
		Data.size = Size
		table.insert(List, Data)
	end
	return List
end

local function getOverflowDots(ClampedValue: number, Largest: number, p1, p2, p3)
	local List = {}
	
	for i = p1, math.min(ClampedValue + 2, Largest) do
		local Data = { isActive = i == ClampedValue }
		Data.page = i
		Data.size = if math.abs(i - ClampedValue) == 2 then p3 else p2
		table.insert(List, Data)
	end
	return List
end

return function(Size, p4, Value1: number, Value: number)
	-- upvalues: getOverflowDots (copy), getDefaultDots (copy), getOverflowWindowStart (copy)
	local Largest = math.max(math.floor(Value), 1)
	local ClampedValue = math.clamp(math.floor(Value1), 1, Largest)
	local Smallest = math.min(Largest, 5)
	local IsLargestAbove = Largest > 5
	local OverflowWindowStart: number = if IsLargestAbove then getOverflowWindowStart(ClampedValue) else 1
	
	return {
		activeVisibleIndex = ClampedValue - OverflowWindowStart + 1,
		page = ClampedValue,
		dots = if IsLargestAbove then getOverflowDots(ClampedValue, Largest, OverflowWindowStart, Size, p4) else getDefaultDots(ClampedValue, Smallest, Size),
		count = Largest
	}
end