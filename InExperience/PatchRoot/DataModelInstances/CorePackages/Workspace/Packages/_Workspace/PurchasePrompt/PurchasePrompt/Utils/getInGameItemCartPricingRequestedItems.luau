-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("PurchasePrompt").types)

return function(p1)
	if type(p1) == "table" then
		local Namespace = p1.namespace
		local TargetIdentifier = p1.targetIdentifier
		
		return if type(Namespace) == "string" and Namespace ~= "" and (type(TargetIdentifier) == "string" and TargetIdentifier ~= "") then {
			{
				productIdentifier = {
					namespace = Namespace,
					targetIdentifier = TargetIdentifier
				}
			}
		} else nil
	else
		return nil
	end
end