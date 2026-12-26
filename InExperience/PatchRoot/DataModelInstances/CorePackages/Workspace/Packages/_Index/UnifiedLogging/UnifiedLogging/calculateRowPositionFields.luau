-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local function calculateRowOnPage(Ceiled, A): number --[[ Line: 1 | Recovered 1 call inlined by the compiler ]]
	return if A and typeof(A) == "number" then A + Ceiled - 1 else -1
end

return function(A: number, B: number, C: number)
	-- upvalues: calculateRowOnPage (copy)
	if not A or typeof(A) ~= "number" or A <= 0 or not B or typeof(B) ~= "number" or B <= 0 then
		return { positionInRow = -1, rowInSort = -1, rowOnPage = -1 }
	else
		local Ceiled = math.ceil(A / B)
		
		return {
			positionInRow = (A - 1) % B + 1,
			rowInSort = Ceiled,
			rowOnPage = calculateRowOnPage(Ceiled, C)
		}
	end
end