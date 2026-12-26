-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(A: number, Callback, B: number, C: number)
	local Largest = math.max(1, B)
	local Largest1 = math.max(0, math.min(A, C) - Largest + 1)
	local Buffer = table.create(Largest1)
	
	for i = 1, Largest1 do
		Buffer[i] = Callback(Largest + i - 1)
	end
	return Buffer
end