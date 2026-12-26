-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

arg0, arg1 = ...

local function x1(p1, p2)
	return p1 + p2
end

local function x2(p1, p2)
	return p1 - p2
end

local function x3(p1, p2)
	return p2 - p1
end

local function x4(A: number, B: number): number
	return (tonumber(tostring(B % 1000) .. tostring((math.abs(A % 1000)))))
end

local function x5(A: number, B: number): number
	return (tonumber(tostring(B % 1337) .. tostring((math.abs(A % 1337)))))
end

local function x6(A: number, B: number): number --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	return A % 1000 * (B % 1000)
end

local function x7(A: number, B: number): number
	return A % 1337 * (B % 1337)
end

local function x8(p1, p2): number
	-- upvalues: x6 (copy)
	return x6(p1 + p2, p1 - p2)
end

local List = {
	1, 2, 3, 4, 5, 6, 7, 8
}
local _Random = Random.new(5)

for _ = 1, 32 do
	local NextIntegerResult = _Random:NextInteger(1, 8)
	local NextIntegerResult1 = _Random:NextInteger(1, 8)
	local Item = List[NextIntegerResult]
	List[NextIntegerResult] = List[NextIntegerResult1]
	List[NextIntegerResult1] = Item
end
local Map = {
	[List[1]] = x1,
	[List[2]] = x2,
	[List[3]] = x3,
	[List[4]] = x4,
	[List[5]] = x5,
	[List[6]] = x6,
	[List[7]] = x7,
	[List[8]] = x8
}

local function x9(p1: number, p2: number): number
	-- upvalues: Map (copy)
	local A = 393
	local Count = 1
	
	for _ = 1, 16 do
		A = (A + Map[math.abs(p2 + A + Count) % 8 + 1](A + p1, p2)) % 10000000
		Count += 1
	end
	return A
end

return (x9(arg0, arg1))