local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local _ = require(Parent.AppCommonLib)

return require(Parent.React).createContext({
	scrollViewPositionChangedSignal = nil,
	verticalScrollingFrameRef = nil,
	impressionsParentScrollingFrameRef = nil
})