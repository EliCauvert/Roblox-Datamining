-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Data = { columns = 0, rows = 0, cardSize = Vector2.zero }

return function(Vector, A: number, Scale)
	-- upvalues: Data (copy)
	if A <= 0 or Vector.X <= 0 or Vector.Y <= 0 then
		return Data
	end
	local Data1 = Data
	local B = 0
	
	for i = 1, A do
		local CeiledI = math.ceil(A / i)
		local Smallest = math.min((Vector.X - (i - 1) * Scale) / i, (Vector.Y - (CeiledI - 1) * Scale) / CeiledI * 0.75)
		
		if B < Smallest then
			B = Smallest
			Data1 = {
				columns = i,
				rows = CeiledI,
				cardSize = Vector2.new(math.floor(Smallest), (math.floor(Smallest / 0.75)))
			}
		end
	end
	return Data1
end