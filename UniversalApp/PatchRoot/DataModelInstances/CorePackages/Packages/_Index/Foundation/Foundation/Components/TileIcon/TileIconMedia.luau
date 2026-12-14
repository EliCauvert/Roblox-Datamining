local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.BuilderIcons)
local _ = require(Foundation.Enums.ControlState)
local IconModule = require(Foundation.Components.Icon)
local TileIconIndicatorModule = require(script.Parent.TileIconIndicator)
local ViewModule = require(Foundation.Components.View)
local BlendColorsModule = require(Foundation.Utility.blendColors)
local GetStateLayerStyleModule = require(Foundation.Components.Interactable.getStateLayerStyle)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return ReactModule.memo(function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), BlendColorsModule (copy), GetStateLayerStyleModule (copy), IconModule (copy), TileIconIndicatorModule (copy), ViewModule (copy)
	local UseTokensModuleResult1 = nil
	local Size600 = nil
	local Size1000 = nil
	local Size1200 = nil
	local Callback1 = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(26)
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	Size600 = UseTokensModuleResult1.Size.Size_600
	Size1000 = UseTokensModuleResult1.Size.Size_1000
	Size1200 = UseTokensModuleResult1.Size.Size_1200
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	Callback1 = UseBindingResult2
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback = UseStateResult2
	local Size1200_1 = UseTokensModuleResult.Size.Size_1200
	local CResultEntry: (any) -> () = CResult[2]
	
	if CResult[1] ~= Size1200_1 then
		CResultEntry = function(Frame: Frame)
			-- upvalues: Callback1 (ref), Callback (ref), Size1200 (ref)
			Callback1(Frame.AbsoluteSize.X)
			Callback(Frame.AbsoluteSize.X <= Size1200)
		end
		
		CResult[1] = Size1200_1
		CResult[2] = CResultEntry
	end
	local Shift200 = nil
	if p1.controlState then
		local CResultEntry1 = CResult[5]
		
		if CResult[3] ~= p1.controlState or CResult[4] ~= UseTokensModuleResult then
			local CResultEntry2: (any) -> any = CResult[7]
			
			if CResult[6] ~= UseTokensModuleResult then
				CResultEntry2 = function(p2)
					-- upvalues: BlendColorsModule (upval), UseTokensModuleResult1 (ref), GetStateLayerStyleModule (upval)
					return BlendColorsModule(UseTokensModuleResult1.Color.Shift.Shift_200, GetStateLayerStyleModule(UseTokensModuleResult1, nil, p2))
				end
				
				CResult[6] = UseTokensModuleResult
				CResult[7] = CResultEntry2
			end
			CResultEntry1 = p1.controlState.map(p1.controlState, CResultEntry2)
			CResult[3] = p1.controlState
			CResult[4] = UseTokensModuleResult
			CResult[5] = CResultEntry1
		end
		Shift200 = CResultEntry1
	else
		Shift200 = UseTokensModuleResult1.Color.Shift.Shift_200
	end
	local Text = ("" .. tostring(p1.testId)) .. "--circle"
	local Size1000_1 = UseTokensModuleResult.Size.Size_1000
	local Size600_1 = UseTokensModuleResult.Size.Size_600
	local CResultEntry3 = CResult[10]
	
	if CResult[8] ~= Size1000_1 or CResult[9] ~= Size600_1 then
		CResultEntry3 = UseBindingResult.map(UseBindingResult, function(p2: number): number
			-- upvalues: Size600 (ref), Size1000 (ref)
			return (math.clamp(math.round(p2 * 0.4), Size600, Size1000))
		end)
		CResult[8] = Size1000_1
		CResult[9] = Size600_1
		CResult[10] = CResultEntry3
	end
	local Emphasis = UseTokensModuleResult1.Color.Content.Emphasis
	local Text1 = ("" .. tostring(p1.testId)) .. "--icon"
	local Emphasis1 = UseTokensModuleResult.Color.Content.Emphasis
	local CResultEntry4 = CResult[16]
	
	if CResult[11] ~= p1.icon or CResult[12] ~= p1.iconVariant or CResult[13] ~= Emphasis1 or CResult[14] ~= CResultEntry3 or CResult[15] ~= Text1 then
		CResultEntry4 = ReactCompilerRuntimeModule.jsx(IconModule, {
			name = p1.icon,
			variant = p1.iconVariant,
			size = CResultEntry3,
			style = Emphasis,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			testId = Text1
		})
		local IconVariant = p1.iconVariant
		CResult[11] = p1.icon
		CResult[12] = IconVariant
		CResult[13] = Emphasis1
		CResult[14] = CResultEntry3
		CResult[15] = Text1
		CResult[16] = CResultEntry4
	end
	local Indicator = nil
	if p1.indicator then
		local JsxResult = CResult[20]
		
		if CResult[17] ~= p1.indicator or CResult[18] ~= p1.testId or CResult[19] ~= UseStateResult then
			JsxResult = ReactCompilerRuntimeModule.jsx(TileIconIndicatorModule, {
				indicator = p1.indicator,
				isCompact = UseStateResult,
				testId = p1.testId
			})
			local TestId = p1.testId
			CResult[17] = p1.indicator
			CResult[18] = TestId
			CResult[19] = UseStateResult
			CResult[20] = JsxResult
		end
		Indicator = JsxResult
	else
		Indicator = nil
	end
	local JsxResult = CResult[26]
	
	if CResult[21] ~= CResultEntry or CResult[22] ~= Shift200 or (CResult[23] ~= Text or CResult[24] ~= CResultEntry4 or CResult[25] ~= Indicator) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "size-full-full radius-circle",
			backgroundStyle = Shift200,
			onAbsoluteSizeChanged = CResultEntry,
			testId = Text
		}, { Icon = CResultEntry4, Indicator = Indicator })
		CResult[21] = CResultEntry
		CResult[22] = Shift200
		CResult[23] = Text
		CResult[24] = CResultEntry4
		CResult[25] = Indicator
		CResult[26] = JsxResult
	end
	return JsxResult
end)