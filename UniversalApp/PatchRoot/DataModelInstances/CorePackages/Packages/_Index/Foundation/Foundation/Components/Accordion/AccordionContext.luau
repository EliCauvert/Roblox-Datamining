-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")

return require(Foundation.Parent.React).createContext({
	onAccordionItemActivated = nil,
	isContained = false,
	testId = "",
	itemSize = require(Foundation.Enums.InputSize).Medium,
	chevronPosition = require(Foundation.Enums.InputPlacement).End
})