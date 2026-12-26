-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.FillBehavior)

return ReactModule.createContext({
	value = nil,
	Selectable = true,
	testId = "",
	fillBehavior = nil,
	onValueChanged = function(_)
		warn("No OptionSelectorGroupProvider found for OptionSelectorGroup")
	end,
	orientation = require(Foundation.Enums.Orientation).Vertical,
	size = require(Foundation.Enums.OptionSelectorGroupSize).Medium
})