local _ = script:FindFirstAncestor("SduiPage").Parent
local Frozen = table.freeze({})

return function(p1, p2, p3)
	-- upvalues: Frozen (copy)
	local v1 = require(script.Parent.getSduiDefinition)(p1)
	
	if p2 == nil or p2.beforePageBuild == nil or v1 and v1.dataRequest then
		return nil
	else
		local BeforePageBuildFunction = p2.beforePageBuild
		
		return function(p4, p5)
			-- upvalues: BeforePageBuildFunction (copy), p3 (copy), Frozen (upval)
			if p4.streamFrame == nil and next(p4) ~= nil then
				BeforePageBuildFunction(p4, p3 or Frozen, p5)
				
				return
			end
		end
	end
end