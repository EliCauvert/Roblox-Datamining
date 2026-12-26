-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local WithDefaultsModule = require(script:FindFirstAncestor("Foundation").Utility.withDefaults)
local UseInputGroupModule = require(script.Parent.useInputGroup)

return function(p1, p2)
	-- upvalues: UseInputGroupModule (copy), WithDefaultsModule (copy)
	return WithDefaultsModule(p1, WithDefaultsModule(UseInputGroupModule(), p2))
end