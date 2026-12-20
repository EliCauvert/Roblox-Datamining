local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local GetMultiLineTextHeightModule = require(Foundation.Utility.getMultiLineTextHeight)
local GetTextBoundsAsyncModule = require(Foundation.Utility.getTextBoundsAsync)
local MeasureAncestorScaleModule = require(script.Parent.Parent.measureAncestorScale)
local NormalizeFontFaceModule = require(Foundation.Utility.normalizeFontFace)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local UseTextSizeOffsetModule = require(Foundation.Providers.Style.useTextSizeOffset)

return function(Frame)
	-- upvalues: UseTextSizeOffsetModule (copy), ReactModule (copy), MeasureAncestorScaleModule (copy), UsePreferencesModule (copy), NormalizeFontFaceModule (copy), GetTextBoundsAsyncModule (copy), GetMultiLineTextHeightModule (copy), TextModule (copy)
	local Floored = math.floor((Frame.typography.FontSize or 0) + UseTextSizeOffsetModule())
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy), MeasureAncestorScaleModule (upval)
		UseStateResult2(Frame.AbsoluteSize.X / MeasureAncestorScaleModule(Frame))
	end, {})
	local PreferredTextSize = UsePreferencesModule().preferredTextSize
	local TypographyFont = Frame.typography.Font
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), NormalizeFontFaceModule (upval), TypographyFont (copy), UseStateResult2_1 (copy), GetTextBoundsAsyncModule (upval), Frame (copy), Floored (copy)
		local SpawnedThread = if UseStateResult == nil or UseStateResult <= 0 then nil else task.spawn(function()
			-- upvalues: NormalizeFontFaceModule (upval), TypographyFont (upval), UseStateResult2_1 (upval), GetTextBoundsAsyncModule (upval), Frame (upval), Floored (upval), UseStateResult (upval)
			local NormalizeFontFaceModuleResult = NormalizeFontFaceModule(TypographyFont)
			
			if typeof(NormalizeFontFaceModuleResult) == "Font" then
				UseStateResult2_1(GetTextBoundsAsyncModule(Frame.Text, NormalizeFontFaceModuleResult, Floored, UseStateResult))
				
				return
			else
				UseStateResult2_1(nil)
			end
		end)
		
		return function()
			-- upvalues: SpawnedThread (ref)
			if SpawnedThread then
				task.cancel(SpawnedThread)
			end
		end
	end, {
		Frame.Text,
		TypographyFont,
		Floored,
		UseStateResult,
		PreferredTextSize
	})
	local IsLineClampBelow = Frame.lineClamp < (if UseStateResult1 and Floored > 0 then math.round(UseStateResult1.Y / Floored) else 0)
	local NewMultiLineTextHeightModule = GetMultiLineTextHeightModule(Floored, Frame.lineClamp, Frame.typography.LineHeight or 1) + Frame.verticalPadding + 2
	
	return ReactModule.createElement(TextModule, {
		Text = Frame.Text,
		TextTruncate = if IsLineClampBelow then Enum.TextTruncate.AtEnd else nil,
		sizeConstraint = {
			MinSize = if IsLineClampBelow then Vector2.new(0, NewMultiLineTextHeightModule) else nil,
			MaxSize = Vector2.new(1e999, NewMultiLineTextHeightModule)
		},
		onAbsoluteSizeChanged = UseResult,
		tag = {
			[Frame.tag] = true,
			["text-align-y-top"] = IsLineClampBelow
		},
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	})
end