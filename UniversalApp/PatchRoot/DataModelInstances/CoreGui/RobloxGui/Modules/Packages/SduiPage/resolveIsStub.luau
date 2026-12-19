local _ = script:FindFirstAncestor("SduiPage").Parent
local Frozen = table.freeze({})

return function(p1, p2)
	-- upvalues: Frozen (copy)
	return p1 ~= nil and p1.isStub ~= nil and p1.isStub(p2 or Frozen)
end