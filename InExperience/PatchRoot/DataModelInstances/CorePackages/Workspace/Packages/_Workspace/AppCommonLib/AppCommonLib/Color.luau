-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Module = {
	RgbFromHex = function(A: number)
		assert(A >= 0 and A <= 16777215, "RgbFromHex: Out of range")
		local B = A % 256
		local C = (A - B) / 256
		local D = C % 256
		
		return (C - D) / 256, D, B
	end
}

function Module.Color3FromHex(p1): Color3
	-- upvalues: Module (copy)
	return Color3.fromRGB(Module.RgbFromHex(p1))
end

return Module