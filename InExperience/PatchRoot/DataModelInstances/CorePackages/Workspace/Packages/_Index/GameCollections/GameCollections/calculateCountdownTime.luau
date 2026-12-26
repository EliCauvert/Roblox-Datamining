-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(A: number)
	local B = A + 59
	local Floored = 0
	local Floored1 = 0
	local Floored2 = 0
	
	if B >= 86400 then
		Floored = math.floor(B / 86400)
		B -= Floored * 86400
	end
	if B >= 3600 then
		Floored1 = math.floor(B / 3600)
		B -= Floored1 * 3600
	end
	if B > 0 then
		Floored2 = math.floor(B / 60)
	end
	return { days = Floored, hours = Floored1, minutes = Floored2 }
end