local Parent = script:FindFirstAncestor("SocialBlockingModal").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local Sheet = FoundationModule.Sheet
local Button = FoundationModule.Button
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize

return function(p1)
	-- upvalues: UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), ReactModule (copy), Sheet (copy), DialogSize (copy), Text (copy), View (copy), Button (copy), ButtonVariant (copy)
	return ReactModule.createElement(Sheet.Root, {
		preferCenterSheet = true,
		testId = "--blocking-sheet",
		ref = UseFocusRootFunction({
			isAutoFocusRoot = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay
		}),
		size = DialogSize.Small,
		onClose = p1.onClose
	}, {
		Header = ReactModule.createElement(Sheet.Header, nil, {
			Title = ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
				testId = "--blocking-sheet--title",
				Text = p1.title
			})
		}),
		Content = ReactModule.createElement(Sheet.Content, nil, {
			Body = ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
				RichText = true,
				testId = "--blocking-sheet--body",
				Text = p1.bodyText
			})
		}),
		Actions = ReactModule.createElement(Sheet.Actions, nil, {
			Buttons = ReactModule.createElement(View, { tag = "col gap-small size-full-0 auto-y" }, {
				Block = ReactModule.createElement(Button, {
					LayoutOrder = 1,
					testId = "--blocking-sheet--block",
					text = p1.blockText,
					variant = ButtonVariant.Alert,
					width = UDim.new(1, 0),
					onActivated = p1.onBlock
				}),
				BlockAndReport = if p1.blockAndReportText then ReactModule.createElement(Button, {
					LayoutOrder = 2,
					testId = "--blocking-sheet--block-and-report",
					text = p1.blockAndReportText,
					variant = ButtonVariant.Alert,
					width = UDim.new(1, 0),
					onActivated = p1.onBlockAndReport
				}) else nil,
				Cancel = ReactModule.createElement(Button, {
					LayoutOrder = 3,
					testId = "--blocking-sheet--cancel",
					text = p1.cancelText,
					variant = ButtonVariant.Standard,
					width = UDim.new(1, 0),
					onActivated = p1.onCancel
				})
			})
		})
	})
end