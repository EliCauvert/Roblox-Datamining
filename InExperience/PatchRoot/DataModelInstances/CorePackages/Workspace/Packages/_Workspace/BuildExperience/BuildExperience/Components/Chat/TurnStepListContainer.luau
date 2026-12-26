-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local TurnStepListModule = require(script.Parent.TurnStepList)
local UseTurnStepListViewModelModule = require(script.Parent.useTurnStepListViewModel)

return function(Frame)
	-- upvalues: UseTurnStepListViewModelModule (copy), ReactModule (copy), TurnStepListModule (copy)
	return ReactModule.createElement(TurnStepListModule, {
		LayoutOrder = Frame.LayoutOrder,
		rows = UseTurnStepListViewModelModule(Frame).rows
	})
end