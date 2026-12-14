local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local StateLayerModeModule = require(Foundation.Enums.StateLayerMode)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return ReactModule.memo(ReactModule.forwardRef(function(Frame: Frame, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactOtterModule (copy), ReactModule (copy), StateLayerModeModule (copy), ViewModule (copy)
	local Contrast1 = nil
	local Transparency = nil
	local Callback1 = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(25)
	local UseTokensModuleResult = UseTokensModule()
	local Contrast = UseTokensModuleResult.Color.System.Contrast
	Contrast1 = Contrast
	Transparency = if Frame.isActive then Contrast1.Transparency or 0 else 0.78
	local _UDim = UDim.new(0, UseTokensModuleResult.Radius.Circle)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(Frame.scale)
	Callback1 = UseAnimatedBindingResult2
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = ReactOtterModule.useAnimatedBinding(Transparency)
	Callback = UseAnimatedBindingResult2_1
	ReactModule.useEffect(function()
		-- upvalues: Callback1 (ref), ReactOtterModule (upval), Frame (copy)
		Callback1(ReactOtterModule.ease(Frame.scale, Frame.scaleEaseConfig))
	end, { Frame.scale, Frame.scaleEaseConfig })
	local CResultEntry = CResult[6]
	
	if CResult[1] ~= Frame.NextSelectionDown or CResult[2] ~= Frame.NextSelectionLeft or CResult[3] ~= Frame.NextSelectionRight or CResult[4] ~= Frame.NextSelectionUp or CResult[5] ~= Frame.Selectable then
		CResultEntry = {
			Selectable = Frame.Selectable,
			NextSelectionUp = Frame.NextSelectionUp,
			NextSelectionDown = Frame.NextSelectionDown,
			NextSelectionLeft = Frame.NextSelectionLeft,
			NextSelectionRight = Frame.NextSelectionRight
		}
		local NextSelectionLeft = Frame.NextSelectionLeft
		local NextSelectionRight = Frame.NextSelectionRight
		local NextSelectionUp = Frame.NextSelectionUp
		local Selectable = Frame.Selectable
		CResult[1] = Frame.NextSelectionDown
		CResult[2] = NextSelectionLeft
		CResult[3] = NextSelectionRight
		CResult[4] = NextSelectionUp
		CResult[5] = Selectable
		CResult[6] = CResultEntry
	end
	local CResultEntry1: () -> () = CResult[10]
	
	if CResult[7] ~= Frame.isActive or CResult[8] ~= Frame.onActivated or CResult[9] ~= Frame.page then
		CResultEntry1 = function()
			-- upvalues: Frame (copy)
			if Frame.onActivated ~= nil and not Frame.isActive then
				Frame.onActivated(Frame.page)
			end
		end
		
		local OnActivated = Frame.onActivated
		local Page = Frame.page
		CResult[7] = Frame.isActive
		CResult[8] = OnActivated
		CResult[9] = Page
		CResult[10] = CResultEntry1
	end
	local CResultEntry2 = CResult[12]
	
	if CResult[11] ~= Frame.isActive then
		CResultEntry2 = {
			mode = if Frame.isActive then StateLayerModeModule.Inverse else StateLayerModeModule.Default
		}
		CResult[11] = Frame.isActive
		CResult[12] = CResultEntry2
	end
	ReactModule.useEffect(function()
		-- upvalues: Callback (ref), ReactOtterModule (upval), Transparency (ref), Frame (copy)
		Callback(ReactOtterModule.ease(Transparency, Frame.colorEaseConfig))
	end, { Transparency, Frame.colorEaseConfig })
	local LayoutOrder = Frame.LayoutOrder
	local _UDim2 = UDim2.fromOffset(Frame.maxSize, Frame.maxSize)
	local MapFunction = UseAnimatedBindingResult1.map
	local CResultEntry3: (any) -> any = CResult[14]
	
	if CResult[13] ~= Contrast then
		CResultEntry3 = function(Transparency)
			-- upvalues: Contrast1 (ref)
			return { Color3 = Contrast1.Color3, Transparency = Transparency }
		end
		
		CResult[13] = Contrast
		CResult[14] = CResultEntry3
	end
	local MapResult = MapFunction(UseAnimatedBindingResult1, CResultEntry3)
	local CResultEntry4 = if Frame.onActivated then CResultEntry1 else nil
	local TestId = Frame.testId
	local JsxResult = CResult[25]
	
	if CResult[15] ~= Frame.LayoutOrder or CResult[16] ~= Frame.testId or CResult[17] ~= Ref or CResult[18] ~= _UDim or CResult[19] ~= UseAnimatedBindingResult or CResult[20] ~= CResultEntry or CResult[21] ~= CResultEntry2 or CResult[22] ~= _UDim2 or CResult[23] ~= MapResult or CResult[24] ~= CResultEntry4 then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = LayoutOrder,
			Size = _UDim2,
			backgroundStyle = MapResult,
			cornerRadius = _UDim,
			onActivated = CResultEntry4,
			selection = CResultEntry,
			stateLayer = CResultEntry2,
			ref = Ref,
			testId = TestId,
			scale = UseAnimatedBindingResult
		})
		local TestId1 = Frame.testId
		CResult[15] = Frame.LayoutOrder
		CResult[16] = TestId1
		CResult[17] = Ref
		CResult[18] = _UDim
		CResult[19] = UseAnimatedBindingResult
		CResult[20] = CResultEntry
		CResult[21] = CResultEntry2
		CResult[22] = _UDim2
		CResult[23] = MapResult
		CResult[24] = CResultEntry4
		CResult[25] = JsxResult
	end
	return JsxResult
end))