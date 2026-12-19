local CreatePageFunction = require(script:FindFirstAncestor("SduiPage").Parent.PageRuntime.createPage).createPage
local BindBeforePageBuildModule = require(script.Parent.bindBeforePageBuild)
local CreateSduiAdapterModule = require(script.Parent.createSduiAdapter)
local ResolveDataKeyModule = require(script.Parent.resolveDataKey)

return function(Definition, p1, p2)
	-- upvalues: CreatePageFunction (copy), CreateSduiAdapterModule (copy), ResolveDataKeyModule (copy), BindBeforePageBuildModule (copy)
	local t = {}
	local Page = CreatePageFunction({
		definition = Definition,
		adapter = CreateSduiAdapterModule(Definition, p1, p2, function()
			-- upvalues: t (copy)
			local Resource = t.resource
			
			return if Resource then Resource.holders.front(false) else nil
		end),
		key = ResolveDataKeyModule(p1, p2, Definition),
		beforePageBuild = BindBeforePageBuildModule(Definition, p1, p2)
	})
	t.resource = Page
	
	return Page
end