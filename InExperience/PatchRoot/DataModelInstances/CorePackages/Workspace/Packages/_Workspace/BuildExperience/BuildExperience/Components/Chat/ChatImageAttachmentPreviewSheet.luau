local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local Image = FoundationModule.Image
local Sheet = FoundationModule.Sheet
local View = FoundationModule.View

local function ChatImageAttachmentPreviewSheet(p1)
	-- upvalues: ReactModule (copy), Sheet (copy), View (copy), Image (copy)
	local TestId = p1.testId or "ChatImageAttachmentPreviewSheet"
	local AspectRatio = p1.aspectRatio or 1
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	
	return ReactModule.createElement(Sheet.Root, {
		onClose = p1.onClose,
		snapPoints = { 1 },
		testId = TestId
	}, {
		Header = ReactModule.createElement(Sheet.Header, { hasCloseAffordance = true }),
		Content = ReactModule.createElement(Sheet.Content, nil, {
			ImageViewport = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y padding-bottom-large",
				onAbsoluteSizeChanged = function(Frame)
					-- upvalues: UseBindingResult2 (copy)
					UseBindingResult2(Frame.AbsoluteSize.X)
				end
			}, {
				Image = ReactModule.createElement(Image, {
					tag = "radius-medium",
					ImageContent = p1.image,
					ScaleType = Enum.ScaleType.Fit,
					Size = UseBindingResult:map(function(p2): UDim2
						-- upvalues: AspectRatio (copy)
						return UDim2.new(1, 0, 0, (math.round(p2 / AspectRatio)))
					end),
					testId = `{TestId}.Image`
				})
			})
		})
	})
end

return if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatUI.ChatImageAttachmentPreviewSheet else ChatImageAttachmentPreviewSheet