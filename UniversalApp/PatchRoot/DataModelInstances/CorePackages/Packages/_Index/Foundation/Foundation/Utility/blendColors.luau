-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script:FindFirstAncestor("Foundation").Components.Types)

return function(p1, p2)
	local A = 1 - (p2.Transparency or 0)
	local B = 1 - (p1.Transparency or 0)
	
	if A == 1 or B == 0 or p1.Color3 == nil then
		return p2
	elseif A == 0 then
		return p1
	else
		local C = 1 - A
		local D = A + B * C
		local v1 = D > 0 and 1 / D or 0
		
		return {
			Color3 = Color3.new((p2.Color3.R * A + p1.Color3.R * (B * C)) * v1, (p2.Color3.G * A + p1.Color3.G * (B * C)) * v1, (p2.Color3.B * A + p1.Color3.B * (B * C)) * v1),
			Transparency = 1 - D
		}
	end
end