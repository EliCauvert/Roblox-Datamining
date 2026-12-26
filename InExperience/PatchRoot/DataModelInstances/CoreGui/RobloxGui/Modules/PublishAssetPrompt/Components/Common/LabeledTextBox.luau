-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local NormalizeFontFaceFunction = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local CryoModule = require(CorePackages.Packages.Cryo)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local NameTextBoxModule = require(script.Parent.NameTextBox)
local Config = { textBoxHeight = 30, topPadding = 0 }

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), UseStyleFunction (copy), ReactModule (copy), NormalizeFontFaceFunction (copy), NameTextBoxModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	local UseStyleResult = UseStyleFunction()
	local UseStyleResultFont = UseStyleResult.Font
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 19 + JoinResult.textBoxHeight + JoinResult.topPadding),
		LayoutOrder = JoinResult.LayoutOrder
	}, {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 4)
		}),
		UIPadding = ReactModule.createElement("UIPadding", { PaddingTop = UDim.new(0, JoinResult.topPadding) }),
		TextboxLabel = ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 15),
			FontFace = NormalizeFontFaceFunction(UseStyleResult.Tokens.Typography.CaptionLarge.Font),
			Text = JoinResult.labelText,
			TextSize = UseStyleResultFont.BaseSize * UseStyleResultFont.CaptionHeader.RelativeSize,
			TextColor3 = UseStyleResult.Theme.TextDefault.Color,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Textbox = ReactModule.createElement(NameTextBoxModule, {
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, JoinResult.textBoxHeight),
			maxLength = JoinResult.maxLength,
			onNameUpdated = JoinResult.onTextUpdated,
			defaultName = JoinResult.defaultText,
			centerText = JoinResult.centerText,
			nameTextBoxRef = JoinResult.textBoxRef,
			invalidInputText = JoinResult.invalidInputText
		})
	})
end