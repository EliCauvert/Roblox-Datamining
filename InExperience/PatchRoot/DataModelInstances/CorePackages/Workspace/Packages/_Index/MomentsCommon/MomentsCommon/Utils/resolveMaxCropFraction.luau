-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local function isLandscape(Vector): boolean --[[ Line: 14 | Recovered 2 calls inlined by the compiler ]]
	return Vector.Y < Vector.X
end

return function(Vector, p1, p2, p3)
	-- upvalues: isLandscape (copy)
	if p1 == nil or Vector.X == 0 or Vector.Y == 0 then
		return 0
	else
		local IsLandscape: boolean = isLandscape(p1)
		
		return if IsLandscape == isLandscape(Vector) then if IsLandscape and not p3 then 0 else p2 else 0
	end
end