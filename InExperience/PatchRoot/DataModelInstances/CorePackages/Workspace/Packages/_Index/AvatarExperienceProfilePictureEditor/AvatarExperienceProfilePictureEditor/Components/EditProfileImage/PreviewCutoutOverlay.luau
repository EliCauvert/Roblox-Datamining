-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ConstantsModule = require(AvatarExperienceProfilePictureEditor.Constants)
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function createCompositionGridLine(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Active = false,
		Size = p1.size,
		Position = p1.position,
		AnchorPoint = p1.anchorPoint,
		BackgroundColor3 = p1.color,
		BackgroundTransparency = p1.transparency
	})
end

local function buildCompositionGridChildren(XOffset, Color, Transparency)
	-- upvalues: ReactModule (copy)
	local _Vector2 = Vector2.new(0.5, 0)
	local _Vector2_1 = Vector2.new(0, 0.5)
	local _UDim2 = UDim2.new(0, XOffset, 1, 0)
	local _UDim2_1 = UDim2.new(1, 0, 0, XOffset)
	local Data = {
		size = _UDim2,
		position = UDim2.fromScale(1 / 3, 0),
		anchorPoint = _Vector2,
		color = Color,
		transparency = Transparency
	}
	local Frame = ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Active = false,
		Size = Data.size,
		Position = Data.position,
		AnchorPoint = Data.anchorPoint,
		BackgroundColor3 = Data.color,
		BackgroundTransparency = Data.transparency
	})
	local Data1 = {
		size = _UDim2,
		position = UDim2.fromScale(2 / 3, 0),
		anchorPoint = _Vector2,
		color = Color,
		transparency = Transparency
	}
	local Frame1 = ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Active = false,
		Size = Data1.size,
		Position = Data1.position,
		AnchorPoint = Data1.anchorPoint,
		BackgroundColor3 = Data1.color,
		BackgroundTransparency = Data1.transparency
	})
	local Data2 = {
		size = _UDim2_1,
		position = UDim2.fromScale(0, 1 / 3),
		anchorPoint = _Vector2_1,
		color = Color,
		transparency = Transparency
	}
	local Frame2 = ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Active = false,
		Size = Data2.size,
		Position = Data2.position,
		AnchorPoint = Data2.anchorPoint,
		BackgroundColor3 = Data2.color,
		BackgroundTransparency = Data2.transparency
	})
	local Data3 = {
		size = _UDim2_1,
		position = UDim2.fromScale(0, 2 / 3),
		anchorPoint = _Vector2_1,
		color = Color,
		transparency = Transparency
	}
	
	return {
		VerticalLine1 = Frame,
		VerticalLine2 = Frame1,
		HorizontalLine1 = Frame2,
		HorizontalLine2 = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Active = false,
			Size = Data3.size,
			Position = Data3.position,
			AnchorPoint = Data3.anchorPoint,
			BackgroundColor3 = Data3.color,
			BackgroundTransparency = Data3.transparency
		})
	}
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), ConstantsModule (copy), ReactModule (copy), buildCompositionGridChildren (copy)
	local UseTokensResult = UseTokensFunction()
	local Largest = math.max(0, (math.floor((p1.width - p1.cutoutSize) / 2 + 0.5)))
	local Largest1 = math.max(0, p1.height - p1.cutoutTopOffset - p1.cutoutSize)
	local OverMedia100 = UseTokensResult.Color.OverMedia.OverMedia_100
	local OverMediaColor3 = OverMedia100.Color3
	local Transparency = OverMedia100.Transparency or 0.35
	local Emphasis = UseTokensResult.Color.Stroke.Emphasis
	local EmphasisColor3 = Emphasis.Color3
	local Transparency1 = Emphasis.Transparency or 0.84
	local Largest2 = math.max(1, (math.floor(UseTokensResult.Stroke.Standard + 0.5)))
	local FlooredCutoutSize = math.floor(p1.cutoutSize * ConstantsModule.CircleCutoutHoleDiameterFraction + 0.5)
	local Largest3 = math.max(0, (math.floor((p1.cutoutSize - FlooredCutoutSize) / 2 + 0.5)))
	local XOffset = Largest + Largest3
	local NewCutoutTopOffset = p1.cutoutTopOffset + Largest3
	local NewLargest = Largest + p1.cutoutSize * 0.5
	local NewCutoutTopOffset1 = p1.cutoutTopOffset + p1.cutoutSize * 0.5
	local Largest4 = math.max(1, FlooredCutoutSize - Largest2)
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		DimTop = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 2,
			Size = UDim2.new(1, 0, 0, p1.cutoutTopOffset),
			BackgroundColor3 = OverMediaColor3,
			BackgroundTransparency = Transparency
		}),
		DimLeft = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 2,
			Size = UDim2.fromOffset(Largest, p1.cutoutSize),
			Position = UDim2.fromOffset(0, p1.cutoutTopOffset),
			BackgroundColor3 = OverMediaColor3,
			BackgroundTransparency = Transparency
		}),
		DimRight = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 2,
			Size = UDim2.fromOffset(Largest, p1.cutoutSize),
			Position = UDim2.fromOffset(Largest + p1.cutoutSize, p1.cutoutTopOffset),
			BackgroundColor3 = OverMediaColor3,
			BackgroundTransparency = Transparency
		}),
		DimBottom = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 2,
			Size = UDim2.new(1, 0, 0, Largest1),
			Position = UDim2.fromOffset(0, p1.cutoutTopOffset + p1.cutoutSize),
			BackgroundColor3 = OverMediaColor3,
			BackgroundTransparency = Transparency
		}),
		CompositionGrid = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Active = false,
			ZIndex = 2,
			Size = UDim2.fromOffset(FlooredCutoutSize, FlooredCutoutSize),
			Position = UDim2.fromOffset(XOffset, NewCutoutTopOffset)
		}, (buildCompositionGridChildren(Largest2, EmphasisColor3, Transparency1))),
		Cutout = ReactModule.createElement("ImageLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 3,
			Image = ConstantsModule.CircleCutoutAsset,
			ImageColor3 = OverMediaColor3,
			ImageTransparency = Transparency,
			Size = UDim2.fromOffset(p1.cutoutSize, p1.cutoutSize),
			Position = UDim2.fromOffset(Largest, p1.cutoutTopOffset)
		}),
		CutoutBorder = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 4,
			Size = UDim2.fromOffset(Largest4, Largest4),
			Position = UDim2.fromOffset(NewLargest, NewCutoutTopOffset1),
			AnchorPoint = Vector2.new(0.5, 0.5)
		}, {
			UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
			UIStroke = ReactModule.createElement("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = EmphasisColor3,
				Transparency = Transparency1,
				Thickness = Largest2
			})
		}),
		ProfileFrame = if p1.frameImage then ReactModule.createElement("ImageLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 5,
			Image = p1.frameImage,
			Size = UDim2.fromOffset(FlooredCutoutSize, FlooredCutoutSize),
			Position = UDim2.fromOffset(NewLargest, NewCutoutTopOffset1),
			AnchorPoint = Vector2.new(0.5, 0.5),
			ScaleType = Enum.ScaleType.Fit
		}) else nil
	})
end