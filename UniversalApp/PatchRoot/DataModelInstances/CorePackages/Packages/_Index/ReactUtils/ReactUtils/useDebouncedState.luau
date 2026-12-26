-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("ReactUtils").Parent.React)
local UseDebounceModule = require(script.Parent.useDebounce)

return function(p1, p2)
	-- upvalues: ReactModule (copy), UseDebounceModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1)
	
	return UseDebounceModule(UseStateResult, p2), UseStateResult2
end