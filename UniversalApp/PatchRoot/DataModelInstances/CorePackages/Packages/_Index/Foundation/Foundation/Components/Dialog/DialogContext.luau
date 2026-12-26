-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DialogSizeModule = require(Foundation.Enums.DialogSize)

return require(Parent.React).createContext({
	hasHeroMedia = false,
	testId = "",
	closeAffordanceRef = nil,
	contentStartRef = nil,
	size = DialogSizeModule.Small,
	responsiveSize = DialogSizeModule.Small,
	setResponsiveSize = function(_) end,
	setHasHeroMedia = function(_) end,
	setContentStartRef = function(_) end
})