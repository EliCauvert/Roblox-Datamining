-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local WithLocalizationFunction = require(CorePackages.Workspace.Packages.Localization).withLocalization
local Parent = script.Parent.Parent.Parent
local FTUXConstantsModule = require(Parent.Resources.FTUXConstants)
local _ = require(Parent.Enums.PlatformEnum)

return function(p1)
	-- upvalues: UseStyleFunction (copy), FTUXConstantsModule (copy), WithLocalizationFunction (copy), ReactModule (copy), UIBloxModule (copy)
	local UseStyleResult = UseStyleFunction()
	local Theme = UseStyleResult.Theme
	local UseStyleResultFont = UseStyleResult.Font
	local PanelConstants = FTUXConstantsModule[p1.platform].PanelConstants
	local Color = Theme.BackgroundContrast.Color
	local HeaderHeightRatio = PanelConstants.HEADER_HEIGHT_RATIO
	local ContentPaddingRatio = PanelConstants.CONTENT_PADDING / PanelConstants.SLIDESHOW_FRAME_WIDTH
	local XScale = 1 - 2 * ContentPaddingRatio
	
	return WithLocalizationFunction({ headerText = "CoreScripts.VRFTUX.Heading.Header" })(function(p2)
		-- upvalues: ReactModule (upval), Color (copy), HeaderHeightRatio (copy), XScale (copy), ContentPaddingRatio (copy), UIBloxModule (upval), UseStyleResultFont (copy), Theme (copy)
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			LayoutOrder = 1,
			BackgroundColor3 = Color,
			Size = UDim2.new(1, 0, HeaderHeightRatio, 0)
		}, {
			UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.26, 0) }),
			HeaderFrame = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				Position = UDim2.new(0, 0, 0, 0)
			}, {
				Box = ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(XScale, 0, 1, 0),
					Position = UDim2.new(ContentPaddingRatio, 0, 0, 0)
				}, {
					HeaderText = ReactModule.createElement(UIBloxModule.App.Text.StyledTextLabel, {
						fluidSizing = true,
						text = p2.headerText,
						fontStyle = UseStyleResultFont.Header1,
						colorStyle = Theme.TextEmphasis,
						textXAlignment = Enum.TextXAlignment.Left,
						size = UDim2.new(1, 0, 1, 0),
						automaticSize = Enum.AutomaticSize.XY
					})
				})
			})
		})
	end)
end