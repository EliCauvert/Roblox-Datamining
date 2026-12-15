local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Loading = FoundationModule.Loading
local View = FoundationModule.View
local CompatibilityHelperTextContainerModule = require(AvatarWorkshop.Components.AvatarCompatibility.CompatibilityHelperText.CompatibilityHelperTextContainer)
local AvatarPreviewContainerModule = require(AvatarWorkshop.Components.AvatarPreview.AvatarPreviewContainer)
local _ = require(script.Parent.useInGameAvatarPreviewViewModel)

return function(Frame: Frame)
	-- upvalues: ReactModule (copy), View (copy), AvatarPreviewContainerModule (copy), CompatibilityHelperTextContainerModule (copy), Loading (copy)
	return if Frame.previewProps then ReactModule.createElement(View, { tag = "col size-full", LayoutOrder = Frame.LayoutOrder }, {
		Preview = ReactModule.createElement(View, { tag = "fill size-full-0", LayoutOrder = 1 }, {
			AvatarPreview = ReactModule.createElement(AvatarPreviewContainerModule, Frame.previewProps)
		}),
		CompatibilityHelperText = ReactModule.createElement(CompatibilityHelperTextContainerModule, { LayoutOrder = 2, currentRigType = Frame.currentRigType })
	}) else ReactModule.createElement(View, {
		tag = "row align-x-center align-y-center size-full",
		LayoutOrder = Frame.LayoutOrder
	}, { Loading = ReactModule.createElement(Loading) })
end