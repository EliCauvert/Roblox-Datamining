local Components = script:FindFirstAncestor("Components")
local AvatarGroup = Components.AvatarGroup

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: AvatarGroup (copy)
			return require(AvatarGroup.View.React.AvatarGroupView)
		end
	}
})