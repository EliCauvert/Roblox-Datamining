-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Parent.React)
local FullBleedModule = require(script.Parent.FullBleed)

local function getElementType(p1) --[[ Line: 8 | Recovered 1 call inlined by the compiler ]]
	return if type(p1) == "table" then p1.type else nil
end

return function(p1): boolean
	-- upvalues: ReactModule (copy), FullBleedModule (copy), getElementType (copy)
	local Flag = false
	ReactModule.Children.forEach(p1, function(p2)
		-- upvalues: FullBleedModule (upval), Flag (ref), getElementType (upval)
		if getElementType(p2) == FullBleedModule then
			Flag = true
		end
	end)
	
	return Flag
end