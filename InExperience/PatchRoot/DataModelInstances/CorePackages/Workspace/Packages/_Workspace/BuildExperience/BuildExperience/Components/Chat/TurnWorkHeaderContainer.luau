-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local TurnWorkHeaderModule = require(script.Parent.TurnWorkHeader)
local UseTurnWorkHeaderViewModelModule = require(script.Parent.useTurnWorkHeaderViewModel)

return function(Frame)
	-- upvalues: UseTurnWorkHeaderViewModelModule (copy), ReactModule (copy), TurnWorkHeaderModule (copy)
	return ReactModule.createElement(TurnWorkHeaderModule, {
		LayoutOrder = Frame.LayoutOrder,
		text = UseTurnWorkHeaderViewModelModule(Frame).text,
		isExpanded = Frame.isExpanded,
		onActivated = Frame.onActivated,
		summaryRef = Frame.summaryRef
	})
end