local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ConstantsModule = require(Foundation.Constants)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local FlagsModule = require(Foundation.Utility.Flags)
local DevAssertModule = require(Foundation.Utility.devAssert)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local SheetContextModule = require(script:FindFirstAncestor("Sheet").SheetContext)
local config = { sticky = false, height = UDim.new(1, 0) }
local list = {
	function(p1): UDim2
		return if p1.height == 0 then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0, (math.max(0, p1.height - p1.scrollY)))
	end
}

local function SheetFullBleed(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), SheetContextModule (copy), FlagsModule (copy), DevAssertModule (copy), list (copy), ImageModule (copy), ViewModule (copy), ConstantsModule (copy)
	local WithDefaultsModuleResult1 = nil
	local SetFullBleedHeightFunction = nil
	local HasHeader = nil
	local CResult = ReactCompilerRuntimeModule.c(34)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseContextResult = ReactModule.useContext(SheetContextModule)
	SetFullBleedHeightFunction = UseContextResult.setFullBleedHeight
	local FullBleedHeight = UseContextResult.fullBleedHeight
	local InnerScrollY = UseContextResult.innerScrollY
	HasHeader = UseContextResult.hasHeader
	local TestId = UseContextResult.testId
	assert(SetFullBleedHeightFunction and HasHeader and TestId, "SheetFullBleed must be used within a Sheet")
	local Sticky = WithDefaultsModuleResult.sticky
	local CResultEntry: () -> () = CResult[3]
	local CResultEntry1 = CResult[4]
	
	if CResult[1] ~= Sticky or CResult[2] ~= UseContextResult.hasHeader then
		CResultEntry = function()
			-- upvalues: FlagsModule (upval), DevAssertModule (upval), WithDefaultsModuleResult1 (ref), HasHeader (ref)
			if FlagsModule.FoundationDevOnlyPropAsserts then
				DevAssertModule(not (WithDefaultsModuleResult1.sticky and HasHeader:getValue()), "Sheet.FullBleed with sticky=true is unsupported when used with Sheet.Header")
				
				return
			else
				assert(not (WithDefaultsModuleResult1.sticky and HasHeader:getValue()), "Sheet.FullBleed with sticky=true is unsupported when used with Sheet.Header")
			end
		end
		
		CResultEntry1 = { WithDefaultsModuleResult1.sticky, HasHeader }
		CResult[1] = Sticky
		CResult[2] = UseContextResult.hasHeader
		CResult[3] = CResultEntry
		CResult[4] = CResultEntry1
	end
	ReactModule.useEffect(CResultEntry, CResultEntry1)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: SetFullBleedHeightFunction (ref)
		SetFullBleedHeightFunction(Frame.AbsoluteSize.Y)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: SetFullBleedHeightFunction (ref)
		return function()
			-- upvalues: SetFullBleedHeightFunction (upval)
			SetFullBleedHeightFunction(0)
		end
	end, {})
	local _UDim2 = UDim2.new(1, 0, WithDefaultsModuleResult1.height.Scale, WithDefaultsModuleResult1.height.Offset)
	local Size = nil
	
	if WithDefaultsModuleResult1.sticky then
		Size = _UDim2
	elseif InnerScrollY and FullBleedHeight then
		local CResultEntry3 = CResult[7]
		
		if CResult[5] ~= FullBleedHeight or CResult[6] ~= InnerScrollY then
			local JoinBindingsResult = ReactModule.joinBindings({ scrollY = InnerScrollY, height = FullBleedHeight })
			CResultEntry3 = JoinBindingsResult.map(JoinBindingsResult, list[1])
			CResult[5] = FullBleedHeight
			CResult[6] = InnerScrollY
			CResult[7] = CResultEntry3
		end
		Size = CResultEntry3
	else
		Size = nil
	end
	local Media = WithDefaultsModuleResult1.media
	local MediaStyle = WithDefaultsModuleResult1.mediaStyle
	local BackgroundStyle = WithDefaultsModuleResult1.backgroundStyle
	local AspectRatio = WithDefaultsModuleResult1.aspectRatio
	local RadiusTopLarge = if UseContextResult.hasRadius then "radius-top-large" else nil
	local UseResult1 = if WithDefaultsModuleResult1.sticky then nil else UseResult
	local AspectRatio1 = WithDefaultsModuleResult.aspectRatio
	local BackgroundStyle1 = WithDefaultsModuleResult.backgroundStyle
	local Media1 = WithDefaultsModuleResult.media
	local MediaStyle1 = WithDefaultsModuleResult.mediaStyle
	local CResultEntry2 = CResult[15]
	
	if CResult[8] ~= AspectRatio1 or CResult[9] ~= BackgroundStyle1 or CResult[10] ~= Media1 or CResult[11] ~= MediaStyle1 or CResult[12] ~= _UDim2 or CResult[13] ~= RadiusTopLarge or CResult[14] ~= UseResult1 then
		CResultEntry2 = ReactCompilerRuntimeModule.jsx(ImageModule, {
			ZIndex = 0,
			Image = Media,
			imageStyle = MediaStyle,
			backgroundStyle = BackgroundStyle,
			aspectRatio = AspectRatio,
			tag = RadiusTopLarge,
			onAbsoluteSizeChanged = UseResult1,
			Size = _UDim2
		})
		CResult[8] = AspectRatio1
		CResult[9] = BackgroundStyle1
		CResult[10] = Media1
		CResult[11] = MediaStyle1
		CResult[12] = _UDim2
		CResult[13] = RadiusTopLarge
		CResult[14] = UseResult1
		CResult[15] = CResultEntry2
	end
	local Content = nil
	if WithDefaultsModuleResult1.children then
		local AspectRatio2 = WithDefaultsModuleResult1.aspectRatio
		local Children = WithDefaultsModuleResult1.children
		local AspectRatio3 = WithDefaultsModuleResult.aspectRatio
		local Children1 = WithDefaultsModuleResult.children
		local JsxResult1 = CResult[19]
		
		if CResult[16] ~= AspectRatio3 or CResult[17] ~= Children1 or CResult[18] ~= _UDim2 then
			JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, { ZIndex = 2, aspectRatio = AspectRatio2, Size = _UDim2 }, Children)
			CResult[16] = AspectRatio3
			CResult[17] = Children1
			CResult[18] = _UDim2
			CResult[19] = JsxResult1
		end
		Content = JsxResult1
	else
		Content = nil
	end
	local config1 = CResult[22]
	
	if CResult[20] ~= CResultEntry2 or CResult[21] ~= Content then
		config1 = { Image = CResultEntry2, Content = Content }
		CResult[20] = CResultEntry2
		CResult[21] = Content
		CResult[22] = config1
	end
	local AspectRatio2 = if WithDefaultsModuleResult1.sticky then WithDefaultsModuleResult1.aspectRatio else nil
	local MINLAYOUTORDER = if WithDefaultsModuleResult1.sticky then ConstantsModule.MIN_LAYOUT_ORDER else nil
	local Text = ("" .. tostring(TestId)) .. "--full-bleed"
	local config2 = nil
	
	if not WithDefaultsModuleResult1.sticky and WithDefaultsModuleResult1.aspectRatio then
		local AspectRatio4 = WithDefaultsModuleResult1.aspectRatio
		local AspectRatio5 = WithDefaultsModuleResult.aspectRatio
		local JsxResult2 = CResult[25]
		
		if CResult[23] ~= AspectRatio5 or CResult[24] ~= config1 then
			JsxResult2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				Size = UDim2.new(1, 0, 0, 9999),
				aspectRatio = AspectRatio4
			}, config1)
			CResult[23] = AspectRatio5
			CResult[24] = config1
			CResult[25] = JsxResult2
		end
		config2 = JsxResult2
	else
		config2 = config1
	end
	local JsxResult = CResult[32]
	
	if CResult[26] ~= Ref or CResult[27] ~= AspectRatio2 or (CResult[28] ~= MINLAYOUTORDER or CResult[29] ~= Text or CResult[30] ~= config2 or CResult[31] ~= Size) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ClipsDescendants = true,
			ZIndex = 2,
			Size = Size,
			aspectRatio = AspectRatio2,
			LayoutOrder = MINLAYOUTORDER,
			testId = Text,
			ref = Ref
		}, config2)
		CResult[26] = Ref
		CResult[27] = AspectRatio2
		CResult[28] = MINLAYOUTORDER
		CResult[29] = Text
		CResult[30] = config2
		CResult[31] = Size
		CResult[32] = JsxResult
	end
	if WithDefaultsModuleResult1.sticky then
		return JsxResult
	end
	local CResultEntry4 = CResult[34]
	
	if CResult[33] ~= JsxResult then
		CResultEntry4 = ReactModule.createElement("Folder", nil, JsxResult)
		CResult[33] = JsxResult
		CResult[34] = CResultEntry4
	end
	return CResultEntry4
end

ReactCompilerRuntimeModule.am(SheetFullBleed, true)

return ReactModule.memo(ReactModule.forwardRef(SheetFullBleed))