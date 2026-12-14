local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ConstantsModule = require(Foundation.Constants)
local DashModule = require(Parent.Dash)
local FlagsModule = require(Foundation.Utility.Flags)
local ImageModule = require(Foundation.Components.Image)
local PopoverContextModule = require(script.Parent.Parent.PopoverContext)
local ViewModule = require(Foundation.Components.View)
local IsPointInGuiObjectBoundsModule = require(Foundation.Utility.isPointInGuiObjectBounds)
local UseFloatingModule = require(script.Parent.Parent.useFloating)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local UsePointerPositionModule = require(Foundation.Utility.usePointerPosition)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local RadiusModule = require(Foundation.Enums.Radius)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local ElevationLayerModule = require(Foundation.Enums.ElevationLayer)
local _ = require(Foundation.Components.Types)
local UseElevationModule = require(Foundation.Providers.Elevation.useElevation)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local config = {
	hasArrow = true,
	side = require(Foundation.Enums.PopoverSide).Bottom,
	align = require(Foundation.Enums.PopoverAlign).Center,
	selection = ConstantsModule.MODAL.DISABLE_SELECTION,
	selectionGroup = ConstantsModule.MODAL.TRAP_FOCUS,
	radius = RadiusModule.Medium
}
local config1 = {
	[RadiusModule.Small] = "radius-small",
	[RadiusModule.Medium] = "radius-medium",
	[RadiusModule.Circle] = "radius-circle"
}
local SHADOWIMAGE = ConstantsModule.SHADOW_IMAGE
local SHADOWSIZE = ConstantsModule.SHADOW_SIZE
local StateLayers = {
	function(Entry): UDim2
		local Entry1 = Entry[1]
		local Entry2 = Entry[2]
		local Entry3 = Entry[3]
		
		return UDim2.fromOffset(Entry1.X - Entry2.X * Entry3.X.Offset, Entry1.Y - Entry2.Y * Entry3.Y.Offset)
	end,
	false,
	function(Vector): UDim2
		return UDim2.fromOffset(Vector.X, Vector.Y)
	end,
	function(p1): UDim2
		-- upvalues: SHADOWSIZE (copy)
		return p1 + UDim2.fromOffset(SHADOWSIZE, SHADOWSIZE)
	end,
	function(Entry): UDim2
		-- upvalues: SHADOWSIZE (copy)
		return UDim2.fromOffset(Entry[1].X + SHADOWSIZE / 2 * (if Entry[2].X == 0 then -1 else 1), Entry[1].Y + SHADOWSIZE / 2 * (if Entry[2].Y == 0 then -1 else 1) + 2)
	end,
	false,
	false
}

return ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), PopoverContextModule (copy), UseOverlayModule (copy), UseTokensModule (copy), UseElevationModule (copy), ElevationLayerModule (copy), UsePointerPositionModule (copy), UseFloatingModule (copy), IsPointInGuiObjectBoundsModule (copy), FlagsModule (copy), StateLayers (copy), StateLayerAffordanceModule (copy), ViewModule (copy), config1 (copy), SHADOWSIZE (copy), ImageModule (copy), SHADOWIMAGE (copy), DashModule (copy), ElevationOwnerScope (copy), ReactRobloxModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseContextResult = nil
	local IsInstance = nil
	local UseStateResult = nil
	local Callback = nil
	local UsePointerPositionModuleResult = nil
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(66)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	UseContextResult = ReactModule.useContext(PopoverContextModule)
	IsInstance = typeof(UseContextResult.anchor) == "Instance"
	local HasArrow = if IsInstance then WithDefaultsModuleResult1.hasArrow else false
	local UseOverlayModuleResult = UseOverlayModule()
	local UseTokensModuleResult = UseTokensModule()
	local UseElevationModuleResult = UseElevationModule(ElevationLayerModule.Popover, { stackAboveOwner = true })
	local Size200: number = UseTokensModuleResult.Size.Size_200
	local SizeRatio = Size200 * 1.4142135623730951 / 2
	local BackgroundStyle = WithDefaultsModuleResult1.backgroundStyle or UseTokensModuleResult.Color.Surface.Surface_100
	local UseStateResult2
	UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	Callback = UseStateResult2_1
	UsePointerPositionModuleResult = UsePointerPositionModule(UseStateResult1)
	ReactModule.useImperativeHandle(p2, function()
		-- upvalues: UseStateResult (ref)
		return UseStateResult
	end, { UseStateResult })
	local UseFloatingModuleResult, UseFloatingModuleResult2, UseFloatingModuleResult3, UseFloatingModuleResult4, UseFloatingModuleResult5, UseFloatingModuleResult6 = UseFloatingModule(UseContextResult.isOpen, UseContextResult.anchor, UseStateResult, UseOverlayModuleResult, WithDefaultsModuleResult1.side, WithDefaultsModuleResult1.align, if HasArrow then SizeRatio else 0)
	UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Object)
		-- upvalues: UseRefResult (ref), Callback (ref), WithDefaultsModuleResult1 (ref), UseContextResult (ref), IsInstance (ref), UsePointerPositionModuleResult (ref), IsPointInGuiObjectBoundsModule (upval)
		if UseRefResult.current then
			UseRefResult.current:Disconnect()
		end
		Callback(Object)
		
		if Object ~= nil and WithDefaultsModuleResult1.onPressedOutside then
			UseRefResult.current = Object:GetPropertyChangedSignal("GuiState"):Connect(function()
				-- upvalues: Object (copy), UseContextResult (upval), IsInstance (upval), UsePointerPositionModuleResult (upval), IsPointInGuiObjectBoundsModule (upval), WithDefaultsModuleResult1 (upval)
				if Object.GuiState == Enum.GuiState.Press then
					if UseContextResult.anchor and IsInstance then
						local Anchor = UseContextResult.anchor
						
						if IsPointInGuiObjectBoundsModule(Anchor, (UsePointerPositionModuleResult:getValue())) then return end
						if Anchor.GuiState ~= Enum.GuiState.Idle then return end
					end
					WithDefaultsModuleResult1.onPressedOutside()
				end
			end)
		end
	end, {
		WithDefaultsModuleResult1.onPressedOutside,
		UseContextResult.anchor
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (ref)
		return function()
			-- upvalues: UseRefResult (upval)
			if UseRefResult.current then
				UseRefResult.current:Disconnect()
			end
		end
	end, {})
	local v1 = nil
	
	if FlagsModule.FoundationPopoverContentAnchorFix then
		local CResultEntry = CResult[4]
		
		if CResult[1] ~= UseFloatingModuleResult or CResult[2] ~= UseFloatingModuleResult3 or CResult[3] ~= UseFloatingModuleResult6 then
			local JoinBindingsResult = ReactModule.joinBindings({
				UseFloatingModuleResult,
				UseFloatingModuleResult6,
				UseFloatingModuleResult3
			})
			CResultEntry = JoinBindingsResult.map(JoinBindingsResult, StateLayers[1])
			CResult[1] = UseFloatingModuleResult
			CResult[2] = UseFloatingModuleResult3
			CResult[3] = UseFloatingModuleResult6
			CResult[4] = CResultEntry
		end
		v1 = CResultEntry
	else
		v1 = nil
	end
	local v2 = nil
	if UseContextResult.isOpen then
		local ZIndex = UseElevationModuleResult.zIndex
		local Text = ("" .. tostring(UseContextResult.testId)) .. "--container"
		local CResultEntry = CResult[8]
		
		if CResult[5] ~= ZIndex or CResult[6] ~= UseFloatingModuleResult2 or CResult[7] ~= Text then
			CResultEntry = {
				tag = "size-full",
				ZIndex = ZIndex,
				Visible = UseFloatingModuleResult2,
				testId = Text
			}
			CResult[5] = ZIndex
			CResult[6] = UseFloatingModuleResult2
			CResult[7] = Text
			CResult[8] = CResultEntry
		end
		local Backdrop = nil
		if WithDefaultsModuleResult1.onPressedOutside and UseContextResult.isOpen then
			local StateLayer = StateLayers[2]
			
			if StateLayer == false then
				StateLayer = { affordance = StateLayerAffordanceModule.None }
				StateLayers[2] = StateLayer
			end
			local Text1 = ("" .. tostring(UseContextResult.testId)) .. "--backdrop"
			local CResultEntry4 = CResult[11]
			
			if CResult[9] ~= UseResult or CResult[10] ~= Text1 then
				CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
					ZIndex = 1,
					tag = "position-center-center anchor-center-center",
					stateLayer = StateLayer,
					Size = UDim2.fromScale(2, 2),
					ref = UseResult,
					testId = Text1
				})
				CResult[9] = UseResult
				CResult[10] = Text1
				CResult[11] = CResultEntry4
			end
			Backdrop = CResultEntry4
		else
			Backdrop = nil
		end
		local Shadow = nil
		if FlagsModule.FoundationPopoverOverlayShadow then
			local CResultEntry6 = CResult[24]
			
			if CResult[23] ~= UseFloatingModuleResult then
				CResultEntry6 = UseFloatingModuleResult.map(UseFloatingModuleResult, StateLayers[3])
				CResult[23] = UseFloatingModuleResult
				CResult[24] = CResultEntry6
			end
			local Text2 = "shadow-overlay-300 " .. tostring(config1[WithDefaultsModuleResult1.radius])
			local Text1 = ("" .. tostring(UseContextResult.testId)) .. "--shadow"
			local CResultEntry8 = CResult[30]
			
			if CResult[25] ~= UseFloatingModuleResult3 or CResult[26] ~= UseFloatingModuleResult6 or CResult[27] ~= CResultEntry6 or CResult[28] ~= Text2 or CResult[29] ~= Text1 then
				CResultEntry8 = ReactCompilerRuntimeModule.jsx(ViewModule, {
					ZIndex = 2,
					AnchorPoint = UseFloatingModuleResult6,
					Size = UseFloatingModuleResult3,
					Position = CResultEntry6,
					tag = Text2,
					testId = Text1
				})
				CResult[25] = UseFloatingModuleResult3
				CResult[26] = UseFloatingModuleResult6
				CResult[27] = CResultEntry6
				CResult[28] = Text2
				CResult[29] = Text1
				CResult[30] = CResultEntry8
			end
			Shadow = CResultEntry8
		else
			local CResultEntry7 = CResult[13]
			
			if CResult[12] ~= UseFloatingModuleResult3 then
				CResultEntry7 = UseFloatingModuleResult3.map(UseFloatingModuleResult3, StateLayers[4])
				CResult[12] = UseFloatingModuleResult3
				CResult[13] = CResultEntry7
			end
			local CResultEntry9 = CResult[16]
			
			if CResult[14] ~= UseFloatingModuleResult or CResult[15] ~= UseFloatingModuleResult6 then
				local JoinBindingsResult = ReactModule.joinBindings({ UseFloatingModuleResult, UseFloatingModuleResult6 })
				CResultEntry9 = JoinBindingsResult.map(JoinBindingsResult, StateLayers[5])
				CResult[14] = UseFloatingModuleResult
				CResult[15] = UseFloatingModuleResult6
				CResult[16] = CResultEntry9
			end
			local _Rect = Rect.new(SHADOWSIZE, SHADOWSIZE, SHADOWSIZE + 1, SHADOWSIZE + 1)
			local StateLayer = StateLayers[6]
			
			if StateLayer == false then
				StateLayer = { center = _Rect }
				StateLayers[6] = StateLayer
			end
			local Black20 = UseTokensModuleResult.Color.Extended.Black.Black_20
			local Text3 = ("" .. tostring(UseContextResult.testId)) .. "--shadow"
			local JsxResult = CResult[22]
			
			if CResult[17] ~= Black20 or (CResult[18] ~= UseFloatingModuleResult6 or CResult[19] ~= CResultEntry7 or CResult[20] ~= CResultEntry9 or CResult[21] ~= Text3) then
				JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
					ZIndex = 2,
					AnchorPoint = UseFloatingModuleResult6,
					Image = SHADOWIMAGE,
					Size = CResultEntry7,
					Position = CResultEntry9,
					slice = StateLayer,
					imageStyle = Black20,
					testId = Text3
				})
				CResult[17] = Black20
				CResult[18] = UseFloatingModuleResult6
				CResult[19] = CResultEntry7
				CResult[20] = CResultEntry9
				CResult[21] = Text3
				CResult[22] = JsxResult
			end
			Shadow = JsxResult
		end
		local Arrow = nil
		if HasArrow then
			local _UDim2 = UDim2.fromOffset(Size200, Size200)
			local CResultEntry5 = CResult[32]
			
			if CResult[31] ~= UseFloatingModuleResult4 then
				CResultEntry5 = UseFloatingModuleResult4.map(UseFloatingModuleResult4, StateLayers[3])
				CResult[31] = UseFloatingModuleResult4
				CResult[32] = CResultEntry5
			end
			local Text4 = ("" .. tostring(UseContextResult.testId)) .. "--arrow"
			local JsxResult = CResult[37]
			
			if CResult[33] ~= BackgroundStyle or CResult[34] ~= _UDim2 or CResult[35] ~= CResultEntry5 or CResult[36] ~= Text4 then
				JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
					Rotation = 45,
					ZIndex = 3,
					tag = "anchor-center-center",
					Size = _UDim2,
					Position = CResultEntry5,
					backgroundStyle = BackgroundStyle,
					testId = Text4
				})
				CResult[33] = BackgroundStyle
				CResult[34] = _UDim2
				CResult[35] = CResultEntry5
				CResult[36] = Text4
				CResult[37] = JsxResult
			end
			Arrow = JsxResult
		else
			Arrow = nil
		end
		local ZeroVector = if FlagsModule.FoundationPopoverContentAnchorFix then Vector2.zero else UseFloatingModuleResult6
		local CResultEntry2 = CResult[40]
		local CResultEntry3 = CResult[41]
		
		if CResult[38] ~= UseFloatingModuleResult or CResult[39] ~= v1 then
			if FlagsModule.FoundationPopoverContentAnchorFix then
				CResultEntry3 = v1
			else
				CResultEntry2 = UseFloatingModuleResult.map(UseFloatingModuleResult, StateLayers[3])
				CResultEntry3 = CResultEntry2
			end
			CResult[38] = UseFloatingModuleResult
			CResult[39] = v1
			CResult[40] = CResultEntry2
			CResult[41] = CResultEntry3
		end
		local Selection = WithDefaultsModuleResult1.selection
		local SelectionGroup = WithDefaultsModuleResult1.selectionGroup
		local CResultEntry1 = CResult[43]
		
		if CResult[42] ~= UseFloatingModuleResult5 then
			CResultEntry1 = { MaxSize = UseFloatingModuleResult5 }
			CResult[42] = UseFloatingModuleResult5
			CResult[43] = CResultEntry1
		end
		local StateLayer = StateLayers[7]
		
		if StateLayer == false then
			StateLayer = { affordance = StateLayerAffordanceModule.None }
			StateLayers[7] = StateLayer
		end
		local OnPressedOutside = WithDefaultsModuleResult1.onPressedOutside or WithDefaultsModuleResult1.DO_NOT_USE_hasContentInputSink
		local Noop = if OnPressedOutside then DashModule.noop else nil
		local Text5 = "auto-xy " .. tostring(config1[WithDefaultsModuleResult1.radius])
		local Text2 = ("" .. tostring(UseContextResult.testId)) .. "--content"
		local Selection1 = WithDefaultsModuleResult.selection
		local SelectionGroup1 = WithDefaultsModuleResult.selectionGroup
		local CResultEntry10 = CResult[53]
		
		if CResult[44] ~= Selection1 or CResult[45] ~= SelectionGroup1 or CResult[46] ~= BackgroundStyle or CResult[47] ~= ZeroVector or CResult[48] ~= CResultEntry3 or CResult[49] ~= CResultEntry1 or CResult[50] ~= Noop or CResult[51] ~= Text5 or CResult[52] ~= Text2 then
			CResultEntry10 = {
				ZIndex = 4,
				AnchorPoint = ZeroVector,
				Position = CResultEntry3,
				selection = Selection,
				selectionGroup = SelectionGroup,
				sizeConstraint = CResultEntry1,
				stateLayer = StateLayer,
				onActivated = Noop,
				backgroundStyle = BackgroundStyle,
				tag = Text5,
				ref = UseStateResult2,
				testId = Text2
			}
			CResult[44] = Selection1
			CResult[45] = SelectionGroup1
			CResult[46] = BackgroundStyle
			CResult[47] = ZeroVector
			CResult[48] = CResultEntry3
			CResult[49] = CResultEntry1
			CResult[50] = Noop
			CResult[51] = Text5
			CResult[52] = Text2
			CResult[53] = CResultEntry10
		end
		local CResultEntry11 = CResult[55]
		
		if CResult[54] ~= UseElevationModuleResult then
			CResultEntry11 = { owner = UseElevationModuleResult }
			CResult[54] = UseElevationModuleResult
			CResult[55] = CResultEntry11
		end
		local Children = WithDefaultsModuleResult1.children
		local Children1 = WithDefaultsModuleResult.children
		local CResultEntry12 = CResult[58]
		
		if CResult[56] ~= Children1 or CResult[57] ~= CResultEntry11 then
			CResultEntry12 = ReactModule.createElement(ElevationOwnerScope, CResultEntry11, Children)
			CResult[56] = Children1
			CResult[57] = CResultEntry11
			CResult[58] = CResultEntry12
		end
		local _ = CResult[65]
		local Element1 = CResult[66]
		
		if CResult[59] ~= CResultEntry or CResult[60] ~= Backdrop or CResult[61] ~= Shadow or (CResult[62] ~= Arrow or CResult[63] ~= CResultEntry10 or CResult[64] ~= CResultEntry12) then
			local Element = ReactModule.createElement(ViewModule, CResultEntry10, CResultEntry12)
			Element1 = ReactModule.createElement(ViewModule, CResultEntry, {
				Backdrop = Backdrop,
				Shadow = Shadow,
				Arrow = Arrow,
				Content = Element
			})
			CResult[59] = CResultEntry
			CResult[60] = Backdrop
			CResult[61] = Shadow
			CResult[62] = Arrow
			CResult[63] = CResultEntry10
			CResult[64] = CResultEntry12
			CResult[65] = Element
			CResult[66] = Element1
		end
		v2 = Element1
	else
		v2 = nil
	end
	if UseOverlayModuleResult == nil then
		return v2
	else
		local Packed = table.pack(ReactRobloxModule.createPortal(v2, UseOverlayModuleResult))
		
		return table.unpack(Packed, 1, Packed.n)
	end
end)