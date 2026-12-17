local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatComposerImagesFirstModule = require(BuildExperience.Flags.FFlagBuildChatComposerImagesFirst)
local FFlagBuildChatPreviewImagesModule = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildExperienceUseFoundationComposerModule = require(BuildExperience.Flags.FFlagBuildExperienceUseFoundationComposer)
local CaptureTileModule = require(script.Parent.ChatAttachmentTile.CaptureTile)
local UseAttachmentPreviewModule = require(script.Parent.useAttachmentPreview)
local ScrollView = FoundationModule.ScrollView
local View = FoundationModule.View
local Visibility = FoundationModule.Enums.Visibility

return function(p1)
	-- upvalues: FFlagBuildChatPreviewImagesModule (copy), UseAttachmentPreviewModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), ReactModule (copy), CaptureTileModule (copy), ScrollView (copy), Visibility (copy), View (copy), FFlagBuildExperienceUseFoundationComposerModule (copy), FFlagBuildChatComposerImagesFirstModule (copy)
	local TestId = p1.testId or "ChatComposerAttachmentRow"
	local OnRetryImageFunction = p1.onRetryImage
	local UseAttachmentPreviewModuleResult = if FFlagBuildChatPreviewImagesModule then UseAttachmentPreviewModule(TestId, if FFlagBuildChatAttachmentTelemetryModule then "Composer" else nil) else nil
	local Elements = {}
	
	for LayoutOrder, image in p1.images do
		Elements[`Image-{LayoutOrder}`] = ReactModule.createElement(CaptureTileModule, {
			LayoutOrder = LayoutOrder,
			image = image,
			onActivated = if FFlagBuildChatPreviewImagesModule then UseAttachmentPreviewModuleResult.getOpenImagePreview(image) else nil,
			onRetry = if OnRetryImageFunction == nil then nil else function()
				-- upvalues: OnRetryImageFunction (copy), LayoutOrder (copy)
				OnRetryImageFunction(LayoutOrder)
			end,
			onRemove = function()
				-- upvalues: p1 (copy), LayoutOrder (copy)
				p1.onRemoveImage(LayoutOrder)
			end,
			testId = `{TestId}.Image.{LayoutOrder}`
		})
	end
	return ReactModule.createElement(ScrollView, {
		tag = "size-full-0 auto-y",
		scroll = {
			AutomaticSize = Enum.AutomaticSize.Y,
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			CanvasSize = UDim2.fromScale(0, 1),
			ScrollingDirection = Enum.ScrollingDirection.X,
			scrollBarVisibility = Visibility.None
		},
		selection = { Selectable = false },
		testId = TestId
	}, {
		Content = ReactModule.createElement(View, {
			tag = {
				["row align-y-center gap-small auto-xy"] = true,
				["padding-x-large padding-top-large"] = FFlagBuildExperienceUseFoundationComposerModule,
				["padding-large"] = not FFlagBuildExperienceUseFoundationComposerModule
			}
		}, {
			ResourceList = if p1.resourceList == nil then nil else ReactModule.createElement(View, {
				tag = "auto-xy",
				LayoutOrder = if FFlagBuildChatComposerImagesFirstModule then 2 else 1
			}, p1.resourceList),
			Images = if #p1.images > 0 then ReactModule.createElement(View, {
				tag = "row gap-small auto-xy",
				LayoutOrder = if FFlagBuildChatComposerImagesFirstModule then 1 else 2
			}, Elements) else nil
		}),
		ImagePreview = if FFlagBuildChatPreviewImagesModule then UseAttachmentPreviewModuleResult.sheet else nil
	})
end