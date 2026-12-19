local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local Avatars = p1.avatars
	
	return if Avatars then TypedReactModule.createElement(FoundationModule.AvatarGroup, {
		LayoutOrder = p1.layoutOrder,
		avatars = Avatars,
		backplateStyle = p1.backplateStyle,
		max = p1.max,
		size = p1.size,
		type = p1.type
	}) else nil
end