-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DividerModule = require(Foundation.Components.Divider)
local StableFadeHostModule = require(script.Parent.Parent.StableFadeHost)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseSectionHeaderLayoutModule = require(script.Parent.useSectionHeaderLayout)

local function getSectionBreak(p1, p2, p3)
	if p3 and p2 ~= nil then
		return true, nil
	else
		return p1, p2
	end
end

local function SectionTitle(p1)
	-- upvalues: ReactModule (copy), ViewModule (copy), TextModule (copy)
	local HasAnimatedTitleRowSize = p1.animatedTitleRowSize ~= nil
	
	return ReactModule.createElement(ViewModule, {
		LayoutOrder = 2,
		Size = if HasAnimatedTitleRowSize then p1.animatedTitleRowSize elseif p1.isHeld and p1.heldWidth ~= nil then UDim2.fromOffset(p1.heldWidth, 0) else UDim2.fromScale(1, 0),
		sizeConstraint = if p1.titleMinHeight == nil or HasAnimatedTitleRowSize then nil else { MinSize = Vector2.new(0, p1.titleMinHeight) },
		tag = if HasAnimatedTitleRowSize then "row align-y-center padding-left-medium padding-right-small clip" else "row align-y-center auto-y padding-left-medium padding-right-small",
		testId = `{p1.testId}--section-title-row`
	}, {
		Text = ReactModule.createElement(TextModule, {
			tag = "size-full-0 auto-y text-caption-medium text-align-x-left text-truncate-end content-muted",
			testId = `{p1.testId}--section-title`,
			Text = p1.sectionTitle,
			textStyle = if p1.textTransparency == nil then nil else p1.textTransparency:map(function(Transparency)
				return { Transparency = Transparency }
			end)
		})
	})
end

local function PaddedDivider(p1)
	-- upvalues: ReactModule (copy), StableFadeHostModule (copy), ViewModule (copy)
	local PaddingTag = p1.paddingTag or "size-full-0 auto-y padding-y-small"
	local Element = if p1.transparency == nil then ReactModule.createElement(ViewModule, {
		LayoutOrder = if p1.dividerRevealSize == nil then 1 else nil,
		tag = PaddingTag,
		testId = `{p1.testId}--divider-padding`
	}, { Line = p1.divider }) else ReactModule.createElement(StableFadeHostModule, {
		contentSize = Enum.AutomaticSize.Y,
		isFading = p1.isFading,
		LayoutOrder = if p1.dividerRevealSize == nil then 1 else nil,
		tag = PaddingTag,
		testId = `{p1.testId}--divider-padding`,
		transparency = p1.transparency
	}, p1.divider)
	
	if p1.dividerRevealSize == nil then
		return Element
	else
		return ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = "clip",
			Size = p1.dividerRevealSize,
			testId = `{p1.testId}--divider-clip`
		}, { Padded = Element })
	end
end

local function SectionDivider(p1)
	-- upvalues: ReactModule (copy), PaddedDivider (copy), ViewModule (copy)
	if not p1.isListBreak then
		return ReactModule.createElement(PaddedDivider, {
			divider = p1.divider,
			dividerRevealSize = if p1.isReplacementDivider then p1.dividerRevealSize else nil,
			isFading = p1.isResizing == true,
			testId = p1.testId,
			transparency = if p1.isReplacementDivider then p1.incomingTransparency else nil
		})
	elseif p1.isReplacementDivider and p1.incomingTransparency ~= nil then
		return ReactModule.createElement(PaddedDivider, {
			paddingTag = "size-full-0 auto-y",
			divider = p1.divider,
			dividerRevealSize = p1.dividerRevealSize,
			isFading = p1.isResizing == true,
			testId = p1.testId,
			transparency = p1.incomingTransparency
		})
	elseif p1.sectionTitle == nil or p1.breakLinePadding == nil then
		return p1.divider
	else
		return ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y",
			padding = p1.breakLinePadding,
			testId = `{p1.testId}--divider-padding`
		}, { Line = p1.divider })
	end
end

return function(Frame)
	-- upvalues: UseSectionHeaderLayoutModule (copy), ReactModule (copy), DividerModule (copy), SectionDivider (copy), SectionTitle (copy), ViewModule (copy)
	local IsHeld = Frame.isHeld
	local HeldWidth = Frame.heldWidth
	local IsIsListBreak = Frame.isListBreak == true
	local UseSectionHeaderLayoutModuleResult = UseSectionHeaderLayoutModule(Frame.collapseProgress, Frame.railWidth, IsHeld, HeldWidth, not IsIsListBreak, IsIsListBreak)
	local SectionPadding = if IsIsListBreak then UseSectionHeaderLayoutModuleResult.sectionPadding else nil
	local HasDivider = Frame.hasDivider
	local SectionTitle1 = Frame.sectionTitle
	local Flag = nil
	local SectionTitle2 = nil
	
	if Frame.isCompact and SectionTitle1 ~= nil then
		Flag = true
		SectionTitle2 = nil
	else
		Flag = HasDivider
		SectionTitle2 = SectionTitle1
	end
	local NoHasDivider: boolean = Frame.sectionTitle ~= nil and not Frame.hasDivider
	local Flag1: boolean = Flag or NoHasDivider and (Frame.isTargetCollapsed == true or Frame.isResizing == true)
	
	if Flag1 or SectionTitle2 ~= nil then
		local Data = {
			breakLinePadding = SectionPadding,
			divider = ReactModule.createElement(DividerModule, {
				LayoutOrder = 1,
				testId = if Frame.hasDivider then `{Frame.testId}--divider` else `{Frame.testId}--section-divider`
			}),
			dividerRevealSize = UseSectionHeaderLayoutModuleResult.dividerRevealSize,
			incomingTransparency = UseSectionHeaderLayoutModuleResult.incomingTransparency,
			isListBreak = IsIsListBreak,
			isReplacementDivider = NoHasDivider,
			isResizing = Frame.isResizing,
			sectionTitle = Frame.sectionTitle,
			testId = Frame.testId
		}
		
		return ReactModule.createElement(ViewModule, {
			tag = {
				["col size-full-0 auto-y clip"] = true,
				["padding-bottom-small"] = not IsIsListBreak and Frame.sectionTitle == nil
			},
			padding = if IsIsListBreak or Frame.sectionTitle == nil then nil else UseSectionHeaderLayoutModuleResult.sectionPadding,
			LayoutOrder = Frame.LayoutOrder,
			testId = if Frame.sectionTitle == nil then nil else `{Frame.testId}--section`
		}, {
			Divider = if Flag1 then ReactModule.createElement(SectionDivider, Data) else nil,
			Title = if SectionTitle2 == nil then nil else ReactModule.createElement(SectionTitle, {
				animatedTitleRowSize = UseSectionHeaderLayoutModuleResult.titleSize,
				heldWidth = HeldWidth,
				isHeld = IsHeld,
				sectionTitle = SectionTitle2,
				testId = Frame.testId,
				textTransparency = Frame.collapseProgress,
				titleMinHeight = UseSectionHeaderLayoutModuleResult.titleMinHeight
			})
		})
	else
		return nil
	end
end