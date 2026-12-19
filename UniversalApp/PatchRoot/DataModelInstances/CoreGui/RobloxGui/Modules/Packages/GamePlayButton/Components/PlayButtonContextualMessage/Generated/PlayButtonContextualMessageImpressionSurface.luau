local Components = script:FindFirstAncestor("Components")
local _ = Components.Parent.Parent
local _ = Components.PlayButtonContextualMessage

return table.freeze({
	debugName = "GamePlayButton.PlayButtonContextualMessage",
	dataVersion = "static"
})