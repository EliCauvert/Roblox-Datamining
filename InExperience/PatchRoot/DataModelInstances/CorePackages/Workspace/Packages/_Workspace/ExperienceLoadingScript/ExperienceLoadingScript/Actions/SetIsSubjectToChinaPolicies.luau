-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("ExperienceLoadingScript").Parent
local RoduxModule = require(Parent.Rodux)
local ArgCheckModule = require(Parent.ArgCheck)

return RoduxModule.makeActionCreator(script.Name, function(IsSubjectToChinaPolicies)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(IsSubjectToChinaPolicies, "boolean", "SetIsSubjectToChinaPolicies action expects isSubjectToChinaPolicies to be a boolean")
	
	return { isSubjectToChinaPolicies = IsSubjectToChinaPolicies }
end)