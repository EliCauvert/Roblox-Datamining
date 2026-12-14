local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local Sheet = script:FindFirstAncestor("Sheet")
local SheetContextModule = require(Sheet.SheetContext)
local SheetTypeModule = require(Sheet.SheetType)
local FlagsModule = require(Foundation.Utility.Flags)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local ViewModule = require(Foundation.Components.View)
local Selections = {
	function(p1): UDim2
		return UDim2.new(0, 0, 1, -math.min(p1.sheetHeightAvailable, p1.actionsHeight))
	end,
	function() end,
	false,
	false
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), SheetContextModule (copy), FlagsModule (copy), SheetTypeModule (copy), Selections (copy), StateLayerAffordanceModule (copy), ViewModule (copy), ReactRobloxModule (copy)
	local UseTokensModuleResult1 = nil
	local SetActionsHeightFunction = nil
	local BottomPadding = nil
	local CResult = ReactCompilerRuntimeModule.c(37)
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseContextResult = ReactModule.useContext(SheetContextModule)
	local SheetHeightAvailable = UseContextResult.sheetHeightAvailable
	local ActionsHeight = UseContextResult.actionsHeight
	SetActionsHeightFunction = UseContextResult.setActionsHeight
	local HasActionsDivider = UseContextResult.hasActionsDivider
	local SafeAreaPadding = UseContextResult.safeAreaPadding
	BottomPadding = UseContextResult.bottomPadding
	local TestId = UseContextResult.testId
	assert(SheetHeightAvailable and ActionsHeight and SetActionsHeightFunction and HasActionsDivider and SafeAreaPadding and BottomPadding and TestId, "SheetActions must be used within a Sheet")
	local InnerSurface = UseContextResult.innerSurface
	
	if FlagsModule.FoundationBottomSheetClearsActionsHeight then
		local CResultEntry: () -> any = CResult[2]
		local CResultEntry1 = CResult[3]
		
		if CResult[1] ~= UseContextResult.setActionsHeight then
			CResultEntry = function()
				-- upvalues: SetActionsHeightFunction (ref)
				return function()
					-- upvalues: SetActionsHeightFunction (upval)
					SetActionsHeightFunction(0)
				end
			end
			
			CResultEntry1 = { SetActionsHeightFunction }
			CResult[1] = UseContextResult.setActionsHeight
			CResult[2] = CResultEntry
			CResult[3] = CResultEntry1
		end
		ReactModule.useLayoutEffect(CResultEntry, CResultEntry1)
	end
	local IsSheetTypeMatch = UseContextResult.sheetType == SheetTypeModule.Bottom
	local CResultEntry2 = CResult[5]
	
	if CResult[4] ~= IsSheetTypeMatch then
		CResultEntry2 = {
			["row gap-small size-full-0 auto-y"] = true,
			["bg-surface-100"] = IsSheetTypeMatch
		}
		CResult[4] = IsSheetTypeMatch
		CResult[5] = CResultEntry2
	end
	local _UDim = UDim.new(0, UseTokensModuleResult1.Margin.Small)
	local _UDim1 = UDim.new(0, UseTokensModuleResult1.Margin.Small)
	local _UDim2 = UDim.new(0, UseTokensModuleResult1.Margin.Small)
	local _UDim3 = UDim.new(0, BottomPadding + UseTokensModuleResult1.Margin.Small)
	local CResultEntry = CResult[10]
	
	if CResult[6] ~= _UDim or CResult[7] ~= _UDim1 or CResult[8] ~= _UDim2 or CResult[9] ~= _UDim3 then
		CResultEntry = {
			top = _UDim,
			left = _UDim1,
			right = _UDim2,
			bottom = _UDim3
		}
		CResult[6] = _UDim
		CResult[7] = _UDim1
		CResult[8] = _UDim2
		CResult[9] = _UDim3
		CResult[10] = CResultEntry
	end
	local DefaultColor3 = UseTokensModuleResult1.Color.Stroke.Default.Color3
	local Transparency = UseTokensModuleResult1.Color.Stroke.Default.Transparency
	local CResultEntry3 = CResult[13]
	
	if CResult[11] ~= UseTokensModuleResult or CResult[12] ~= HasActionsDivider then
		local MapFunction = HasActionsDivider.map
		local CResultEntry4: (any) -> any = CResult[15]
		
		if CResult[14] ~= UseTokensModuleResult then
			CResultEntry4 = function(p2)
				-- upvalues: UseTokensModuleResult1 (ref)
				return if p2 then UseTokensModuleResult1.Stroke.Standard else 0
			end
			
			CResult[14] = UseTokensModuleResult
			CResult[15] = CResultEntry4
		end
		CResultEntry3 = MapFunction(HasActionsDivider, CResultEntry4)
		CResult[11] = UseTokensModuleResult
		CResult[12] = HasActionsDivider
		CResult[13] = CResultEntry3
	end
	local DefaultColor3_1 = UseTokensModuleResult.Color.Stroke.Default.Color3
	local Transparency1 = UseTokensModuleResult.Color.Stroke.Default.Transparency
	local Stroke = CResult[19]
	
	if CResult[16] ~= DefaultColor3_1 or CResult[17] ~= Transparency1 or CResult[18] ~= CResultEntry3 then
		Stroke = {
			Color = DefaultColor3,
			Transparency = Transparency,
			Thickness = CResultEntry3
		}
		CResult[16] = DefaultColor3_1
		CResult[17] = Transparency1
		CResult[18] = CResultEntry3
		CResult[19] = Stroke
	end
	local OnAbsoluteSizeChanged = nil
	if IsSheetTypeMatch then
		local CResultEntry5: (any) -> () = CResult[22]
		
		if CResult[20] ~= UseContextResult.bottomPadding or CResult[21] ~= UseContextResult.setActionsHeight then
			CResultEntry5 = function(Frame)
				-- upvalues: SetActionsHeightFunction (ref), BottomPadding (ref)
				SetActionsHeightFunction(Frame.AbsoluteSize.Y - BottomPadding)
			end
			
			local SetActionsHeight = UseContextResult.setActionsHeight
			CResult[20] = UseContextResult.bottomPadding
			CResult[21] = SetActionsHeight
			CResult[22] = CResultEntry5
		end
		OnAbsoluteSizeChanged = CResultEntry5
	else
		OnAbsoluteSizeChanged = nil
	end
	local Text = ("" .. tostring(TestId)) .. "--actions"
	local Position = nil
	
	if IsSheetTypeMatch then
		local MapResult = CResult[25]
		
		if CResult[23] ~= ActionsHeight or CResult[24] ~= SheetHeightAvailable then
			local JoinBindingsResult = ReactModule.joinBindings({
				sheetHeightAvailable = SheetHeightAvailable,
				actionsHeight = ActionsHeight
			})
			MapResult = JoinBindingsResult.map(JoinBindingsResult, Selections[1])
			CResult[23] = ActionsHeight
			CResult[24] = SheetHeightAvailable
			CResult[25] = MapResult
		end
		Position = MapResult
	else
		Position = nil
	end
	local Selection = Selections[2]
	local Selection1 = Selections[3]
	local Selection2 = Selections[4]
	
	if Selection1 == false then
		Selection1 = { Selectable = false }
		Selection2 = { affordance = StateLayerAffordanceModule.None }
		Selections[3] = Selection1
		Selections[4] = Selection2
	end
	local JsxResult = CResult[34]
	
	if CResult[26] ~= p1.children or CResult[27] ~= Ref or (CResult[28] ~= CResultEntry2 or CResult[29] ~= CResultEntry or CResult[30] ~= Stroke or CResult[31] ~= OnAbsoluteSizeChanged or CResult[32] ~= Text or CResult[33] ~= Position) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ZIndex = 1,
			LayoutOrder = 3,
			tag = CResultEntry2,
			padding = CResultEntry,
			stroke = Stroke,
			onAbsoluteSizeChanged = OnAbsoluteSizeChanged,
			testId = Text,
			Position = Position,
			ref = Ref,
			onActivated = Selection,
			selection = Selection1,
			stateLayer = Selection2
		}, p1.children)
		CResult[26] = p1.children
		CResult[27] = Ref
		CResult[28] = CResultEntry2
		CResult[29] = CResultEntry
		CResult[30] = Stroke
		CResult[31] = OnAbsoluteSizeChanged
		CResult[32] = Text
		CResult[33] = Position
		CResult[34] = JsxResult
	end
	if not IsSheetTypeMatch then
		return JsxResult
	end
	local Portal1 = nil
	if InnerSurface then
		local Portal = CResult[37]
		
		if CResult[35] ~= InnerSurface or CResult[36] ~= JsxResult then
			Portal = ReactRobloxModule.createPortal(JsxResult, InnerSurface)
			CResult[35] = InnerSurface
			CResult[36] = JsxResult
			CResult[37] = Portal
		end
		Portal1 = Portal
	else
		Portal1 = InnerSurface
	end
	return Portal1
end))