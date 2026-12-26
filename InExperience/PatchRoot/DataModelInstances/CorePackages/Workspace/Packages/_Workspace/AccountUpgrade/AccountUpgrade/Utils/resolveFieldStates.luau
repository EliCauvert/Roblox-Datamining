-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local _ = require(AccountUpgrade.AccountUpgradeField)
local _ = require(AccountUpgrade.FlowSpec)

return function(p1)
	local T = {}
	
	for _, OptionalField in ipairs(p1.spec.optionalFields) do
		T[OptionalField] = { isUnlocked = true, blockingField = nil }
	end
	local BlockingField = nil
	
	for _, RequiredField in ipairs(p1.spec.requiredFields) do
		T[RequiredField] = {
			isUnlocked = BlockingField == nil,
			blockingField = BlockingField
		}
		
		if not p1.isSatisfied[RequiredField] and BlockingField == nil then
			BlockingField = RequiredField
		end
	end
	return T
end