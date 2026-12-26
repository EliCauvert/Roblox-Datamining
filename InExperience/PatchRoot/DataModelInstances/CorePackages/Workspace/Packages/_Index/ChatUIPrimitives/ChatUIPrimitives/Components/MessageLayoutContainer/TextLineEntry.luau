-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.9ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local FoundationModule = require(Parent.Foundation)
local _ = require(ChatUIPrimitives.Types)
local UseStableSignalModule = require(ChatUIPrimitives.Hooks.useStableSignal)
local FormatInlineIconModule = require(ChatUIPrimitives.Utils.formatInlineIcon)
local ResolveDisplayTextModule = require(ChatUIPrimitives.Translation.resolveDisplayText)
local UseTranslateToggleModule = require(ChatUIPrimitives.Translation.useTranslateToggle)
local TextChannelWindowPerfTrackerModule = require(ChatUIPrimitives.Telemetry.TextChannelWindowPerfTracker)
local RewriteToggleModule = require(script.Parent.RewriteToggle)
local TranslateHitOverlayModule = require(script.Parent.TranslateHitOverlay)
local FFlagTCWTranslationSupportModule = require(ChatUIPrimitives.Flags.FFlagTCWTranslationSupport)
local FFlagExpChatLazyMountRewriteToggleModule = require(ChatUIPrimitives.Flags.FFlagExpChatLazyMountRewriteToggle)
local FFlagExpChatLatestUsernameWithoutRenderModule = require(ChatUIPrimitives.Flags.FFlagExpChatLatestUsernameWithoutRender)
local UseLatestUsernameModule = require(script.Parent.useLatestUsername)
local SelectableUsernameModule = require(script.Parent.SelectableUsername)
local IconName = FoundationModule.Enums.IconName
local UseSignalBindingFunction = SignalsReactModule.useSignalBinding
local Signal = SignalsModule.createSignal(nil)

local function noop() end

local Data = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

local function ceilToEven(Value: number): number --[[ Line: 57 | Recovered 4 calls inlined by the compiler ]]
	local Ceiled = math.ceil(Value)
	
	if Ceiled % 2 == 1 then
		Ceiled += 1
	end
	return (math.max(0, Ceiled))
end

local function builderIconSize(FontSize: number): string --[[ Line: 66 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: ceilToEven (copy)
	return (tostring(ceilToEven(FontSize * 3 / 4)))
end

local function getPresetBoltIconAttributes(A: number)
	-- upvalues: ceilToEven (copy), builderIconSize (copy)
	local Config = { weight = "700" }
	Config.size = builderIconSize(A)
	
	return Config
end

return ReactModule.memo(function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), SignalsModule (copy), UseStableSignalModule (copy), SignalsReactModule (copy), TextChannelWindowPerfTrackerModule (copy), UseSignalBindingFunction (copy), FFlagExpChatLatestUsernameWithoutRenderModule (copy), UseLatestUsernameModule (copy), Signal (copy), FFlagTCWTranslationSupportModule (copy), UseTranslateToggleModule (copy), FormatInlineIconModule (copy), IconName (copy), ResolveDisplayTextModule (copy), RewriteToggleModule (copy), FFlagExpChatLazyMountRewriteToggleModule (copy), SelectableUsernameModule (copy), TranslateHitOverlayModule (copy), noop (copy), Data (copy), ceilToEven (copy), builderIconSize (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseMemoResult = ReactModule.useMemo(function(): string
		-- upvalues: UseTokensResult (copy)
		local MutedColor3 = UseTokensResult.DarkMode.Content.Muted.Color3
		
		return string.format("<font color=\"rgb(%d,%d,%d)\">", math.round(MutedColor3.R * 255), math.round(MutedColor3.G * 255), (math.round(MutedColor3.B * 255)))
	end, { UseTokensResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p1 (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (upval)
			local MessageId = p1.getMessageId(p2)
			
			return if MessageId then p1.getMessagesMap(p2)[MessageId] else nil
		end)
	end, { p1.getMessageId, p1.getMessagesMap })
	local UseStableSignalModuleResult, UseStableSignalModuleResult2 = UseStableSignalModule(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.getMessageId)
	ReactModule.useEffect(function()
		-- upvalues: UseStableSignalModuleResult2 (copy)
		UseStableSignalModuleResult2(false)
	end, { UseSignalStateResult, UseStableSignalModuleResult2 })
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), TextChannelWindowPerfTrackerModule (upval)
		if UseSignalStateResult then
			TextChannelWindowPerfTrackerModule.finishMessageIntervals(UseSignalStateResult)
		end
	end, { UseSignalStateResult })
	local UseSignalBindingResult = UseSignalBindingFunction(UseMemoResult1)
	local UseSignalBindingResult1 = UseSignalBindingFunction(p1.getLayoutOrder)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseStableSignalModuleResult)
	local UseSignalStateResult2 = nil
	local UseMemoResult2 = nil
	UseSignalStateResult2 = SignalsReactModule.useSignalState(UseMemoResult1)
	local UseRefResult = ReactModule.useRef(nil)
	local UseLatestUsernameModuleResult = if FFlagExpChatLatestUsernameWithoutRenderModule then UseLatestUsernameModule(p1.getMessageId, p1.getLatestMessageId, p1.reportLatestUsername) else UseRefResult
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(if FFlagExpChatLatestUsernameWithoutRenderModule then Signal else p1.getLatestMessageId or Signal)
	local IsUseSignalStateResultMatch: boolean = UseSignalStateResult ~= nil and UseSignalStateResult == UseSignalStateResult3
	local ReportLatestUsernameFunction = p1.reportLatestUsername
	ReactModule.useEffect(function()
		-- upvalues: FFlagExpChatLatestUsernameWithoutRenderModule (upval), ReportLatestUsernameFunction (copy), IsUseSignalStateResultMatch (copy), UseRefResult (copy)
		if FFlagExpChatLatestUsernameWithoutRenderModule then return end
		if ReportLatestUsernameFunction == nil or not IsUseSignalStateResultMatch then return end
		ReportLatestUsernameFunction(UseRefResult.current)
		
		return function()
			-- upvalues: ReportLatestUsernameFunction (upval)
			ReportLatestUsernameFunction(nil)
		end
	end, {
		IsUseSignalStateResultMatch,
		ReportLatestUsernameFunction
	})
	local UseTranslateToggleModuleResult = if FFlagTCWTranslationSupportModule then UseTranslateToggleModule(UseSignalStateResult2, UseSignalStateResult, p1.isTranslationSettingEnabled == true) else nil
	local IsOffered = UseTranslateToggleModuleResult ~= nil and UseTranslateToggleModuleResult.isOffered
	local ShouldShowTranslation = UseTranslateToggleModuleResult ~= nil and UseTranslateToggleModuleResult.shouldShowTranslation
	UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult2 (ref), FormatInlineIconModule (upval), IconName (upval), UseTokensResult (copy), ceilToEven (upval), builderIconSize (upval)
		if not UseSignalStateResult2 or not UseSignalStateResult2.presetId or UseSignalStateResult2.presetId == "" then
			return ""
		end
		local LightningBolt = IconName.LightningBolt
		local Config = { weight = "700" }
		Config.size = builderIconSize(UseTokensResult.Typography.BodyLarge.FontSize)
		
		return FormatInlineIconModule(LightningBolt, Config)
	end, { UseSignalStateResult2, UseTokensResult })
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult2 (ref), FormatInlineIconModule (upval), UseTokensResult (copy), ceilToEven (upval), builderIconSize (upval)
		if not UseSignalStateResult2 or not UseSignalStateResult2.iconName or UseSignalStateResult2.iconName == "" then
			return ""
		end
		local IconName = UseSignalStateResult2.iconName
		local Config = { weight = "600" }
		Config.size = builderIconSize(UseTokensResult.Typography.BodyLarge.FontSize)
		
		return FormatInlineIconModule(IconName, Config)
	end, { UseSignalStateResult2, UseTokensResult })
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult2 (ref), FFlagTCWTranslationSupportModule (upval), ResolveDisplayTextModule (upval), IsOffered (copy), ShouldShowTranslation (copy), UseMemoResult2 (ref), UseMemoResult3 (copy), UseMemoResult (copy)
		if not UseSignalStateResult2 then
			return ""
		end
		local ResolveDisplayTextModuleResult = if FFlagTCWTranslationSupportModule then ResolveDisplayTextModule(UseSignalStateResult2, IsOffered and ShouldShowTranslation) else UseSignalStateResult2.content
		local PrefixText = UseSignalStateResult2.prefixText or ""
		
		if UseSignalStateResult2.messageType == "user" then
			local Str: string = if IsOffered then "     " else ""
			local UseMemoResult1 = UseMemoResult2
			
			return if UseMemoResult1 == "" then `{PrefixText} {Str}{ResolveDisplayTextModuleResult}` else `{PrefixText} {Str}{ResolveDisplayTextModuleResult} {UseMemoResult1}`
		else
			return if UseSignalStateResult2.messageType == "system-roblox" then ResolveDisplayTextModuleResult elseif UseMemoResult3 == "" then UseMemoResult .. ResolveDisplayTextModuleResult .. "</font>" else UseMemoResult .. UseMemoResult3 .. " " .. ResolveDisplayTextModuleResult .. "</font>"
		end
	end, {
		UseSignalStateResult2, UseMemoResult2, UseMemoResult3, UseMemoResult,
		ShouldShowTranslation, IsOffered
	})
	local HasUseSignalStateResult = UseSignalStateResult2 ~= nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStableSignalModuleResult2 (copy), UseStableSignalModuleResult (copy)
		UseStableSignalModuleResult2(not UseStableSignalModuleResult())
	end, {
		UseStableSignalModuleResult,
		UseStableSignalModuleResult2
	})
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return if p1.fontFace then { Font = p1.fontFace } else nil
	end, { p1.fontFace or false })
	local PrefixText = UseSignalStateResult2 and UseSignalStateResult2.prefixText or ""
	local IsNotPrefixTextMatch: boolean = p1.selectableRows == true and (UseSignalStateResult2 ~= nil and (UseSignalStateResult2.messageType == "user" and PrefixText ~= ""))
	local NoIsNotPrefixTextMatch: boolean = p1.selectableRows == true and not IsNotPrefixTextMatch
	local FontFace = p1.fontFace
	
	if FontFace == nil then
		local BodyLargeFont = UseTokensResult.Typography.BodyLarge.Font
		
		if typeof(BodyLargeFont) == "Font" then
			FontFace = BodyLargeFont
		elseif typeof(BodyLargeFont) == "EnumItem" then
			FontFace = Font.fromEnum(BodyLargeFont)
		end
	end
	local Element = ReactModule.createElement(FoundationModule.Text, {
		tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left text-align-y-top content-emphasis",
		RichText = true,
		LayoutOrder = 1,
		Text = UseMemoResult4,
		fontStyle = UseMemoResult5
	})
	local Data1 = {
		rewriteToggle = ReactModule.createElement(RewriteToggleModule, {
			LayoutOrder = 2,
			messageBinding = UseSignalBindingResult,
			showOriginal = UseSignalStateResult1,
			onToggle = UseResult
		})
	}
	
	if FFlagExpChatLazyMountRewriteToggleModule and (UseSignalStateResult2 == nil or UseSignalStateResult2.wasRewritten ~= true) then
		Data1.rewriteToggle = nil
		Data1.rewriteToggleSpacer = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			Size = UDim2.fromScale(0, 0)
		})
	end
	local HasUseTranslateToggleModuleResult: boolean = IsOffered and UseTranslateToggleModuleResult ~= nil
	
	if IsNotPrefixTextMatch or HasUseTranslateToggleModuleResult then
		Data1.messageRow = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			label = Element,
			usernameSelection = if IsNotPrefixTextMatch then ReactModule.createElement(SelectableUsernameModule, {
				prefixText = PrefixText,
				fontFace = FontFace,
				textSize = UseTokensResult.Typography.BodyLarge.FontSize,
				selectionCursor = p1.selectionCursor,
				buttonRef = UseLatestUsernameModuleResult
			}) else nil,
			translateHit = if HasUseTranslateToggleModuleResult then ReactModule.createElement(TranslateHitOverlayModule, {
				prefixText = PrefixText,
				fontFace = FontFace,
				textSize = UseTokensResult.Typography.BodyLarge.FontSize,
				onActivated = UseTranslateToggleModuleResult.onToggle
			}) else nil
		})
	else
		Data1.label = Element
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "col gap-xsmall size-full-0 auto-y",
		backgroundStyle = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
		LayoutOrder = UseSignalBindingResult1,
		Visible = HasUseSignalStateResult,
		onActivated = if NoIsNotPrefixTextMatch then noop else nil,
		stateLayer = if NoIsNotPrefixTextMatch then Data else nil,
		selection = if NoIsNotPrefixTextMatch then {
			Selectable = HasUseSignalStateResult,
			SelectionImageObject = p1.selectionCursor
		} else nil
	}, Data1)
end)