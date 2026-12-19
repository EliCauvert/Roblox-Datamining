local DeriveDataKeyModule = require(script:FindFirstAncestor("SduiPage").Parent.PageRuntime.deriveDataKey)
local Frozen = table.freeze({})

return function(p1, p2, p3)
	-- upvalues: DeriveDataKeyModule (copy), Frozen (copy)
	return if p1 == nil or p1.dataKey == nil then DeriveDataKeyModule(p3, p2) else p1.dataKey(p2 or Frozen)
end