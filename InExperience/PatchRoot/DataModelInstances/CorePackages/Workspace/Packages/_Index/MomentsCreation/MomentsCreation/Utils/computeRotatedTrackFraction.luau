-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2, p3: number, Degrees: number): number
	if p3 <= 0 then
		return 0
	else
		local RadiansDegrees = math.rad(Degrees)
		
		return (math.clamp((p1 - p2):Dot((Vector2.new(math.cos(RadiansDegrees), (math.sin(RadiansDegrees))))) / p3 + 0.5, 0, 1))
	end
end