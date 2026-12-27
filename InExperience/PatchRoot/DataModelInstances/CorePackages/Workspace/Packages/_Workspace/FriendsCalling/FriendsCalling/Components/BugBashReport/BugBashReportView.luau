local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local GuiService = game:GetService("GuiService")
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FFlagFriendsCallingBugBashReportInChatModule = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReportInChat)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local ReactModule = require(Parent.React)
local _ = require(Parent.ReactFocusNavigation)
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Checkbox = FoundationModule.Checkbox
local InputSize = FoundationModule.Enums.InputSize
local ScrollView = FoundationModule.ScrollView
local Text = FoundationModule.Text
local TextArea = FoundationModule.TextArea
local View = FoundationModule.View
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local _Vector2 = Vector2.new(420, 560)
local EventMap = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function renderParticipants(p1)
	-- upvalues: ReactModule (copy), Text (copy), Checkbox (copy), InputSize (copy), View (copy)
	if #p1.participants == 0 then
		return ReactModule.createElement(Text, {
			tag = "auto-xy text-body-medium content-muted",
			LayoutOrder = 2,
			Text = if p1.recentCallCount == 0 then "No recent calls" else "No one listed in the recent calls"
		})
	end
	local Elements = {}
	
	for LayoutOrder, participant in p1.participants do
		Elements[`Participant{participant.userId}`] = ReactModule.createElement(Checkbox, {
			label = participant.label,
			hint = participant.hint,
			isChecked = participant.isChecked,
			onActivated = participant.onToggled,
			size = InputSize.Small,
			testId = `friends-calling-bug-bash-participant-{participant.userId}`,
			LayoutOrder = LayoutOrder
		})
	end
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = 2
	}, Elements)
end

local function renderForm(p2)
	-- upvalues: ReactModule (copy), Text (copy), TextArea (copy), View (copy), renderParticipants (copy), Button (copy), ButtonVariant (copy), FoundationModule (copy)
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Summary = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
			LayoutOrder = 2,
			Text = `Sends your last {p2.recentCallCount} calls and your last 2 client logs to Backtrace.`
		}),
		Description = ReactModule.createElement(TextArea, {
			label = "What went wrong?",
			placeholder = "What you did, what you expected, and what happened",
			numLines = 4,
			testId = "friends-calling-bug-bash-description",
			LayoutOrder = 3,
			text = p2.description,
			onChanged = p2.onDescriptionChanged,
			width = UDim.new(1, 0)
		}),
		Participants = ReactModule.createElement(View, {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = 4
		}, {
			Heading = ReactModule.createElement(Text, {
				tag = "auto-xy text-title-small content-emphasis",
				Text = "Who had trouble?",
				LayoutOrder = 1
			}),
			List = renderParticipants(p2)
		}),
		Error = if p2.errorText then ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-system-alert",
			LayoutOrder = 5,
			Text = p2.errorText
		}) else nil,
		Actions = ReactModule.createElement(View, {
			tag = "row gap-medium size-full-0 auto-y",
			LayoutOrder = 6
		}, {
			Cancel = ReactModule.createElement(Button, {
				text = "Cancel",
				testId = "friends-calling-bug-bash-cancel",
				LayoutOrder = 1,
				variant = ButtonVariant.Standard,
				onActivated = p2.onClose,
				fillBehavior = FoundationModule.Enums.FillBehavior.Fill
			}),
			Submit = ReactModule.createElement(Button, {
				text = "Submit",
				testId = "friends-calling-bug-bash-submit",
				LayoutOrder = 2,
				variant = ButtonVariant.Emphasis,
				onActivated = p2.onSubmit,
				fillBehavior = FoundationModule.Enums.FillBehavior.Fill
			})
		})
	})
end

local function renderSubmitted(p2, SubmittedReportId)
	-- upvalues: ReactModule (copy), Text (copy), View (copy), Button (copy), ButtonVariant (copy), FoundationModule (copy)
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Sent = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
			testId = "friends-calling-bug-bash-sent",
			LayoutOrder = 2,
			Text = `Sent! Report ID: {SubmittedReportId}`
		}),
		Actions = ReactModule.createElement(View, { tag = "row size-full-0 auto-y", LayoutOrder = 3 }, {
			Done = ReactModule.createElement(Button, {
				text = "Done",
				testId = "friends-calling-bug-bash-done",
				variant = ButtonVariant.Emphasis,
				onActivated = p2.onClose,
				fillBehavior = FoundationModule.Enums.FillBehavior.Fill
			})
		})
	})
end

local function getIsSelectionEmpty(): boolean
	-- upvalues: GuiService (copy)
	local SelectedCoreObject = GuiService.SelectedCoreObject
	
	return SelectedCoreObject == nil or not SelectedCoreObject:IsDescendantOf(game)
end

local function BugBashReportPanel(p2)
	-- upvalues: ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), getIsSelectionEmpty (copy), GuiService (copy), FocusNavigationUtilsModule (copy), FocusNavigableSurfaceIdentifierEnum (copy), EventMap (copy), View (copy), ScrollView (copy), _Vector2 (copy), Text (copy), renderSubmitted (copy), renderForm (copy)
	local OnCloseFunction = p2.onClose
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), OnCloseFunction (copy)
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p3)
					-- upvalues: OnCloseFunction (upval)
					OnCloseFunction()
					p3:cancel()
				end)
			}
		}
	end, { OnCloseFunction })
	local UseStateResult, UseStateResult2 = ReactModule.useState(getIsSelectionEmpty)
	ReactModule.useEffect(function()
		-- upvalues: GuiService (upval), UseStateResult2 (copy)
		local AncestryChangedConnection = nil
		
		local function update()
			-- upvalues: AncestryChangedConnection (ref), GuiService (upval), update (copy), UseStateResult2 (upval)
			if AncestryChangedConnection then
				AncestryChangedConnection:Disconnect()
				AncestryChangedConnection = nil
			end
			local SelectedCoreObject = GuiService.SelectedCoreObject
			
			if SelectedCoreObject then
				AncestryChangedConnection = SelectedCoreObject.AncestryChanged:Connect(update)
			end
			local SelectedCoreObject1 = GuiService.SelectedCoreObject
			UseStateResult2(SelectedCoreObject1 == nil or not SelectedCoreObject1:IsDescendantOf(game))
		end
		
		if AncestryChangedConnection then
			AncestryChangedConnection:Disconnect()
			AncestryChangedConnection = nil
		end
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if SelectedCoreObject then
			AncestryChangedConnection = SelectedCoreObject.AncestryChanged:Connect(update)
		end
		local SelectedCoreObject1 = GuiService.SelectedCoreObject
		UseStateResult2(SelectedCoreObject1 == nil or not SelectedCoreObject1:IsDescendantOf(game))
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(update)
		
		return function()
			-- upvalues: Connection (copy), AncestryChangedConnection (ref)
			Connection:Disconnect()
			
			if AncestryChangedConnection then
				AncestryChangedConnection:Disconnect()
			end
		end
	end, {})
	
	return ReactModule.createElement(View, {
		tag = "size-full",
		testId = "friends-calling-bug-bash-focus-root",
		ref = FocusNavigationUtilsModule.useFocusRoot({
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
			isAutoFocusRoot = p2.isAutoFocusRoot and UseStateResult,
			eventMap = EventMap,
			eventHandlers = UseMemoResult
		}),
		selectionGroup = {
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		}
	}, {
		Backdrop = ReactModule.createElement(View, {
			tag = "size-full bg-over-media-300",
			testId = "friends-calling-bug-bash-backdrop",
			selection = { Selectable = false },
			onActivated = OnCloseFunction
		}),
		Panel = ReactModule.createElement(ScrollView, {
			ZIndex = 2,
			tag = "position-center-center anchor-center-center padding-large radius-large bg-surface-100",
			testId = "friends-calling-bug-bash-panel",
			Size = UDim2.fromScale(0.9, 0.8),
			sizeConstraint = { MinSize = nil, MaxSize = _Vector2 },
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(),
				ScrollingDirection = Enum.ScrollingDirection.Y
			},
			layout = {
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, 12),
				SortOrder = Enum.SortOrder.LayoutOrder
			}
		}, {
			Title = ReactModule.createElement(Text, {
				tag = "auto-xy text-title-large content-emphasis",
				Text = "Report a calling bug",
				LayoutOrder = 1
			}),
			Body = if p2.submittedReportId then renderSubmitted(p2, p2.submittedReportId) else renderForm(p2)
		})
	})
end

return function(p2)
	-- upvalues: ReactModule (copy), FFlagFriendsCallingBugBashReportInChatModule (copy), Button (copy), ButtonVariant (copy), InputSize (copy), BugBashReportPanel (copy)
	return ReactModule.createElement("ScreenGui", {
		DisplayOrder = p2.displayOrder,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		[ReactModule.Tag] = "data-testid=friends-calling-bug-bash-screen"
	}, {
		OpenButton = if p2.isOpen or FFlagFriendsCallingBugBashReportInChatModule then nil else ReactModule.createElement(Button, {
			text = "Report bug",
			icon = "bug",
			testId = "friends-calling-bug-bash-open",
			variant = ButtonVariant.Utility,
			size = InputSize.Small,
			onActivated = p2.onOpen,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 8, 0.5, 0)
		}),
		Panel = if p2.isOpen then ReactModule.createElement(BugBashReportPanel, p2) else nil
	})
end