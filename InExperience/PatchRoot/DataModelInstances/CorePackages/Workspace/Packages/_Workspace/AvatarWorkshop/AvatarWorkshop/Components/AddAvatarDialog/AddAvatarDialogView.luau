local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseDialogGamepadFocusModule = require(AvatarWorkshop.Hooks.useDialogGamepadFocus)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local FFlagAvatarWorkshopFitAddAvatarPreviewModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopFitAddAvatarPreview)
local AvatarPreviewContainerModule = require(AvatarWorkshop.Components.AvatarPreview.AvatarPreviewContainer)
local _ = require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)
local Dialog = FoundationModule.Dialog
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize
local Orientation = FoundationModule.Enums.Orientation

return function(p1)
	-- upvalues: ReactModule (copy), View (copy), FoundationModule (copy), AvatarPreviewContainerModule (copy), Orientation (copy), ButtonVariant (copy), FFlagAvatarWorkshopFitAddAvatarPreviewModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), UseDialogGamepadFocusModule (copy), Dialog (copy), DialogSize (copy)
	local Element = if p1.previewProps == nil and p1.hasLoadFailed then ReactModule.createElement(View, { tag = "size-full padding-medium" }, {
		ErrorState = ReactModule.createElement(FoundationModule.Empty, {
			testId = "avatar-workshop-add-avatar-dialog-load-failed",
			text = p1.previewFailedText,
			button = { text = p1.tryAgainText, onActivated = p1.onRetryLoad }
		})
	}) elseif p1.previewProps == nil then ReactModule.createElement(View, {
		tag = "row align-x-center align-y-center size-full",
		testId = "avatar-workshop-add-avatar-dialog-preview-loading"
	}, {
		Loading = ReactModule.createElement(FoundationModule.Loading)
	}) elseif p1.hasPreviewFailed then ReactModule.createElement(View, { tag = "size-full padding-medium" }, {
		ErrorState = ReactModule.createElement(FoundationModule.Empty, {
			testId = "avatar-workshop-add-avatar-dialog-preview-failed",
			text = p1.previewFailedText,
			button = { text = p1.tryAgainText, onActivated = p1.onRetryPreview }
		})
	}) else ReactModule.createElement(AvatarPreviewContainerModule, p1.previewProps)
	local config = {
		LayoutOrder = 1,
		orientation = Orientation.Vertical,
		actions = {
			{
				text = p1.addText,
				variant = ButtonVariant.Emphasis,
				onActivated = p1.onConfirm
			},
			{
				text = p1.cancelText,
				variant = ButtonVariant.Standard,
				onActivated = p1.onCancel
			}
		}
	}
	local v1 = nil
	local UseBindingResult2 = nil
	local UseResult = nil
	
	if FFlagAvatarWorkshopFitAddAvatarPreviewModule then
		v1, UseBindingResult2 = ReactModule.useBinding(0)
		UseResult = ReactModule.useCallback(function(Frame)
			-- upvalues: UseBindingResult2 (ref)
			UseBindingResult2(Frame.AbsoluteSize.X)
		end, {})
	end
	local UseDialogGamepadFocusModuleResult = if FFlagAvatarWorkshopGamepadSupportModule then UseDialogGamepadFocusModule(p1.onCancel) else nil
	local Element1 = nil
	
	if FFlagAvatarWorkshopFitAddAvatarPreviewModule then
		local HasLoadFailed = p1.previewProps == nil and p1.hasLoadFailed or p1.previewProps ~= nil and p1.hasPreviewFailed
		Element1 = ReactModule.createElement(View, { tag = "col fill size-full auto-y gap-small" }, {
			DialogText = ReactModule.createElement(Dialog.Text, { LayoutOrder = 1, Text = p1.bodyText }),
			PreviewSlot = ReactModule.createElement(View, {
				tag = "size-full-0",
				LayoutOrder = 2,
				Size = v1:map(function(YOffset): UDim2
					return UDim2.new(1, 0, 0, YOffset)
				end),
				flexItem = { FlexMode = Enum.UIFlexMode.Shrink },
				onAbsoluteSizeChanged = UseResult
			}, {
				ErrorMinHeight = if HasLoadFailed then ReactModule.createElement("UISizeConstraint", { MinSize = Vector2.new(0, 200) }) else nil,
				Preview = ReactModule.createElement(View, {
					tag = "size-full radius-medium clip bg-shift-200",
					testId = "avatar-workshop-add-avatar-dialog-preview",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					aspectRatio = {
						AspectRatio = 1,
						AspectType = Enum.AspectType.FitWithinMaxSize,
						DominantAxis = Enum.DominantAxis.Width
					}
				}, { Preview = Element })
			})
		})
	else
		Element1 = ReactModule.createElement(Dialog.Content, nil, {
			DialogText = ReactModule.createElement(Dialog.Text, { LayoutOrder = 1, Text = p1.bodyText }),
			Preview = ReactModule.createElement(View, {
				tag = "size-full-0 radius-medium clip bg-shift-200",
				LayoutOrder = 2,
				testId = "avatar-workshop-add-avatar-dialog-preview",
				aspectRatio = {
					AspectRatio = 1,
					AspectType = Enum.AspectType.ScaleWithParentSize,
					DominantAxis = Enum.DominantAxis.Width
				}
			}, { Preview = Element })
		})
	end
	return ReactModule.createElement(Dialog.Root, {
		disablePortal = false,
		hasBackdrop = true,
		testId = "avatar-workshop-add-avatar-dialog",
		ref = UseDialogGamepadFocusModuleResult,
		size = DialogSize.Small,
		onClose = p1.onCancel
	}, {
		DialogTitle = ReactModule.createElement(Dialog.Title, { text = p1.titleText }),
		DialogContent = Element1,
		DialogActions = ReactModule.createElement(Dialog.Actions, config)
	})
end