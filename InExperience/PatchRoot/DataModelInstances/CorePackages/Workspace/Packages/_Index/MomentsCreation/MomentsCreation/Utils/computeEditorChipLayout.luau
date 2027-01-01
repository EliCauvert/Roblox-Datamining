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
	local t = {}
	local Largest = 0
	local v1 = 0
	local Count = 0
	
	for _, value in utf8.codes(Replaced) do
		local Character = utf8.char(value)
		local Entry = t[Character]
		
		if Entry == nil then
			Entry = TextService:GetTextSize(Character, DefaultFontSize, p1, _Vector2).X
			t[Character] = Entry
		end
		if Entry > 0 then
			if v1 > 0 then
				Largest = math.max(Largest, Count / v1)
			end
			v1 = Entry
			Count = 1
		else
			Count += 1
		end
	end
	if v1 > 0 then
		Largest = math.max(Largest, Count / v1)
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
	local v2 = 1
	local v3 = 1
	local X: number = Smallest
	
	if IsNativeTextFit then
		v2, v21 = measureNativeTextGrowth(p2.text, p2.font)
		X = math.floor(Smallest / v2)
	end
	local Largest = math.max(MinFontSize, KeyboardTop - p2.keyboardGap - p2.topMargin - p2.chipPadding * 2)
	local FitTextOverlayFontSizeModuleResult: number = FitTextOverlayFontSizeModule(p2.text, p2.font, ConstantsModule.TextOverlay.DefaultFontSize, X, if IsNativeTextFit then math.max(MinFontSize, Largest / v3) else Largest, MinFontSize)
	local TextSize = TextService:GetTextSize(p2.text, FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(X, p2.viewportHeight))
	local Ceiled = if IsNativeTextFit then math.ceil(TextSize.Y * v3) else TextSize.Y
	
	return {
		fontSize = FitTextOverlayFontSizeModuleResult,
		size = UDim2.fromOffset(if p2.growWidthWithText and TextService:GetTextSize(p2.text, FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(X, 1000000)).Y <= TextService:GetTextSize(p2.text, FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(1000000, 1000000)).Y then math.clamp(math.ceil(TextSize.X * v2) + (if IsNativeTextFit then math.ceil(math.max(TextService:GetTextSize("W", FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(1000000, 1000000)).X, TextService:GetTextSize("😀", FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(1000000, 1000000)).X) * 2 * v2) + math.ceil(FitTextOverlayFontSizeModuleResult * (p2.overhangFraction or 0)) else math.ceil(TextService:GetTextSize(" ", FitTextOverlayFontSizeModuleResult, p2.font, Vector2.new(1000000, 1000000)).X) + math.ceil(FitTextOverlayFontSizeModuleResult * (p2.overhangFraction or 0))), math.min(FitTextOverlayFontSizeModuleResult, Smallest), Smallest) else Smallest, Ceiled),
		position = UDim2.new(0.5, 0, 0, KeyboardTop - p2.layerTopY - p2.keyboardGap - (Ceiled + p2.chipPadding * 2) / 2)
	}
end