-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local UseStyleFunction = require(CorePackages.Packages.UIBlox).Core.Style.useStyle
local Parent = script.Parent.Parent
local FTUXSlideshowModule = require(Parent.Components.FTUXSlideshow)
local FTUXConstantsModule = require(Parent.Resources.FTUXConstants)
local _ = require(Parent.Enums.PlatformEnum)
local FTUXPanelXOffset = game:DefineFastInt("FTUXPanelXOffset", 50)

return function(p1)
	-- upvalues: UseStyleFunction (copy), FTUXConstantsModule (copy), ReactModule (copy), FTUXPanelXOffset (copy), FTUXSlideshowModule (copy)
	local PanelConstants = FTUXConstantsModule[p1.platform].PanelConstants
	local MainScreenSizeWidth = PanelConstants.MAIN_SCREEN_SIZE_WIDTH
	local MainScreenSizeHeight = PanelConstants.MAIN_SCREEN_SIZE_HEIGHT
	local SlideshowFrameWidth = PanelConstants.SLIDESHOW_FRAME_WIDTH
	local SlideshowFrameHeight = PanelConstants.SLIDESHOW_FRAME_HEIGHT
	local SlideshowFrameX = PanelConstants.SLIDESHOW_FRAME_X
	local SlideshowFrameY = PanelConstants.SLIDESHOW_FRAME_Y
	local Color = UseStyleFunction().Theme.BackgroundDefault.Color
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.new(0, FTUXPanelXOffset, 0, 0)
	}, {
		Slideshow = ReactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			BackgroundColor3 = Color,
			Size = UDim2.new(SlideshowFrameWidth / MainScreenSizeWidth, 0, SlideshowFrameHeight / MainScreenSizeHeight, 0),
			Position = UDim2.new(SlideshowFrameX / MainScreenSizeWidth, 0, SlideshowFrameY / MainScreenSizeHeight, 0)
		}, {
			UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.02, 0) }),
			Slideshow = ReactModule.createElement(FTUXSlideshowModule, { platform = p1.platform }, {})
		})
	})
end