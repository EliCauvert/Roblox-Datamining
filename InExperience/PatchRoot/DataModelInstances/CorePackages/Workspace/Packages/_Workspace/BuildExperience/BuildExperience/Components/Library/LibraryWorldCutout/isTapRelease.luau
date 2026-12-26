-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1, p2): boolean
	if p1 == nil or p2 == nil then
		return true
	else
		local PositionDelta = p2.Position - p1
		
		return Vector2.new(PositionDelta.X, PositionDelta.Y).Magnitude <= 10
	end
end