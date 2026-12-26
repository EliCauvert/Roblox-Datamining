-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local _ = require(SduiCoreSystem.Parent.UniversalAppPolicy)
local ResolveSduiPolicyFieldModule = require(SduiCoreSystem.ClientBinding.resolveSduiPolicyField)

local function checkSingleField(p1, p2): boolean --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ResolveSduiPolicyFieldModule (copy)
	if type(p2) ~= "string" then
		return false
	end
	local ResolveSduiPolicyFieldModuleResult, ResolveSduiPolicyFieldModuleResult2 = ResolveSduiPolicyFieldModule(p1, p2)
	
	if ResolveSduiPolicyFieldModuleResult then
		return not not ResolveSduiPolicyFieldModuleResult2
	else
		local RawPolicy = p1.getRawPolicy()
		
		return RawPolicy ~= nil and not not RawPolicy[p2]
	end
end

return function(p1, List): boolean
	-- upvalues: ResolveSduiPolicyFieldModule (copy), checkSingleField (copy)
	if p1 == nil or type(List) ~= "table" then
		return false
	end
	if #List == 0 then
		return false
	end
	for _, Value in List do
		local CheckSingleFieldResult: boolean = checkSingleField(p1, Value)
		if not CheckSingleFieldResult then
			return false
		end
	end
	return true
end