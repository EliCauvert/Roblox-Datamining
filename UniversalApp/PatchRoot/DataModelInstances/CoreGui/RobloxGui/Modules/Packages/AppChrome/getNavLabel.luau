local Parent = script:FindFirstAncestor("AppChrome").Parent
local IsLongNavNamesOnModule = require(script.Parent.isLongNavNamesOn)

return function(p1, p2)
	-- upvalues: Parent (copy), IsLongNavNamesOnModule (copy)
	local v1 = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getText(p1)(p2)
	
	return if IsLongNavNamesOnModule(p2) then v1 .. " with a long debug name" else v1
end