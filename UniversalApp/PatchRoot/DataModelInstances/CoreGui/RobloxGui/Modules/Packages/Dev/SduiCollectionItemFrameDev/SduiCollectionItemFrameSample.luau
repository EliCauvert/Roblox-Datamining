local Parent = script:FindFirstAncestor("SduiCollectionItemFrameDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
	
	return {
		record = { index = 1, ref = function(_) end }
	}
end