local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent

return {
	HomeContainer = function()
		-- upvalues: Parent (copy)
		return require(Parent.HomeSubtabs.HomeSubtabsPage).subtabRow
	end
}