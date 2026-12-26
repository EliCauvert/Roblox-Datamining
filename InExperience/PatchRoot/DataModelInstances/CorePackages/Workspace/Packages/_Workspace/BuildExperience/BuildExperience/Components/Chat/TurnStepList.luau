-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local StepActivityRowModule = require(script.Parent.StepActivityRow)
local _ = require(script.Parent.useTurnStepListViewModel)
local View = FoundationModule.View

return function(Frame)
	-- upvalues: ReactModule (copy), StepActivityRowModule (copy), View (copy)
	if #Frame.rows == 0 then
		return nil
	end
	local Elements = {}
	
	for LayoutOrder, Row in Frame.rows do
		Elements[Row.key] = ReactModule.createElement(StepActivityRowModule, {
			LayoutOrder = LayoutOrder,
			index = Row.index,
			title = Row.title,
			body = Row.body,
			markdown = Row.markdown,
			answers = Row.answers,
			isRunning = Row.isRunning,
			isFailed = Row.isFailed,
			isLast = Row.isLast,
			isExpanded = Row.isExpanded,
			onToggle = Row.onToggle
		})
	end
	return ReactModule.createElement(View, {
		tag = "col gap-xsmall size-full-0 auto-y padding-left-large",
		testId = "TurnStepList",
		LayoutOrder = Frame.LayoutOrder
	}, Elements)
end