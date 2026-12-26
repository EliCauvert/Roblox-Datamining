-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(A: number, B: number, C: number): number
	local Smallest = math.min(math.floor(A - B), 0)
	
	return if C == nil or not (C > 0) or not (C < B) then Smallest else math.max(Smallest, C - B)
end