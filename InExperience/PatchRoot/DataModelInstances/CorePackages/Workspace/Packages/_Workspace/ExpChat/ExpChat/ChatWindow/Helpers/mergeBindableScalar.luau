-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("ExpChat").Parent.React)

local function calculateScaled(p1: number, Alpha): number --[[ Line: 6 | Recovered 1 call inlined by the compiler ]]
	return p1 + Alpha * (1 - p1)
end

return function(p1, p2)
	-- upvalues: ReactModule (copy), calculateScaled (copy)
	return ReactModule.joinBindings(if typeof(p1) == "number" then { p2 } else { p2, p1 }):map(function(Entry)
		-- upvalues: p1 (copy), calculateScaled (upval)
		local Entry1 = Entry[1]
		local Entry2 = Entry[2] or p1
		
		return if Entry2 == nil then 1 else calculateScaled(Entry2, Entry1)
	end)
end