-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("Foundation").Parent
local _ = require(Parent.React)
local UseClockFunction = require(Parent.ReactUtils).useClock

return function(p1)
	-- upvalues: UseClockFunction (copy)
	return UseClockFunction():map(function(Scale: number)
		-- upvalues: p1 (copy)
		return Scale * 360 * (p1 or 1)
	end)
end