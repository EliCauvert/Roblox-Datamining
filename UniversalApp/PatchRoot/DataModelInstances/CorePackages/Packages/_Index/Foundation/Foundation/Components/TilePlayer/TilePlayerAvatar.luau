local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local AvatarModule = require(Foundation.Components.Avatar)
local AvatarSizeModule = require(Foundation.Enums.AvatarSize)
local _ = require(Foundation.Enums.ControlState)
local _ = require(Foundation.Components.Types)
local UserPresenceModule = require(Foundation.Enums.UserPresence)
local ViewModule = require(Foundation.Components.View)
local GetStateLayerStyleModule = require(Foundation.Components.Interactable.getStateLayerStyle)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return ReactModule.memo(function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), UserPresenceModule (copy), ViewModule (copy), AvatarModule (copy), AvatarSizeModule (copy), GetStateLayerStyleModule (copy)
	local UseTokensModuleResult1 = nil
	local UseBindingResult = nil
	local UseBindingResult2 = nil
	local UseBindingResult1 = nil
	local UseBindingResult2_1 = nil
	local XOffset = nil
	local CResult = ReactCompilerRuntimeModule.c(46)
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local Size2400: number = UseTokensModuleResult1.Size.Size_2400
	UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), UseBindingResult (ref), UseBindingResult1 (ref)
		return ReactModule.joinBindings({ UseBindingResult, UseBindingResult1 }):map(function(Entry)
			return Entry[1] / Entry[2]
		end)
	end, {})
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (ref)
		UseBindingResult2(Frame.AbsoluteSize.X)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseBindingResult2_1 (ref)
		if Frame.AbsoluteSize.X > 0 then
			UseBindingResult2_1(Frame.AbsoluteSize.X / 100)
		end
	end, {})
	local NewThicker = if p1.userPresence == UserPresenceModule.InExperience then UseTokensModuleResult1.Stroke.Thicker + UseTokensModuleResult1.Stroke.Standard else 0
	local ScaledNewThicker = NewThicker * 2
	local Size2400_1 = UseTokensModuleResult.Size.Size_2400
	local CResultEntry = nil
	local CResultEntry4 = nil
	local ViewModule1 = nil
	local CResultEntry2 = nil
	local CResultEntry3 = nil
	local CResultEntry5 = nil
	
	if CResult[1] == Size2400_1 and CResult[2] == UseMemoResult and CResult[3] == UseResult and CResult[4] == UseResult1 and CResult[5] == NewThicker and CResult[6] == ScaledNewThicker then
		ViewModule1 = CResult[7]
		CResultEntry = CResult[8]
		CResultEntry2 = CResult[9]
		CResultEntry3 = CResult[10]
		CResultEntry4 = CResult[11]
		CResultEntry5 = CResult[12]
	else
		local NewSize = Size2400 + ScaledNewThicker
		XOffset = NewSize
		ViewModule1 = ViewModule
		CResultEntry = CResult[14]
		
		if CResult[13] ~= UseResult then
			CResultEntry = {
				Size = UDim2.fromScale(1, 1),
				onAbsoluteSizeChanged = UseResult
			}
			CResult[13] = UseResult
			CResult[14] = CResultEntry
		end
		CResultEntry2 = CResult[16]
		
		if CResult[15] ~= UseResult1 then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				Size = UDim2.fromOffset(100, 0),
				onAbsoluteSizeChanged = UseResult1
			})
			CResult[15] = UseResult1
			CResult[16] = CResultEntry2
		end
		CResultEntry3 = ViewModule
		local _UDim2 = UDim2.fromOffset(XOffset, XOffset)
		local _UDim = UDim.new(0, NewThicker)
		CResultEntry4 = CResult[19]
		
		if CResult[17] ~= _UDim2 or CResult[18] ~= _UDim then
			CResultEntry4 = { Size = _UDim2, padding = _UDim }
			CResult[17] = _UDim2
			CResult[18] = _UDim
			CResult[19] = CResultEntry4
		end
		local CResultEntry6: (any) -> any = CResult[21]
		
		if CResult[20] ~= NewSize then
			CResultEntry6 = function(p2)
				-- upvalues: XOffset (ref)
				return p2 / XOffset
			end
			
			CResult[20] = NewSize
			CResult[21] = CResultEntry6
		end
		CResultEntry5 = ReactCompilerRuntimeModule.el("UIScale", { Scale = UseMemoResult.map(UseMemoResult, CResultEntry6) }, nil, ReactCompilerRuntimeModule.PK)
		CResult[1] = Size2400_1
		CResult[2] = UseMemoResult
		CResult[3] = UseResult
		CResult[4] = UseResult1
		CResult[5] = NewThicker
		CResult[6] = ScaledNewThicker
		CResult[7] = ViewModule1
		CResult[8] = CResultEntry
		CResult[9] = CResultEntry2
		CResult[10] = CResultEntry3
		CResult[11] = CResultEntry4
		CResult[12] = CResultEntry5
	end
	local BackgroundStyle = p1.backgroundStyle or UseTokensModuleResult1.Color.Shift.Shift_200
	local Text = ("" .. tostring(p1.testId)) .. "--avatar"
	local JsxResult = CResult[27]
	
	if CResult[22] ~= p1.includeProfileFrame or CResult[23] ~= p1.userId or (CResult[24] ~= p1.userPresence or CResult[25] ~= BackgroundStyle or CResult[26] ~= Text) then
		JsxResult = ReactCompilerRuntimeModule.jsx(AvatarModule, {
			userId = p1.userId,
			userPresence = p1.userPresence,
			includeProfileFrame = p1.includeProfileFrame,
			size = AvatarSizeModule.Pictogram,
			backgroundStyle = BackgroundStyle,
			testId = Text
		})
		local UserId = p1.userId
		local UserPresence = p1.userPresence
		CResult[22] = p1.includeProfileFrame
		CResult[23] = UserId
		CResult[24] = UserPresence
		CResult[25] = BackgroundStyle
		CResult[26] = Text
		CResult[27] = JsxResult
	end
	local Element1 = CResult[32]
	
	if CResult[28] ~= CResultEntry3 or (CResult[29] ~= CResultEntry4 or CResult[30] ~= CResultEntry5 or CResult[31] ~= JsxResult) then
		Element1 = ReactModule.createElement(CResultEntry3, CResultEntry4, { Scale = CResultEntry5, Avatar = JsxResult })
		CResult[28] = CResultEntry3
		CResult[29] = CResultEntry4
		CResult[30] = CResultEntry5
		CResult[31] = JsxResult
		CResult[32] = Element1
	end
	local StateLayer = nil
	if p1.controlState then
		local MapResult = CResult[35]
		
		if CResult[33] ~= p1.controlState or CResult[34] ~= UseTokensModuleResult then
			local CResultEntry1: (any) -> any = CResult[37]
			
			if CResult[36] ~= UseTokensModuleResult then
				CResultEntry1 = function(p2)
					-- upvalues: GetStateLayerStyleModule (upval), UseTokensModuleResult1 (ref)
					return GetStateLayerStyleModule(UseTokensModuleResult1, nil, p2)
				end
				
				CResult[36] = UseTokensModuleResult
				CResult[37] = CResultEntry1
			end
			MapResult = p1.controlState.map(p1.controlState, CResultEntry1)
			CResult[33] = p1.controlState
			CResult[34] = UseTokensModuleResult
			CResult[35] = MapResult
		end
		local Text1 = ("" .. tostring(p1.testId)) .. "--state-layer"
		local CResultEntry1 = CResult[40]
		
		if CResult[38] ~= MapResult or CResult[39] ~= Text1 then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "size-full-full radius-circle",
				ZIndex = 2,
				backgroundStyle = MapResult,
				testId = Text1
			})
			CResult[38] = MapResult
			CResult[39] = Text1
			CResult[40] = CResultEntry1
		end
		StateLayer = CResultEntry1
	else
		StateLayer = nil
	end
	local Element = CResult[46]
	
	if CResult[41] ~= ViewModule1 or CResult[42] ~= CResultEntry or (CResult[43] ~= CResultEntry2 or CResult[44] ~= Element1 or CResult[45] ~= StateLayer) then
		Element = ReactModule.createElement(ViewModule1, CResultEntry, {
			Reference = CResultEntry2,
			AvatarContainer = Element1,
			StateLayer = StateLayer
		})
		CResult[41] = ViewModule1
		CResult[42] = CResultEntry
		CResult[43] = CResultEntry2
		CResult[44] = Element1
		CResult[45] = StateLayer
		CResult[46] = Element
	end
	return Element
end)