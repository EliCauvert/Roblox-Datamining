local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local Sheet = script:FindFirstAncestor("Sheet")
local SheetContextModule = require(Sheet.SheetContext)
local SheetTypeModule = require(Sheet.SheetType)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local ViewModule = require(Foundation.Components.View)
local list = {
	{
		LayoutOrder = 1,
		tag = "row align-y-center items-center gap-small size-full-1400 auto-y margin-left-small padding-y-small padding-right-medium"
	},
	{
		LayoutOrder = 1,
		tag = "row items-center shrink gap-small size-full-0 auto-y"
	}
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), SheetContextModule (copy), SheetTypeModule (copy), ViewModule (copy), list (copy), CloseAffordanceVariantModule (copy), CloseAffordanceModule (copy)
	local UseTokensModuleResult1 = nil
	local SetHasHeaderFunction = nil
	local CResult = ReactCompilerRuntimeModule.c(25)
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseContextResult = ReactModule.useContext(SheetContextModule)
	local InnerScrollY = UseContextResult.innerScrollY
	SetHasHeaderFunction = UseContextResult.setHasHeader
	local CloseSheet = UseContextResult.closeSheet
	local TestId = UseContextResult.testId
	assert(InnerScrollY and SetHasHeaderFunction and CloseSheet and TestId, "SheetHeader must be used within a Sheet")
	local IsSheetTypeMatch = UseContextResult.sheetType == SheetTypeModule.Bottom
	ReactModule.useEffect(function()
		-- upvalues: SetHasHeaderFunction (ref)
		SetHasHeaderFunction(true)
		
		return function()
			-- upvalues: SetHasHeaderFunction (upval)
			SetHasHeaderFunction(false)
		end
	end, {})
	local NoIsSheetTypeMatch = if p1.hasCloseAffordance == nil then not IsSheetTypeMatch else p1.hasCloseAffordance
	local Text = ("" .. tostring(TestId)) .. "--header"
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1.children then
		CResultEntry = ReactModule.createElement(ViewModule, list[2], p1.children)
		CResult[1] = p1.children
		CResult[2] = CResultEntry
	end
	local CloseAffordance = nil
	if NoIsSheetTypeMatch then
		local OverMedia = if UseContextResult.hasFullBleed then CloseAffordanceVariantModule.OverMedia else CloseAffordanceVariantModule.Utility
		local Text1 = ("" .. tostring(TestId)) .. "--header--close-affordance"
		local CResultEntry1 = CResult[8]
		
		if CResult[3] ~= UseContextResult.closeAffordanceRef or CResult[4] ~= CloseSheet or CResult[5] ~= UseContextResult.contentStartRef or CResult[6] ~= OverMedia or CResult[7] ~= Text1 then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
				LayoutOrder = 2,
				onActivated = CloseSheet,
				ref = UseContextResult.closeAffordanceRef,
				NextSelectionDown = UseContextResult.contentStartRef,
				variant = OverMedia,
				testId = Text1
			})
			local ContentStartRef = UseContextResult.contentStartRef
			CResult[3] = UseContextResult.closeAffordanceRef
			CResult[4] = CloseSheet
			CResult[5] = ContentStartRef
			CResult[6] = OverMedia
			CResult[7] = Text1
			CResult[8] = CResultEntry1
		end
		CloseAffordance = CResultEntry1
	else
		CloseAffordance = nil
	end
	local CResultEntry2 = CResult[11]
	
	if CResult[9] ~= CResultEntry or CResult[10] ~= CloseAffordance then
		CResultEntry2 = ReactModule.createElement(ViewModule, list[1], {
			SubContent = CResultEntry,
			CloseAffordance = CloseAffordance
		})
		CResult[9] = CResultEntry
		CResult[10] = CloseAffordance
		CResult[11] = CResultEntry2
	end
	local CResultEntry3 = CResult[14]
	
	if CResult[12] ~= UseTokensModuleResult or CResult[13] ~= InnerScrollY then
		local MapFunction = InnerScrollY.map
		local CResultEntry31: (any) -> any = CResult[16]
		
		if CResult[15] ~= UseTokensModuleResult then
			CResultEntry31 = function(p2)
				-- upvalues: UseTokensModuleResult1 (ref)
				return {
					Color3 = UseTokensModuleResult1.Color.Stroke.Default.Color3,
					Transparency = math.lerp(1, UseTokensModuleResult1.Color.Stroke.Default.Transparency, (math.clamp(p2 / UseTokensModuleResult1.Size.Size_1200, 0, 1)))
				}
			end
			
			CResult[15] = UseTokensModuleResult
			CResult[16] = CResultEntry31
		end
		CResultEntry3 = MapFunction(InnerScrollY, CResultEntry31)
		CResult[12] = UseTokensModuleResult
		CResult[13] = InnerScrollY
		CResult[14] = CResultEntry3
	end
	local Text2 = ("" .. tostring(TestId)) .. "--header--bottom-border"
	local _UDim2 = UDim2.new(1, 0, 0, UseTokensModuleResult1.Stroke.Standard)
	local JsxResult = CResult[20]
	
	if CResult[17] ~= CResultEntry3 or CResult[18] ~= Text2 or CResult[19] ~= _UDim2 then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			backgroundStyle = CResultEntry3,
			testId = Text2,
			Size = _UDim2
		})
		CResult[17] = CResultEntry3
		CResult[18] = Text2
		CResult[19] = _UDim2
		CResult[20] = JsxResult
	end
	local JsxResult1 = CResult[25]
	
	if CResult[21] ~= Ref or CResult[22] ~= Text or CResult[23] ~= CResultEntry2 or CResult[24] ~= JsxResult then
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ZIndex = 2,
			tag = "col size-full-0 auto-y",
			testId = Text,
			ref = Ref
		}, { Content = CResultEntry2, BottomBorder = JsxResult })
		CResult[21] = Ref
		CResult[22] = Text
		CResult[23] = CResultEntry2
		CResult[24] = JsxResult
		CResult[25] = JsxResult1
	end
	return JsxResult1
end))