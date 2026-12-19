local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiSharedContent.Components.AvatarGroup.View.React.AvatarGroupView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SduiSharedContent.Components.AvatarGroup.View.React.AvatarGroupView)
	
	return {
		max = 3,
		size = "Large",
		type = "Stacked",
		avatars = {
			{ userId = 1, userPresence = "InExperience" },
			{ userId = 2 }
		}
	}
end