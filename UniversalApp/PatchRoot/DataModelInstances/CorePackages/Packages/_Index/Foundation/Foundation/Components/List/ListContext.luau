-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")

return require(Foundation.Parent.React).createContext({
	hasDivider = false,
	isContained = false,
	isInset = false,
	hasMargin = false,
	lastLayoutOrder = 0,
	testId = "",
	size = require(Foundation.Enums.InputSize).Medium
})