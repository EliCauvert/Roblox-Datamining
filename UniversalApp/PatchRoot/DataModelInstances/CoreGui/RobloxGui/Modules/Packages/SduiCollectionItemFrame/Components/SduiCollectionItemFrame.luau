local Components = script:FindFirstAncestor("Components")
local SduiCollectionItemFrame = Components.SduiCollectionItemFrame

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: SduiCollectionItemFrame (copy)
			return require(SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
		end
	}
})