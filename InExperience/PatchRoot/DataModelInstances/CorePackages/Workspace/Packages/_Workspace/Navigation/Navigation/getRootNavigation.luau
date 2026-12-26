-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.types)

local function getRootNavigation(DangerouslyGetParentResult)
	-- upvalues: getRootNavigation (copy)
	local DangerouslyGetParentResult1 = DangerouslyGetParentResult._dangerouslyGetParent()
	
	return if DangerouslyGetParentResult1 then getRootNavigation(DangerouslyGetParentResult1) else DangerouslyGetParentResult
end

return getRootNavigation