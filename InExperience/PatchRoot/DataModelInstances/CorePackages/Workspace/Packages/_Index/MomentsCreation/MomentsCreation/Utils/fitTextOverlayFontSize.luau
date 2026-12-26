-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local TextService = game:GetService("TextService")

local function wrappedHeight(String, FontSize, p1, X) --[[ Line: 13 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: TextService (copy)
	return TextService:GetTextSize(String, FontSize, p1, Vector2.new(X, 1000000)).Y
end

return function(p1, p2, p3, p4: number, p5: number, p6)
	-- upvalues: TextService (copy), wrappedHeight (copy)
	if p1 == "" or p4 <= 0 or p5 <= 0 or p3 <= p6 then
		return p3
	end
	if wrappedHeight(p1, p3, p2, p4) <= p5 then
		return p3
	end
	local v1 = p6
	local v2 = p3
	
	for _ = 1, 8 do
		local v3 = (v1 + v2) / 2
		
		if wrappedHeight(p1, v3, p2, p4) <= p5 then
			v1 = v3
		else
			v2 = v3
		end
	end
	return v1
end