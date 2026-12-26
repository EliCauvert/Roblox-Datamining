-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UnifiedEventLogConstantsModule = require(script.Parent.UnifiedEventLogConstants)

return function(p1, p2)
	-- upvalues: UnifiedEventLogConstantsModule (copy)
	if p2[UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "selectedItemIndex"] ~= nil then
		p1.selectedItemIndex = nil
	end
	if p2[UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "keyword"] ~= nil then
		p1.keyword = nil
	end
	return p1
end