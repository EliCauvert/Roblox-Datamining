local JestGlobalsModule = require(script:FindFirstAncestor("DesignTokens").Parent.Dev.JestGlobals)
local MemoByIdentityModule = require(script.Parent.memoByIdentity)
local ExpectFunction = JestGlobalsModule.expect
JestGlobalsModule.it("SHOULD build once per key and return the same table for it", function()
	-- upvalues: MemoByIdentityModule (copy), ExpectFunction (copy)
	local Count = 0
	local MemoByIdentityModuleResult = MemoByIdentityModule(function(p1)
		-- upvalues: Count (ref)
		Count += 1
		
		return { thickness = p1.size }
	end)
	local config = { size = 1 }
	local config1 = { size = 2 }
	ExpectFunction(MemoByIdentityModuleResult(config)).toBe(MemoByIdentityModuleResult(config))
	ExpectFunction(MemoByIdentityModuleResult(config1).thickness).toBe(2)
	ExpectFunction(MemoByIdentityModuleResult(config).thickness).toBe(1)
	ExpectFunction(Count).toBe(2)
end)