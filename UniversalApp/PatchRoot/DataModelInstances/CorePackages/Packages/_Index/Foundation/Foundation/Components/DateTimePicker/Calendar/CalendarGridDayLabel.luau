local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ConstantsModule = require(Foundation.Constants)
local ControlStateModule = require(Foundation.Enums.ControlState)
local StateLayerModeModule = require(Foundation.Enums.StateLayerMode)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function _(p1, Key)
	local config = {
		["size-full text-title-small text-align-x-center text-align-y-center"] = true,
		["radius-circle"] = not p1
	}
	
	if p1 and Key and Key ~= "" then
		config[Key] = true
	end
	return config
end

local list = {
	function(p1, Key)
		local config = {
			["size-full text-title-small text-align-x-center text-align-y-center"] = true,
			["radius-circle"] = not p1
		}
		
		if p1 and Key and Key ~= "" then
			config[Key] = true
		end
		return config
	end
}

return function(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ConstantsModule (copy), list (copy), ReactModule (copy), ControlStateModule (copy), StateLayerModeModule (copy), TextModule (copy), ViewModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(25)
	local UseTokensModuleResult = UseTokensModule()
	local EmphasisColor3 = nil
	
	if Frame.isSelected then
		EmphasisColor3 = UseTokensModuleResult.Inverse.Content.Emphasis.Color3
	else
		local NoIsSelectable: boolean = not Frame.isSelectable or not Frame.emphasizeText
		EmphasisColor3 = if NoIsSelectable then UseTokensModuleResult.Color.Content.Muted.Color3 else UseTokensModuleResult.Color.Content.Emphasis.Color3
	end
	local NoIsSelected = not Frame.isSelected
	local NoIsSelectable: boolean = if NoIsSelected then not Frame.isSelectable or not Frame.emphasizeText else NoIsSelected
	local DISABLEDTRANSPARENCY = if NoIsSelectable then ConstantsModule.DISABLED_TRANSPARENCY else 0
	local NoIsSelected1: boolean = Frame.highlight == true and not Frame.isSelected
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Frame.bandRadiusTag or CResult[2] ~= NoIsSelected1 then
		CResultEntry = list[1](NoIsSelected1, Frame.bandRadiusTag)
		CResult[1] = Frame.bandRadiusTag
		CResult[2] = NoIsSelected1
		CResult[3] = CResultEntry
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), ControlStateModule (upval)
		return if Frame.onHoverEnter == nil then nil else function(Hover)
			-- upvalues: ControlStateModule (upval), Frame (upval)
			if Hover == ControlStateModule.Hover then
				Frame.onHoverEnter()
			end
		end
	end, { Frame.onHoverEnter })
	local Contrast = if Frame.isSelected then UseTokensModuleResult.Color.System.Contrast elseif Frame.highlight then UseTokensModuleResult.Color.ActionStandard.Background else nil
	local OnActivated = if Frame.isSelectable then Frame.onActivated else nil
	local UseMemoResult1 = if Frame.isSelectable then UseMemoResult else nil
	local NoIsSelectable1 = not Frame.isSelectable
	local Inverse = if Frame.isSelected then StateLayerModeModule.Inverse else StateLayerModeModule.Default
	local CResultEntry1 = CResult[5]
	
	if CResult[4] ~= Inverse then
		CResultEntry1 = { mode = Inverse }
		CResult[4] = Inverse
		CResult[5] = CResultEntry1
	end
	local TestId = Frame.testId
	local Label = if Frame.isSelectable then Frame.label else ("<s>" .. tostring(Frame.label)) .. "</s>"
	local JsxResult1 = CResult[16]
	
	if CResult[6] ~= Frame.testId or CResult[7] ~= EmphasisColor3 or CResult[8] ~= DISABLEDTRANSPARENCY or CResult[9] ~= CResultEntry or CResult[10] ~= Contrast or CResult[11] ~= OnActivated or CResult[12] ~= UseMemoResult1 or (CResult[13] ~= NoIsSelectable1 or CResult[14] ~= CResultEntry1 or CResult[15] ~= Label) then
		JsxResult1 = ReactCompilerRuntimeModule.jsx(TextModule, {
			backgroundStyle = Contrast,
			onActivated = OnActivated,
			onStateChanged = UseMemoResult1,
			RichText = NoIsSelectable1,
			stateLayer = CResultEntry1,
			tag = CResultEntry,
			testId = TestId,
			Text = Label,
			textStyle = {
				Color3 = EmphasisColor3,
				Transparency = DISABLEDTRANSPARENCY
			}
		})
		CResult[6] = Frame.testId
		CResult[7] = EmphasisColor3
		CResult[8] = DISABLEDTRANSPARENCY
		CResult[9] = CResultEntry
		CResult[10] = Contrast
		CResult[11] = OnActivated
		CResult[12] = UseMemoResult1
		CResult[13] = NoIsSelectable1
		CResult[14] = CResultEntry1
		CResult[15] = Label
		CResult[16] = JsxResult1
	end
	local LayoutOrder = Frame.LayoutOrder
	local Band = nil
	
	if Frame.bandPosition and Frame.bandSize then
		local Background = UseTokensModuleResult.Color.ActionStandard.Background
		local BandPosition = Frame.bandPosition
		local BandSize = Frame.bandSize
		local IsNotBandRadiusTagMatch: boolean = Frame.bandRadiusTag and Frame.bandRadiusTag ~= ""
		local BandRadiusTag = if IsNotBandRadiusTagMatch then Frame.bandRadiusTag else nil
		local CResultEntry2 = CResult[21]
		
		if CResult[17] ~= Frame.bandPosition or CResult[18] ~= Frame.bandSize or (CResult[19] ~= Background or CResult[20] ~= BandRadiusTag) then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				ZIndex = 0,
				backgroundStyle = Background,
				Position = BandPosition,
				Size = BandSize,
				tag = BandRadiusTag
			})
			local BandSize1 = Frame.bandSize
			CResult[17] = Frame.bandPosition
			CResult[18] = BandSize1
			CResult[19] = Background
			CResult[20] = BandRadiusTag
			CResult[21] = CResultEntry2
		end
		Band = CResultEntry2
	else
		Band = nil
	end
	local JsxResult = CResult[25]
	
	if CResult[22] ~= Frame.LayoutOrder or CResult[23] ~= JsxResult1 or CResult[24] ~= Band then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "size-full", LayoutOrder = LayoutOrder }, { Band = Band, Day = JsxResult1 })
		CResult[22] = Frame.LayoutOrder
		CResult[23] = JsxResult1
		CResult[24] = Band
		CResult[25] = JsxResult
	end
	return JsxResult
end