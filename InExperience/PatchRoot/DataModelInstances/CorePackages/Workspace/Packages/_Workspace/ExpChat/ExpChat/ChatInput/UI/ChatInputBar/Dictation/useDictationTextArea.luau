-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local ReactModule = require(ExpChat.Parent.React)
local FFlagExpChatComposerInputBarFigmaParityModule = require(ExpChat.Flags.FFlagExpChatComposerInputBarFigmaParity)
local LocalizationModule = require(ExpChat.Localization)
local _ = require(script.Parent.useDictationInputBar)

local function lerp(TextStrokeTransparency, A, Fade) --[[ Line: 28 | Recovered 4 calls inlined by the compiler ]]
	return TextStrokeTransparency + (A - TextStrokeTransparency) * Fade
end

return function(p1, p2)
	-- upvalues: LocalizationModule (copy), FFlagExpChatComposerInputBarFigmaParityModule (copy), ReactModule (copy), lerp (copy)
	local UseLocalizationResult = LocalizationModule.useLocalization({
		transcribingText = "CoreScripts.TextChat.ChatWindow.Transcribing"
	})
	local TranscribingText = if UseLocalizationResult.transcribingText and UseLocalizationResult.transcribingText ~= "" then UseLocalizationResult.transcribingText else "Transcribing..."
	local IsAudioActive = if p1 then p1.dictation.bindings.isAudioActive else nil
	local ChatInputBarSettings = if p1 then p1.chatInputBarSettings else nil
	local State = if p1 then p1.state else nil
	local IsTranscribing = if p1 then p1.isTranscribing else false
	local A: number = if p2.showPlaceholderText and not FFlagExpChatComposerInputBarFigmaParityModule then 0.5 else 0
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsAudioActive (copy), p2 (copy), A (copy), ReactModule (upval), lerp (upval)
		if IsAudioActive == nil then
			return p2.transparencyValue:map(function(p3): number
				-- upvalues: A (upval), lerp (upval)
				return lerp(A, 1, p3)
			end)
		else
			return ReactModule.joinBindings({ fade = p2.transparencyValue, hide = IsAudioActive }):map(function(p3)
				-- upvalues: A (upval), lerp (upval)
				local B = if p3.hide then 1 else A
				
				return lerp(B, 1, p3.fade)
			end)
		end
	end, { p2.transparencyValue, IsAudioActive, A })
	local TextStrokeTransparency = if ChatInputBarSettings then ChatInputBarSettings.TextStrokeTransparency else 0
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: IsAudioActive (copy), p2 (copy), TextStrokeTransparency (copy), ReactModule (upval), lerp (upval)
		if IsAudioActive == nil then
			return p2.transparencyValue:map(function(p3): number
				-- upvalues: TextStrokeTransparency (upval), lerp (upval)
				return lerp(TextStrokeTransparency, 1, p3)
			end)
		else
			return ReactModule.joinBindings({ fade = p2.transparencyValue, hide = IsAudioActive }):map(function(p3)
				-- upvalues: TextStrokeTransparency (upval), lerp (upval)
				local TextStrokeTransparency1 = if p3.hide then 1 else TextStrokeTransparency
				
				return lerp(TextStrokeTransparency1, 1, p3.fade)
			end)
		end
	end, {
		p2.transparencyValue,
		IsAudioActive,
		TextStrokeTransparency
	})
	local CustomTextBoxRef = if p1 then p1.customTextBoxRef else nil
	local TextBoxRef = if p1 then p1.textBoxRef else nil
	local PlaceholderColor3 = if ChatInputBarSettings then ChatInputBarSettings.PlaceholderColor3 else nil
	local TextColor3 = if ChatInputBarSettings then ChatInputBarSettings.TextColor3 else nil
	ReactModule.useEffect(function()
		-- upvalues: CustomTextBoxRef (copy), TextBoxRef (copy), IsTranscribing (copy), TranscribingText (copy), PlaceholderColor3 (copy), TextColor3 (copy)
		if CustomTextBoxRef == nil or TextBoxRef == nil then return end
		local Current = if CustomTextBoxRef.current then CustomTextBoxRef.current else TextBoxRef.current
		
		if Current == nil then return end
		if IsTranscribing then
			Current.Text = TranscribingText
			Current.TextEditable = false
			Current.TextColor3 = PlaceholderColor3
			
			return
		end
		Current.TextEditable = true
		Current.TextColor3 = TextColor3
		
		if Current.Text == TranscribingText then
			Current.Text = ""
		end
	end, {
		State, IsTranscribing, TranscribingText, CustomTextBoxRef, TextBoxRef,
		PlaceholderColor3, TextColor3
	})
	
	return {
		textTransparency = UseMemoResult,
		textStrokeTransparency = UseMemoResult1
	}
end