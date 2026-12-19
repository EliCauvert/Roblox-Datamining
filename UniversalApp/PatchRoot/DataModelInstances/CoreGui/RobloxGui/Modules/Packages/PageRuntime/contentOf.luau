local _ = script:FindFirstAncestor("PageRuntime").Parent
local DeclaredContentOfModule = require(script.Parent.declaredContentOf)

return function(p1, p2)
	-- upvalues: DeclaredContentOfModule (copy)
	if p2.content == "surfacing" then
		local Content = p1.content
		
		if Content ~= nil then
			return Content
		end
	end
	return DeclaredContentOfModule(p2)
end