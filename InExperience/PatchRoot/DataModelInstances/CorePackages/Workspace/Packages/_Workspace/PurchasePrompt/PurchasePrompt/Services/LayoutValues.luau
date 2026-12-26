-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script.Parent.Parent
local CreateSignalModule = require(Parent.Misc.createSignal)
local StrictModule = require(Parent.strict)

local function makeImageData(Text, SliceCenter)
	return {
		Path = "rbxasset://textures/" .. Text,
		SliceCenter = SliceCenter
	}
end

local Module = {
	__tostring = function(): string
		return "Service(LayoutValues)"
	end
}

function Module.new(p1)
	-- upvalues: Module (copy), CreateSignalModule (copy)
	local T = {}
	setmetatable(T, { __index = Module })
	T.signal = CreateSignalModule()
	T.layout = T:generate(p1)
	
	return T
end

function Module.update(p1, p2)
	p1.layout = p1:generate(p2)
	p1.signal:fire(p1.layout)
end

function Module:generate(p1)
	-- upvalues: StrictModule (copy)
	local A: number = if p1 then 3 else 1
	local ButtonHeight = 44 * A
	local YOffset1 = 30 * A
	local B = 6 * A
	local XOffset3 = 16 * A
	local XOffset = 210 * A
	local YOffset3 = 106 * A
	local HorizontalPadding = 25 * A
	local C = 2 * A
	local XOffset1 = 64 * A
	local YOffset2 = 64 * A
	local NewXOffset = XOffset1 + 2 * C
	local YOffset = YOffset2 + 2 * C
	local XOffset2 = NewXOffset + 2 * HorizontalPadding
	local NewYOffset = YOffset + 2 * HorizontalPadding
	
	return (StrictModule({
		Size = StrictModule({
			AdditionalDetailsLabel = UDim2.new(1, 0, 0, YOffset1),
			ItemPreview = UDim2.new(0, XOffset1, 0, YOffset2),
			ItemPreviewWhiteFrame = UDim2.new(0, NewXOffset, 0, YOffset),
			ItemPreviewContainerFrame = UDim2.new(0, XOffset2, 0, NewYOffset),
			HorizontalPadding = HorizontalPadding,
			ProductDescription = UDim2.new(0, XOffset, 0, YOffset3),
			ProductDescriptionPaddingTop = 18 * A,
			RobuxIconContainerFrame = UDim2.new(0, XOffset3 + B, 0, XOffset3 + 2 * B),
			RobuxIcon = UDim2.new(0, XOffset3, 0, XOffset3),
			PriceTextLabel = UDim2.new(0, XOffset - (XOffset3 + B), 0, XOffset3),
			PurchasingAnimation = UDim2.new(0, 96 * A, 0, 20 * A),
			ButtonIconPadding = 3 * A,
			ButtonIconYOffset = 2 * A,
			ButtonHeight = ButtonHeight,
			Dialog = UDim2.new(0, XOffset2 + XOffset, 0, math.max(NewYOffset, YOffset3) + YOffset1 + ButtonHeight)
		}, "LayoutValues.Size"),
		TextSize = StrictModule({
			Default = 18 * A,
			ProductDescription = 18 * A,
			Button = 24 * A,
			AdditionalDetails = 14 * A,
			Purchasing = 36 * A
		}, "LayoutValues.TextSize"),
		TextColor = StrictModule({ PriceLabel = Color3.new(1, 1, 1) }, "LayoutValues.TextColor"),
		Image = StrictModule({
			PromptBackground = p1 and {
				Path = "rbxasset://textures/ui/PurchasePrompt/PurchasePromptBG@2x.png",
				SliceCenter = Rect.new(17, 17, 19, 19)
			} or {
				Path = "rbxasset://textures/ui/PurchasePrompt/PurchasePromptBG.png",
				SliceCenter = Rect.new(8, 9, 10, 10)
			},
			InProgressBackground = p1 and {
				Path = "rbxasset://textures/ui/PurchasePrompt/LoadingBG@2x.png",
				SliceCenter = Rect.new(17, 17, 19, 19)
			} or {
				Path = "rbxasset://textures/ui/PurchasePrompt/LoadingBG.png",
				SliceCenter = Rect.new(9, 9, 11, 11)
			},
			ButtonUpLeft = p1 and {
				Path = "rbxasset://textures/ui/PurchasePrompt/LeftButton@2x.png",
				SliceCenter = Rect.new(18, 5, 20, 7)
			} or {
				Path = "rbxasset://textures/ui/PurchasePrompt/LeftButton.png",
				SliceCenter = Rect.new(8, 3, 10, 4)
			},
			ButtonDownLeft = p1 and {
				Path = "rbxasset://textures/ui/PurchasePrompt/LeftButtonDown@2x.png",
				SliceCenter = Rect.new(18, 5, 20, 7)
			} or {
				Path = "rbxasset://textures/ui/PurchasePrompt/LeftButtonDown.png",
				SliceCenter = Rect.new(8, 3, 10, 4)
			},
			ButtonUpRight = p1 and {
				Path = "rbxasset://textures/ui/PurchasePrompt/RightButton@2x.png",
				SliceCenter = Rect.new(3, 5, 5, 7)
			} or {
				Path = "rbxasset://textures/ui/PurchasePrompt/RightButton.png",
				SliceCenter = Rect.new(2, 3, 3, 4)
			},
			ButtonDownRight = p1 and {
				Path = "rbxasset://textures/ui/PurchasePrompt/RightButtonDown@2x.png",
				SliceCenter = Rect.new(3, 5, 5, 7)
			} or {
				Path = "rbxasset://textures/ui/PurchasePrompt/RightButtonDown.png",
				SliceCenter = Rect.new(2, 3, 3, 4)
			},
			ButtonUp = p1 and {
				Path = "rbxasset://textures/ui/PurchasePrompt/SingleButton@2x.png",
				SliceCenter = Rect.new(18, 5, 20, 7)
			} or {
				Path = "rbxasset://textures/ui/PurchasePrompt/SingleButton.png",
				SliceCenter = Rect.new(8, 3, 10, 4)
			},
			ButtonDown = p1 and {
				Path = "rbxasset://textures/ui/PurchasePrompt/SingleButtonDown@2x.png",
				SliceCenter = Rect.new(18, 5, 20, 7)
			} or {
				Path = "rbxasset://textures/ui/PurchasePrompt/SingleButtonDown.png",
				SliceCenter = Rect.new(8, 3, 10, 4)
			},
			PremiumIcon = {
				Path = "rbxasset://textures/ui/PurchasePrompt/Premium.png",
				SliceCenter = nil
			},
			RobuxIcon = p1 and {
				Path = "rbxasset://textures/ui/common/robux_small@2x.png",
				SliceCenter = nil
			} or {
				Path = "rbxasset://textures/ui/common/robux_small.png",
				SliceCenter = nil
			},
			ErrorIcon = p1 and {
				Path = "rbxasset://textures/ui/ErrorIcon.png",
				SliceCenter = nil
			} or {
				Path = "rbxasset://textures/ui/ErrorIcon.png",
				SliceCenter = nil
			},
			ButtonA = p1 and {
				Path = "rbxasset://textures/ui/Settings/Help/AButtonDark@2x.png",
				SliceCenter = nil
			} or {
				Path = "rbxasset://textures/ui/Settings/Help/AButtonDark.png",
				SliceCenter = nil
			},
			ButtonB = p1 and {
				Path = "rbxasset://textures/ui/Settings/Help/BButtonDark@2x.png",
				SliceCenter = nil
			} or {
				Path = "rbxasset://textures/ui/Settings/Help/BButtonDark.png",
				SliceCenter = nil
			}
		}, "LayoutValues.Image")
	}, "LayoutValues"))
end

return Module