-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local NormalizeFontFaceFunction = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local AvatarPartViewportModule = require(script.Parent.AvatarPartViewport)

return function(Frame)
	-- upvalues: UseStyleFunction (copy), ReactModule (copy), AvatarPartViewportModule (copy), NormalizeFontFaceFunction (copy)
	local UseStyleResult = UseStyleFunction()
	local UseStyleResultFont = UseStyleResult.Font
	local Asset = Frame.asset
	local CaptionHeader = UseStyleResultFont.CaptionHeader
	local Color = UseStyleResult.Theme.TextEmphasis.Color
	assert(typeof(Asset) == "table" or (Asset:IsA("MeshPart") or (Asset:IsA("Accessory") or Asset:IsA("Decal"))), "Assert that asset is a table, MeshPart, Accessory, or Decal")
	local BodyName = Frame.bodyName
	local PartName = Frame.partName
	local Text = if BodyName and PartName then BodyName .. "'s " .. PartName elseif PartName then PartName else nil
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		LayoutOrder = Frame.LayoutOrder
	}, {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 5)
		}),
		AvatarPartViewport = ReactModule.createElement(AvatarPartViewportModule, {
			LayoutOrder = 1,
			asset = Asset,
			assetType = Frame.assetType,
			viewportSize = Frame.viewportSize
		}),
		TitleText = Text ~= nil and ReactModule.createElement("TextLabel", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			TextWrapped = true,
			Text = Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			Size = UDim2.new(1, 0, 0, 50),
			TextColor3 = Color,
			FontFace = NormalizeFontFaceFunction(UseStyleResult.Tokens.Typography.CaptionLarge.Font),
			TextSize = CaptionHeader.RelativeSize * UseStyleResultFont.BaseSize,
			TextTruncate = Enum.TextTruncate.AtEnd
		})
	})
end