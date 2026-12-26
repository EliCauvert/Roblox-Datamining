-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CryoModule = require(script:FindFirstAncestor("SduiSharedUtilities").Parent.Cryo)

return function(List, p1)
	-- upvalues: CryoModule (copy)
	local JoinResult = CryoModule.Dictionary.join(p1 or {}, {})
	
	for i, Value in List do
		local JoinResultEntry = JoinResult[i]
		JoinResult[i] = if JoinResultEntry then CryoModule.Dictionary.join(JoinResultEntry, Value) else Value
	end
	return JoinResult
end