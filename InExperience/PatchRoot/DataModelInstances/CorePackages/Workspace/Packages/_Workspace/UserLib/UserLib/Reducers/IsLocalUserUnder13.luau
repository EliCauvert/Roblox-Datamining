-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SetLocalUserUnder13Module = require(script:FindFirstAncestor("UserLib").Actions.SetLocalUserUnder13)

return function(Enabled, p1)
	-- upvalues: SetLocalUserUnder13Module (copy)
	local IsEnabled = Enabled == true
	
	return if p1.type == SetLocalUserUnder13Module.name then p1.isUnder13 else IsEnabled
end