-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _09aFAF809aFAF409aFAF409aFAF409aFAF12 = require(script:FindFirstAncestor("SquadsCore").Parent.RegExp)("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$")

return function(p1): boolean
	-- upvalues: _09aFAF809aFAF409aFAF409aFAF409aFAF12 (copy)
	return if p1 and p1 ~= "" and _09aFAF809aFAF409aFAF409aFAF409aFAF12:exec(p1) then true else false
end