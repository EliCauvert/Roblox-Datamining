-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Module = {}
Module.__index = Module

function Module.new(LineIndex, Index)
	-- upvalues: Module (copy)
	return (setmetatable({ lineIndex = LineIndex, index = Index }, Module))
end

function Module:equals(p1): boolean
	return self == p1 or p1 ~= nil and (self.lineIndex == p1.lineIndex and self.index == p1.index)
end

local function compare(Index, Index1): number --[[ Line: 42 | Recovered 2 calls inlined by the compiler ]]
	return if Index < Index1 then -1 elseif Index == Index1 then 0 else 1
end

function Module:compareTo(p1): number
	-- upvalues: compare (copy)
	local LineIndex = self.lineIndex
	local LineIndex1 = p1.lineIndex
	local CompareResult: number = compare(LineIndex, LineIndex1)
	
	if CompareResult == 0 then
		local Index = self.index
		local Index1 = p1.index
		
		return compare(Index, Index1)
	else
		return CompareResult
	end
end

return Module