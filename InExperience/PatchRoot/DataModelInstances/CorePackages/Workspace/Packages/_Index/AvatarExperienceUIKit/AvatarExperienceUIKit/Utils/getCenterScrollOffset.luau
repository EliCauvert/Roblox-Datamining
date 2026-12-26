-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, Scale: number, p2: number, p3: number)
	if p3 <= 0 then
		return nil
	else
		local Largest = math.max(0, p1 + Scale * 0.5 - p3 * 0.5)
		
		return if math.abs(Largest - p2) < 1 then nil else Largest
	end
end