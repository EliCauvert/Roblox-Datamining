-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local RunService = game:GetService("RunService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local EscapeRichTextModule = require(Moments.Utils.escapeRichText)
local TruncateCommentTextModule = require(script.Parent.truncateCommentText)
local IsPointInGuiObjectBoundsFunction = FoundationModule.Utility.isPointInGuiObjectBounds
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = {
	showMore = "Feature.Moments.Action.CommentShowMore",
	showLess = "Feature.Moments.Action.CommentShowLess"
}

return function(Text: string, p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), Config (copy), ReactModule (copy), EscapeRichTextModule (copy), TruncateCommentTextModule (copy), RunService (copy), IsPointInGuiObjectBoundsFunction (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local ShowMore = UseLocalizationResult.showMore
	local ShowLess = UseLocalizationResult.showLess
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensResult (copy), EscapeRichTextModule (upval), ShowMore (copy), ShowLess (copy)
		local Muted = UseTokensResult.Color.Content.Muted
		
		local function label(ShowLess): string --[[ Line: 56 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: EscapeRichTextModule (upval), Muted (copy)
			local EscapeRichTextModuleResult = EscapeRichTextModule(ShowLess)
			
			return `<font color="#{Muted.Color3:ToHex()}" transparency="{Muted.Transparency}"><b>{EscapeRichTextModuleResult}</b></font>`
		end
		
		return {
			showMoreSuffix = `… {label(ShowMore)}`,
			showLess = label(ShowLess)
		}
	end, { UseTokensResult, ShowMore, ShowLess })
	local ShowMoreSuffix = UseMemoResult.showMoreSuffix
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local CollapsedText = if UseStateResult == nil or UseStateResult.text ~= Text or UseStateResult.suffix ~= ShowMoreSuffix then nil else UseStateResult.collapsedText
	local HasCollapsedText = CollapsedText ~= nil
	local EscapeRichTextModuleResult = if CollapsedText == nil then EscapeRichTextModule(Text) elseif p1 then `{EscapeRichTextModule((string.gsub(Text, "%s+$", "")))} {UseMemoResult.showLess}` else CollapsedText
	local Current = {
		text = Text,
		suffix = ShowMoreSuffix,
		clampedBodyText = if p1 and HasCollapsedText then nil else EscapeRichTextModuleResult
	}
	local UseRefResult4 = ReactModule.useRef(Current)
	UseRefResult4.current = Current
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult4 (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseStateResult2 (copy), TruncateCommentTextModule (upval)
		local Current = UseRefResult1.current
		
		if Current == nil or not Current:IsDescendantOf(game) or Current.AbsoluteSize.X <= 0 then return end
		local function measure(Text) --[[ Line: 103 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Current (copy)
			Current.Text = Text
			
			return Current.TextBounds.Y
		end
		
		
		local NewMMM = measure("M\nM\nM") + 1
		local Current1 = UseRefResult4.current
		local Text: string = `{Current.AbsoluteSize.X}|{NewMMM}|{Current1.suffix}|{Current1.text}`
		
		if Text ~= UseRefResult2.current then
			UseRefResult2.current = Text
			UseRefResult3.current = NewMMM
			UseStateResult2({
				text = Current1.text,
				suffix = Current1.suffix,
				collapsedText = TruncateCommentTextModule(Current1.text, Current1.suffix, NewMMM, measure)
			})
		end
		Current.Text = "M\nM\nM"
	end, {})
	local UseRefResult5 = ReactModule.useRef(false)
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult5 (copy), RunService (upval), UseRefResult (copy), UseRefResult3 (copy), UseRefResult4 (copy), UseRefResult2 (copy), UseResult (copy)
		if not UseRefResult5.current then
			UseRefResult5.current = true
			RunService.Heartbeat:Once(function()
				-- upvalues: UseRefResult5 (upval), UseRefResult (upval), UseRefResult3 (upval), UseRefResult4 (upval), UseRefResult2 (upval), UseResult (upval)
				UseRefResult5.current = false
				local Current = UseRefResult.current
				local Current1 = UseRefResult3.current
				
				if Current ~= nil and Current1 ~= nil and Current.Text == UseRefResult4.current.clampedBodyText and Current1 < Current.TextBounds.Y then
					UseRefResult2.current = nil
				end
				UseResult()
			end)
		end
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function(_)
		-- upvalues: UseResult1 (copy)
		UseResult1()
	end, { UseResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseResult1 (copy)
		local Current = UseRefResult1.current
		
		if Current == nil then
			return nil
		else
			local AncestryChangedConnection = Current.AncestryChanged:Connect(function()
				-- upvalues: Current (copy), UseResult1 (upval)
				if Current:IsDescendantOf(game) then
					UseResult1()
				end
			end)
			
			return function()
				-- upvalues: AncestryChangedConnection (copy)
				AncestryChangedConnection:Disconnect()
			end
		end
	end, { UseResult1 })
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseResult (copy)
		UseResult()
	end, { UseResult, Text, ShowMoreSuffix })
	
	return {
		bodyText = EscapeRichTextModuleResult,
		bodyRef = UseRefResult,
		measureRef = UseRefResult1,
		onBodyAbsoluteSizeChanged = UseResult2,
		isTruncatable = HasCollapsedText,
		containsPoint = ReactModule.useCallback(function(p2)
			-- upvalues: IsPointInGuiObjectBoundsFunction (upval), UseRefResult (copy)
			return IsPointInGuiObjectBoundsFunction(UseRefResult.current, p2)
		end, {})
	}
end