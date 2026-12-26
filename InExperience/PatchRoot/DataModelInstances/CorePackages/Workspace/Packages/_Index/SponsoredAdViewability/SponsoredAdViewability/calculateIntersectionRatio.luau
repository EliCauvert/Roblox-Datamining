-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(Vector, Vector1, p1): number
	local ScaledX = Vector1.X * Vector1.Y
	
	if ScaledX <= 0 then
		return 0
	else
		local NewVector = Vector + Vector1
		local NewLargest = math.max(0, p1.min.X - Vector.X) + math.max(0, NewVector.X - p1.max.X)
		local NewLargest1 = math.max(0, p1.min.Y - Vector.Y) + math.max(0, NewVector.Y - p1.max.Y)
		local XDelta = Vector1.X - NewLargest
		local YDelta = Vector1.Y - NewLargest1
		
		return if XDelta <= 0 or YDelta <= 0 then 0 else XDelta * YDelta / ScaledX
	end
end