local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Loading = FoundationModule.Loading
local View = FoundationModule.View
local AvatarPreviewContainerModule = require(AvatarWorkshop.Components.AvatarPreview.AvatarPreviewContainer)
local _ = require(script.Parent.useInGameAvatarPreviewViewModel)

return function(Frame)
	-- upvalues: ReactModule (copy), AvatarPreviewContainerModule (copy), View (copy), Loading (copy)
	return if Frame.previewProps then ReactModule.createElement(AvatarPreviewContainerModule, Frame.previewProps) else ReactModule.createElement(View, {
		tag = "row align-x-center align-y-center size-full",
		LayoutOrder = Frame.LayoutOrder
	}, { Loading = ReactModule.createElement(Loading) })
end