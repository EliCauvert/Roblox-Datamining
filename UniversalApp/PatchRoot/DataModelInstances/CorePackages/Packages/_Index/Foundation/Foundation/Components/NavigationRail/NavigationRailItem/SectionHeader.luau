local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local DividerModule = require(Foundation.Components.Divider)
local SectionHeaderFadeModule = require(script.Parent.SectionHeaderFade)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local UseSectionHeaderLayoutModule = require(script.Parent.useSectionHeaderLayout)

local function _(p1, p2, p3)
	if p3 and p2 ~= nil then
		return true, nil
	else
		return p1, p2
	end
end

local list = {
	function(Transparency)
		return { Transparency = Transparency }
	end
}

local function SectionTitle(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), SectionTitle (copy), list (copy), TextModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(11, SectionTitle)
	local HasAnimatedTitleRowSize = p1.animatedTitleRowSize ~= nil
	local AnimatedTitleRowSize = nil
	
	if HasAnimatedTitleRowSize then
		AnimatedTitleRowSize = p1.animatedTitleRowSize
	else
		local HasHeldWidth: boolean = p1.isHeld and p1.heldWidth ~= nil
		AnimatedTitleRowSize = if HasHeldWidth then UDim2.fromOffset(p1.heldWidth, 0) else UDim2.fromScale(1, 0)
	end
	local NoHasAnimatedTitleRowSize: boolean = p1.titleMinHeight ~= nil and not HasAnimatedTitleRowSize
	local Config = if NoHasAnimatedTitleRowSize then { MinSize = Vector2.new(0, p1.titleMinHeight) } else nil
	local RowAlignYCenterPaddingLeftMediumPaddingRightSmallClip: string = if HasAnimatedTitleRowSize then "row align-y-center padding-left-medium padding-right-small clip" else "row align-y-center auto-y padding-left-medium padding-right-small"
	local Text = ("" .. tostring(p1.testId)) .. "--section-title-row"
	local Text1 = ("" .. tostring(p1.testId)) .. "--section-title"
	local TextStyle = nil
	
	if p1.textTransparency == nil then
		TextStyle = nil
	else
		local CgResultEntry = CgResult[2]
		
		if CgResult[1] ~= p1.textTransparency then
			CgResultEntry = p1.textTransparency.map(p1.textTransparency, list[1])
			CgResult[1] = p1.textTransparency
			CgResult[2] = CgResultEntry
		end
		TextStyle = CgResultEntry
	end
	local _ = CgResult[10]
	local CgResultEntry = CgResult[11]
	
	if CgResult[3] ~= p1.sectionTitle or CgResult[4] ~= AnimatedTitleRowSize or CgResult[5] ~= Config or CgResult[6] ~= RowAlignYCenterPaddingLeftMediumPaddingRightSmallClip or CgResult[7] ~= Text or CgResult[8] ~= Text1 or CgResult[9] ~= TextStyle then
		local JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
			tag = "size-full-0 auto-y text-caption-medium text-align-x-left text-truncate-end content-muted",
			testId = Text1,
			Text = p1.sectionTitle,
			textStyle = TextStyle
		})
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			Size = AnimatedTitleRowSize,
			sizeConstraint = Config,
			tag = RowAlignYCenterPaddingLeftMediumPaddingRightSmallClip,
			testId = Text
		}, { Text = JsxResult })
		CgResult[3] = p1.sectionTitle
		CgResult[4] = AnimatedTitleRowSize
		CgResult[5] = Config
		CgResult[6] = RowAlignYCenterPaddingLeftMediumPaddingRightSmallClip
		CgResult[7] = Text
		CgResult[8] = Text1
		CgResult[9] = TextStyle
		CgResult[10] = JsxResult
		CgResult[11] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(SectionTitle, {
	"animatedTitleRowSize", "heldWidth", "isHeld", "sectionTitle", "testId",
	"textTransparency", "titleMinHeight"
})

local function PaddedDivider(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), PaddedDivider (copy), SectionHeaderFadeModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(14, PaddedDivider)
	local Padded = nil
	
	if p1.transparency == nil then
		local LayoutOrder1 = if p1.dividerRevealSize == nil then 1 else nil
		local Text1 = ("" .. tostring(p1.testId)) .. "--divider-padding"
		local CgResultEntry1 = CgResult[4]
		
		if CgResult[1] ~= p1.divider or CgResult[2] ~= LayoutOrder1 or CgResult[3] ~= Text1 then
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "size-full-0 auto-y padding-y-small",
				LayoutOrder = LayoutOrder1,
				testId = Text1
			}, { Line = p1.divider })
			CgResult[1] = p1.divider
			CgResult[2] = LayoutOrder1
			CgResult[3] = Text1
			CgResult[4] = CgResultEntry1
		end
		Padded = CgResultEntry1
	else
		local Y = Enum.AutomaticSize.Y
		local LayoutOrder = if p1.dividerRevealSize == nil then 1 else nil
		local Text = ("" .. tostring(p1.testId)) .. "--divider-padding"
		local CgResultEntry = CgResult[10]
		
		if CgResult[5] ~= p1.divider or CgResult[6] ~= p1.isFading or CgResult[7] ~= p1.transparency or CgResult[8] ~= LayoutOrder or CgResult[9] ~= Text then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(SectionHeaderFadeModule, {
				tag = "size-full-0 auto-y padding-y-small",
				contentSize = Y,
				isFading = p1.isFading,
				LayoutOrder = LayoutOrder,
				testId = Text,
				transparency = p1.transparency
			}, p1.divider)
			local IsFading = p1.isFading
			local Transparency = p1.transparency
			CgResult[5] = p1.divider
			CgResult[6] = IsFading
			CgResult[7] = Transparency
			CgResult[8] = LayoutOrder
			CgResult[9] = Text
			CgResult[10] = CgResultEntry
		end
		Padded = CgResultEntry
	end
	if p1.dividerRevealSize == nil then
		return Padded
	end
	local Text = ("" .. tostring(p1.testId)) .. "--divider-clip"
	local CgResultEntry = CgResult[14]
	
	if CgResult[11] ~= p1.dividerRevealSize or CgResult[12] ~= Padded or CgResult[13] ~= Text then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = "clip",
			Size = p1.dividerRevealSize,
			testId = Text
		}, { Padded = Padded })
		CgResult[11] = p1.dividerRevealSize
		CgResult[12] = Padded
		CgResult[13] = Text
		CgResult[14] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(PaddedDivider, {
	"divider",
	"dividerRevealSize",
	"isFading",
	"testId",
	"transparency"
})
local list1 = {
	function(p1, p2, p3)
		if p3 and p2 ~= nil then
			return true, nil
		else
			return p1, p2
		end
	end
}

local function SectionHeader(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), SectionHeader (copy), UseSectionHeaderLayoutModule (copy), list1 (copy), DividerModule (copy), PaddedDivider (copy), SectionHeaderFadeModule (copy), SectionTitle (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(29, SectionHeader)
	local HasSectionPadding = p1.hasSectionPadding
	local UseSectionHeaderLayoutModuleResult, UseSectionHeaderLayoutModuleResult2, UseSectionHeaderLayoutModuleResult3, UseSectionHeaderLayoutModuleResult4 = UseSectionHeaderLayoutModule(HasSectionPadding, p1.collapseProgress, p1.railWidth, p1.isHeld, p1.heldWidth)
	local CgResultEntry = CgResult[4]
	local CgResultEntry1 = CgResult[5]
	
	if CgResult[1] ~= p1.hasDivider or CgResult[2] ~= p1.isCompact or CgResult[3] ~= p1.sectionTitle then
		CgResultEntry, CgResultEntry1 = list1[1](p1.hasDivider, p1.sectionTitle, p1.isCompact)
		local IsCompact = p1.isCompact
		local SectionTitle1 = p1.sectionTitle
		CgResult[1] = p1.hasDivider
		CgResult[2] = IsCompact
		CgResult[3] = SectionTitle1
		CgResult[4] = CgResultEntry
		CgResult[5] = CgResultEntry1
	end
	local NoHasDivider: boolean = p1.sectionTitle ~= nil and not p1.hasDivider
	local CgResultEntry3 = if CgResultEntry then CgResultEntry elseif NoHasDivider then p1.isTargetCollapsed == true or p1.isResizing == true else NoHasDivider
	
	if not CgResultEntry3 and CgResultEntry1 == nil then
		return nil
	end
	local Divider = nil
	if CgResultEntry3 then
		local Text1: string = if p1.hasDivider then ("" .. tostring(p1.testId)) .. "--divider" else ("" .. tostring(p1.testId)) .. "--section-divider"
		local CgResultEntry2 = CgResult[7]
		
		if CgResult[6] ~= Text1 then
			CgResultEntry2 = ReactCompilerRuntimeModule.jsx(DividerModule, { LayoutOrder = 1, testId = Text1 })
			CgResult[6] = Text1
			CgResult[7] = CgResultEntry2
		end
		Divider = CgResultEntry2
	else
		Divider = nil
	end
	local Divider1 = nil
	if Divider ~= nil and HasSectionPadding then
		local UseSectionHeaderLayoutModuleResult1 = if NoHasDivider then UseSectionHeaderLayoutModuleResult3 else nil
		local IsIsResizing = p1.isResizing == true
		local UseSectionHeaderLayoutModuleResult5 = if NoHasDivider then UseSectionHeaderLayoutModuleResult else nil
		local CgResultEntry4 = CgResult[17]
		
		if CgResult[12] ~= p1.testId or CgResult[13] ~= Divider or CgResult[14] ~= UseSectionHeaderLayoutModuleResult1 or CgResult[15] ~= IsIsResizing or CgResult[16] ~= UseSectionHeaderLayoutModuleResult5 then
			CgResultEntry4 = ReactCompilerRuntimeModule.jsx(PaddedDivider, {
				divider = Divider,
				dividerRevealSize = UseSectionHeaderLayoutModuleResult1,
				isFading = IsIsResizing,
				testId = p1.testId,
				transparency = UseSectionHeaderLayoutModuleResult5
			})
			CgResult[12] = p1.testId
			CgResult[13] = Divider
			CgResult[14] = UseSectionHeaderLayoutModuleResult1
			CgResult[15] = IsIsResizing
			CgResult[16] = UseSectionHeaderLayoutModuleResult5
			CgResult[17] = CgResultEntry4
		end
		Divider1 = CgResultEntry4
	elseif Divider ~= nil and NoHasDivider and UseSectionHeaderLayoutModuleResult ~= nil then
		local IsIsResizing = p1.isResizing == true
		local JsxResult = CgResult[11]
		
		if CgResult[8] ~= UseSectionHeaderLayoutModuleResult or (CgResult[9] ~= Divider or CgResult[10] ~= IsIsResizing) then
			JsxResult = ReactCompilerRuntimeModule.jsx(SectionHeaderFadeModule, {
				tag = "size-full-0 auto-y",
				LayoutOrder = 1,
				isFading = IsIsResizing,
				transparency = UseSectionHeaderLayoutModuleResult,
				contentSize = Enum.AutomaticSize.Y
			}, Divider)
			CgResult[8] = UseSectionHeaderLayoutModuleResult
			CgResult[9] = Divider
			CgResult[10] = IsIsResizing
			CgResult[11] = JsxResult
		end
		Divider1 = JsxResult
	else
		Divider1 = Divider
	end
	local Text = if p1.sectionTitle == nil then nil else ("" .. tostring(p1.testId)) .. "--section"
	local Title = nil
	
	if CgResultEntry1 == nil then
		Title = nil
	else
		local JsxResult = CgResult[25]
		
		if CgResult[18] ~= p1.collapseProgress or (CgResult[19] ~= p1.heldWidth or CgResult[20] ~= p1.isHeld or CgResult[21] ~= p1.testId or CgResult[22] ~= UseSectionHeaderLayoutModuleResult2 or CgResult[23] ~= UseSectionHeaderLayoutModuleResult4 or CgResult[24] ~= CgResultEntry1) then
			JsxResult = ReactCompilerRuntimeModule.jsx(SectionTitle, {
				animatedTitleRowSize = UseSectionHeaderLayoutModuleResult2,
				heldWidth = p1.heldWidth,
				isHeld = p1.isHeld,
				sectionTitle = CgResultEntry1,
				testId = p1.testId,
				textTransparency = p1.collapseProgress,
				titleMinHeight = UseSectionHeaderLayoutModuleResult4
			})
			local HeldWidth = p1.heldWidth
			local IsHeld = p1.isHeld
			local TestId = p1.testId
			CgResult[18] = p1.collapseProgress
			CgResult[19] = HeldWidth
			CgResult[20] = IsHeld
			CgResult[21] = TestId
			CgResult[22] = UseSectionHeaderLayoutModuleResult2
			CgResult[23] = UseSectionHeaderLayoutModuleResult4
			CgResult[24] = CgResultEntry1
			CgResult[25] = JsxResult
		end
		Title = JsxResult
	end
	local CgResultEntry2 = CgResult[29]
	
	if CgResult[26] ~= Text or CgResult[27] ~= Title or CgResult[28] ~= Divider1 then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "col size-full-0 auto-y padding-bottom-xxsmall clip",
			LayoutOrder = 1,
			testId = Text
		}, { Divider = Divider1, Title = Title })
		CgResult[26] = Text
		CgResult[27] = Title
		CgResult[28] = Divider1
		CgResult[29] = CgResultEntry2
	end
	return CgResultEntry2
end

return SectionHeader