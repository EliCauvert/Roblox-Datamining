-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2: number, p3: number, p4, p5, MaxValue: number)
	if MaxValue <= 0 or p2 <= 0 then
		return 1, 0
	else
		local A = p2 + p3
		local Floored = math.floor(p1 / A)
		
		return math.clamp((if p1 - Floored * A < p2 then Floored else Floored + 1) + 1, 1, MaxValue), (math.clamp(math.ceil(p1 / A + (p4 + (p5 or 0))), 1, MaxValue))
	end
end