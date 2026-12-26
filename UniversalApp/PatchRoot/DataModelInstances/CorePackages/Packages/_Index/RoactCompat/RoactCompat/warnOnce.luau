-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Console = require(script.Parent.Parent.Shared).console
local T = {}

return function(Key, p1)
	-- upvalues: T (copy), Console (copy)
	if not T[Key] then
		Console.warn("The legacy Roact API '%s' is deprecated, and will be removed in a future release.\n\n%s", Key, p1)
	end
	T[Key] = true
end