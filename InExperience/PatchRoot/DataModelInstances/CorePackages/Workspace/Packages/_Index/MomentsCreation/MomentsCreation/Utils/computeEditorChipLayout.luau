-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local TextService = game:GetService("TextService")
local ConstantsModule = require(MomentsCreation.Constants)
local FitTextOverlayFontSizeModule = require(MomentsCreation.Utils.fitTextOverlayFontSize)
local FFlagMomentsTextOverlayNativeTextFitModule = require(MomentsCreation.Flags.FFlagMomentsTextOverlayNativeTextFit)

local function measureNativeTextGrowth(Text: string, p1)
	-- upvalues: ConstantsModule (copy), TextService (copy)
	local DefaultFontSize: number = ConstantsModule.TextOverlay.DefaultFontSize
	local Replaced = string.gsub(Text, "\n", "")
	
	if Replaced == "" or utf8.len(Replaced) == nil then
		Replaced = "abcdefghijklmnopqrstuvwxyz"
	end
	local _Vector2 = Vector2.new(1000000, 1000000)
	local T = {}
	local Largest = 0
	local A = 0
	local Count = 0
	
	for _, Value in utf8.codes(Replaced) do
		local Character = utf8.char(Value)
		local Entry = T[Character]
		
		if Entry == nil then
			Entry = TextService:GetTextSize(Character, DefaultFontSize, p1, _Vector2).X
			T[Character] = Entry
		end
		if Entry > 0 then
			if A > 0 then
				Largest = math.max(Largest, Count / A)
			end
			A = Entry
			Count = 1
		else
			Count += 1
		end
	end
	if A > 0 then
		Largest = math.max(Largest, Count / A)
	end
	local Y: number = TextService:GetTextSize("A", DefaultFontSize, p1, _Vector2).Y
	
	if Largest <= 0 or Y <= 0 then
		return 1, 1
	else
		return 1 + 0.009 * DefaultFontSize * Largest, 1 + 0.1 * DefaultFontSize / Y
	end
end

return function(p2)
	-- upvalues: ConstantsModule (copy), FFlagMomentsTextOverlayNativeTextFitModule (copy), measureNativeTextGrowth (copy), FitTextOverlayFontSizeModule (copy), TextService (copy)
	local Smallest = math.min(p2.itemWidth / 2, p2.maxChipWidth - p2.chipPadding * 2)
	local MinFontSize: number = ConstantsModule.TextOverlay.MinFontSize
	local KeyboardTop = p2.keyboardTop or p2.viewportHeight - p2.keyboardHeight
	local IsNativeTextFit: boolean = FFlagMomentsTextOverlayNativeTextFitModule and p2.nativeTextFit == true
	local A = 1
	local B = 1
	local X: number = Smallest
	
	if IsNativeTextFit then
		A, B = measureNativeTextGrowth(p2.text, p2.font)
		X = math.floor(Smallest / A)
	end
	local Largest = math.max(MinFontSize, KeyboardTop - p2.keyboardGap - p2.topMargin - p2.chipPadding * 2)
	local FitTextOverlayFontSizeModuleResult: number = FitTextOverlayFontSizeModule(p2.text, p2.font, ConstantsModule.TextOverlay.DefaultFontSize, X, if IsNativeTextFit then math.max(MinFontSize, Largest / B) else Largest, MinFontSize)
	local TextSize = TextService:GetTextSize(p2.text, FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(X, p2.viewportHeight))
	local CeiledY = if IsNativeTextFit then math.ceil(TextSize.Y * B) else TextSize.Y
	local XOffset: number = Smallest
	
	if p2.growWidthWithText and TextService:GetTextSize(p2.text, FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(X, 1000000)).Y <= TextService:GetTextSize(p2.text, FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(1000000, 1000000)).Y then
		local NewCeiledX = math.ceil(TextService:GetTextSize(" ", FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(1000000, 1000000)).X) + math.ceil(FitTextOverlayFontSizeModuleResult * (p2.overhangFraction or 0))
		
		if IsNativeTextFit then
			NewCeiledX = math.ceil(math.max(TextService:GetTextSize("W", FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(1000000, 1000000)).X, TextService:GetTextSize("😀", FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(1000000, 1000000)).X) * 2 * A) + math.ceil(FitTextOverlayFontSizeModuleResult * (p2.overhangFraction or 0))
		end
		XOffset = math.clamp(math.ceil(TextSize.X * A) + NewCeiledX, math.min(FitTextOverlayFontSizeModuleResult, Smallest), Smallest)
	end
	return {
		fontSize = FitTextOverlayFontSizeModuleResult,
		size = UDim2.fromOffset(XOffset, CeiledY),
		position = UDim2.new(0.5, 0, 0, KeyboardTop - p2.layerTopY - p2.keyboardGap - (CeiledY + p2.chipPadding * 2) / 2)
	}
end