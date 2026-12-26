-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ArgCheckModule = require(game:GetService("CorePackages").Workspace.Packages.ArgCheck)
local List = {
	50,
	128,
	150,
	256,
	512
}

return function(p1)
	-- upvalues: ArgCheckModule (copy), List (copy)
	ArgCheckModule.isNonNegativeNumber(p1, "Game Icon Size")
	local CountList = #List
	
	for _, Value in ipairs(List) do
		if p1 <= Value then
			return Value
		end
	end
	return List[CountList]
end