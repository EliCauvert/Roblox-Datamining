-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local Components = script.Parent.Parent.Parent.Components
local CellLabelModule = require(Components.CellLabel)
local InfoBannerModule = require(Components.InfoBanner)
local VirtualListModule = require(Components.VirtualList)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSectionModule = require(script.Parent.CollapsibleSection)
local VoiceDebugOperationLabelsModule = require(script.Parent.VoiceDebugOperationLabels)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccessModule = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleDerivedModule = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleLabelsModule = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleLogRowModule = require(script.Parent.VoiceDebugRoleLogRow)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)

local function visibleOperations(Operations, ViewerRole)
	-- upvalues: VoiceDebugRoleAccessModule (copy)
	local List = {}
	
	for _, Operation in Operations do
		if VoiceDebugRoleAccessModule.canSeeOperation(ViewerRole, Operation.operationType) and not VoiceDebugRoleAccessModule.canSeeOperationSummary(ViewerRole, Operation.operationType) then
			List[#List + 1] = Operation
		end
	end
	table.sort(List, function(A, B): boolean
		return B.timestampSeconds < A.timestampSeconds
	end)
	
	return List
end

local function labelRows(List, ViewerRole)
	-- upvalues: VoiceDebugRoleLabelsModule (copy), VoiceDebugViewerRoleModule (copy)
	local LabelForOperationResults = {}
	local v1 = nil
	
	for _, Value in List do
		local LabelForOperationResult = VoiceDebugRoleLabelsModule.labelForOperation(ViewerRole, Value.operationType, Value.name)
		
		if ViewerRole ~= VoiceDebugViewerRoleModule.Player or LabelForOperationResult ~= v1 then
			LabelForOperationResults[#LabelForOperationResults + 1] = LabelForOperationResult
		end
		v1 = LabelForOperationResult
	end
	return LabelForOperationResults
end

local function SummaryRow(p1)
	-- upvalues: VoiceDebugRoleConstantsModule (copy), RoactModule (copy), CellLabelModule (copy), ConstantsModule (copy)
	local NewSummaryValueWidth = VoiceDebugRoleConstantsModule.SUMMARY_VALUE_WIDTH + VoiceDebugRoleConstantsModule.SUMMARY_RATE_WIDTH + VoiceDebugRoleConstantsModule.SUMMARY_COLUMN_GAP
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstantsModule.ROW_HEIGHT),
		LayoutOrder = p1.layoutOrder
	}, {
		Label = RoactModule.createElement(CellLabelModule, {
			text = p1.label,
			size = UDim2.new(1, -NewSummaryValueWidth, 1, 0),
			pos = UDim2.new(0, 0, 0, 0),
			textTruncate = Enum.TextTruncate.AtEnd
		}),
		Count = RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Text = string.format(VoiceDebugRoleConstantsModule.Text.CountFormat, p1.summary.count),
			Size = UDim2.new(0, VoiceDebugRoleConstantsModule.SUMMARY_VALUE_WIDTH, 1, 0),
			Position = UDim2.new(1, -NewSummaryValueWidth, 0, 0),
			Font = ConstantsModule.Font.MainWindowBold,
			TextSize = ConstantsModule.DefaultFontSize.MainWindow,
			TextColor3 = ConstantsModule.Color.Text,
			TextXAlignment = Enum.TextXAlignment.Right
		}),
		Rate = RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Text = string.format(VoiceDebugRoleConstantsModule.Text.RateFormat, p1.summary.perMinute),
			Size = UDim2.new(0, VoiceDebugRoleConstantsModule.SUMMARY_RATE_WIDTH, 1, 0),
			Position = UDim2.new(1, -VoiceDebugRoleConstantsModule.SUMMARY_RATE_WIDTH, 0, 0),
			Font = ConstantsModule.Font.MainWindow,
			TextSize = ConstantsModule.DefaultFontSize.MainWindow,
			TextColor3 = ConstantsModule.Color.BorderGray,
			TextXAlignment = Enum.TextXAlignment.Right
		})
	})
end

return function(p1)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugRoleAccessModule (copy), RoactModule (copy), SummaryRow (copy), VoiceDebugOperationLabelsModule (copy), VoiceDebugRoleDerivedModule (copy), labelRows (copy), visibleOperations (copy), VoiceDebugRoleConstantsModule (copy), CollapsibleSectionModule (copy), InfoBannerModule (copy), VirtualListModule (copy), VoiceDebugRoleLogRowModule (copy)
	if not ShouldShowVoiceDebugRoleViewsModule() then
		return nil
	end
	local RemoteOperations = p1.remoteOperations or {}
	local Operations = RemoteOperations.operations or {}
	local ViewerRole = p1.viewerRole
	local Elements = {}
	
	for LayoutOrder, Value in VoiceDebugRoleAccessModule.getSummarizedOperationOrder() do
		if VoiceDebugRoleAccessModule.canSeeOperationSummary(ViewerRole, Value) then
			Elements[Value] = RoactModule.createElement(SummaryRow, {
				label = VoiceDebugOperationLabelsModule.labelForOperationType(Value),
				summary = VoiceDebugRoleDerivedModule.summarizeOperations(Operations, Value, RemoteOperations.nativeNowSeconds),
				layoutOrder = LayoutOrder
			})
		end
	end
	local IsNotOpQueueCaptureEnabled: boolean = RemoteOperations.operations ~= nil and RemoteOperations.opQueueCaptureEnabled ~= true
	local LabelRowsResult = labelRows(visibleOperations(Operations, ViewerRole), ViewerRole)
	local LogRowHeight = VoiceDebugRoleConstantsModule.LOG_ROW_HEIGHT
	
	return RoactModule.createElement(CollapsibleSectionModule, {
		title = VoiceDebugRoleConstantsModule.Text.ClientActivityTitle,
		layoutOrder = p1.layoutOrder
	}, {
		CaptureNotice = if IsNotOpQueueCaptureEnabled then RoactModule.createElement(InfoBannerModule, {
			layoutOrder = 0,
			text = VoiceDebugRoleConstantsModule.Text.ActivityCaptureOffBanner
		}) else nil,
		Summary = if next(Elements) == nil then nil else RoactModule.createElement("Frame", {
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
			Rows = RoactModule.createFragment(Elements)
		}),
		List = RoactModule.createElement(VirtualListModule, {
			layoutOrder = 2,
			items = LabelRowsResult,
			rowHeight = LogRowHeight,
			renderItem = function(Text, LayoutOrder)
				-- upvalues: RoactModule (upval), VoiceDebugRoleLogRowModule (upval)
				return RoactModule.createElement(VoiceDebugRoleLogRowModule, { text = Text, layoutOrder = LayoutOrder })
			end,
			size = UDim2.new(1, 0, 0, if #LabelRowsResult > 0 then math.min(#LabelRowsResult * LogRowHeight, VoiceDebugRoleConstantsModule.MAX_ACTIVITY_LIST_HEIGHT) else LogRowHeight * VoiceDebugRoleConstantsModule.EMPTY_LIST_ROW_COUNT),
			emptyText = VoiceDebugRoleConstantsModule.Text.NoActivityYet
		})
	})
end