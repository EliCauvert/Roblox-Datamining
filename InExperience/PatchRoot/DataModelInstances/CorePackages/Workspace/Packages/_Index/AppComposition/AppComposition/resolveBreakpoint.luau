-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Breakpoint = require(script:FindFirstAncestor("AppComposition").Parent.Foundation).Enums.Breakpoint
local Map = {
	[Breakpoint.XSmall] = 360,
	[Breakpoint.Small] = 600,
	[Breakpoint.Medium] = 1140,
	[Breakpoint.Large] = 1520,
	[Breakpoint.XLarge] = 1920,
	[Breakpoint.XXLarge] = math.huge
}
local List = {
	Breakpoint.XSmall, Breakpoint.Small, Breakpoint.Medium, Breakpoint.Large,
	Breakpoint.XLarge, Breakpoint.XXLarge
}

return function(p1)
	-- upvalues: List (copy), Map (copy), Breakpoint (copy)
	for _, Value in List do
		if p1 <= (Map[Value] or 0) then
			return Value
		end
	end
	return Breakpoint.XXLarge
end