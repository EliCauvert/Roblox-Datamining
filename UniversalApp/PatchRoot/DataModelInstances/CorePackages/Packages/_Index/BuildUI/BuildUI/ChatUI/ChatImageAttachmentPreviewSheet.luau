local Parent = script:FindFirstAncestor("BuildUI").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Image = FoundationModule.Image
local Sheet = FoundationModule.Sheet
local View = FoundationModule.View

return function(p1)
	-- upvalues: ReactModule (copy), Sheet (copy), View (copy), Image (copy)
	local TestId = p1.testId or "ChatImageAttachmentPreviewSheet"
	local AspectRatio = p1.aspectRatio or 1
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	
	return ReactModule.createElement(Sheet.Root, {
		isOpen = true,
		preferCenterSheet = true,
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
					Image = if typeof(p1.image) == "string" then p1.image else nil,
					ImageContent = if typeof(p1.image) == "string" then nil else p1.image,
					ScaleType = Enum.ScaleType.Fit,
					Size = UseBindingResult:map(function(p2): UDim2
						-- upvalues: AspectRatio (copy)
						return UDim2.new(1, 0, 0, (math.max(120, (math.round(p2 / AspectRatio)))))
					end),
					testId = `{TestId}.Image`
				})
			})
		})
	})
end