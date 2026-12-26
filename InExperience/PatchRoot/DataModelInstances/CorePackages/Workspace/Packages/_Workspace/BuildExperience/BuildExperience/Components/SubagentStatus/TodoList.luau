-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local LoadingIndicatorModule = require(script.Parent.LoadingIndicator)
local List = FoundationModule.List
local View = FoundationModule.View
local InputSize = FoundationModule.Enums.InputSize
local SubagentTaskStatus = CreatorAgentChatModule.SubagentTaskStatus

local function createTrailingIndicator(p1, TestId)
	-- upvalues: SubagentTaskStatus (copy), ReactModule (copy), View (copy), LoadingIndicatorModule (copy)
	if p1.status == nil or p1.status == SubagentTaskStatus.Pending then
		return nil
	else
		return ReactModule.createElement(View, { tag = "auto-xy" }, {
			Indicator = ReactModule.createElement(LoadingIndicatorModule, {
				status = p1.status,
				testId = `{TestId}-loading-indicator`
			})
		})
	end
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), List (copy), createTrailingIndicator (copy), InputSize (copy)
	local TestId = p1.testId or "subagent-status-list"
	local Elements = {}
	
	for LayoutOrder, Item in p1.items do
		local TestId1 = Item.testId or `{TestId}-item-{LayoutOrder}`
		Elements[`Item{LayoutOrder}`] = ReactModule.createElement(List.Item, {
			LayoutOrder = LayoutOrder,
			description = Item.description,
			testId = TestId1,
			title = Item.title,
			trailing = createTrailingIndicator(Item, TestId1)
		})
	end
	return ReactModule.createElement(List.Root, {
		hasDivider = false,
		LayoutOrder = p1.layoutOrder,
		isContained = { isContained = false, hasMargin = false },
		size = InputSize.Medium,
		testId = TestId
	}, Elements)
end)