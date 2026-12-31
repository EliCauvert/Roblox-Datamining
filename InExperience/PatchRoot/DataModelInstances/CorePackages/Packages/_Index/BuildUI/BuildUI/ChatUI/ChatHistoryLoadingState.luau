local Parent = script:FindFirstAncestor("BuildUI").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local Radius = FoundationModule.Enums.Radius
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), Skeleton (copy), Radius (copy)
	local UseTokensResult = UseTokensFunction()
	local ChatUIHistoryLoading = if p1 == nil or p1.itemTestIdPrefix == nil then "ChatUI.HistoryLoading" else p1.itemTestIdPrefix
	
	return ReactModule.createElement(View, {
		tag = "col gap-xlarge",
		Size = UDim2.fromScale(1, 1),
		testId = if p1 == nil or p1.testId == nil then "ChatUI.MessageList.HistoryLoading" else p1.testId
	}, {
		UserMessage = ReactModule.createElement(View, { LayoutOrder = 1, tag = "row size-full-0 auto-y" }, {
			Spacer = ReactModule.createElement(View, { LayoutOrder = 1, tag = "fill" }),
			Bubble = ReactModule.createElement(Skeleton, {
				LayoutOrder = 2,
				Size = UDim2.new(0.68, 0, 0, UseTokensResult.Size.Size_1200),
				radius = Radius.Large,
				testId = `{ChatUIHistoryLoading}.UserMessage`
			})
		}),
		AgentResponse = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col gap-small size-full-0 auto-y"
		}, {
			Line1 = ReactModule.createElement(Skeleton, {
				LayoutOrder = 1,
				Size = UDim2.new(0.92, 0, 0, UseTokensResult.Size.Size_300),
				radius = Radius.Small,
				testId = `{ChatUIHistoryLoading}.AgentLine1`
			}),
			Line2 = ReactModule.createElement(Skeleton, {
				LayoutOrder = 2,
				Size = UDim2.new(0.78, 0, 0, UseTokensResult.Size.Size_300),
				radius = Radius.Small,
				testId = `{ChatUIHistoryLoading}.AgentLine2`
			}),
			Line3 = ReactModule.createElement(Skeleton, {
				LayoutOrder = 3,
				Size = UDim2.new(0.54, 0, 0, UseTokensResult.Size.Size_300),
				radius = Radius.Small,
				testId = `{ChatUIHistoryLoading}.AgentLine3`
			})
		}),
		PlaytestCard = ReactModule.createElement(Skeleton, {
			LayoutOrder = 3,
			Size = UDim2.new(1, 0, 0, UseTokensResult.Size.Size_2400 + UseTokensResult.Size.Size_800),
			radius = Radius.Medium,
			testId = `{ChatUIHistoryLoading}.PlaytestCard`
		})
	})
end