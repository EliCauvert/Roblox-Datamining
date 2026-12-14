local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local UserInputService = require(Foundation.Utility.Wrappers).Services.UserInputService
local FlagsModule = require(Foundation.Utility.Flags)
local ConstantsModule = require(Foundation.Constants)
local LoggerModule = require(Foundation.Utility.Logger)
local PopoverContextModule = require(Foundation.Components.Popover.PopoverContext)
local RadiusModule = require(Foundation.Enums.Radius)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local PopoverModule = require(Foundation.Components.Popover)
local config = {
	hasArrow = true,
	testId = "--foundation-tooltip",
	align = require(Foundation.Enums.PopoverAlign).Start,
	side = require(Foundation.Enums.PopoverSide).Right
}

local function AnchorWrapper(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), PopoverContextModule (copy), LoggerModule (copy), PopoverModule (copy), WithCommonPropsModule (copy)
	local UseContextResult = nil
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(2)
	UseContextResult = ReactModule.useContext(PopoverContextModule)
	UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (ref), LoggerModule (upval), UseRefResult (ref), p1 (copy)
		if UseContextResult.anchor ~= nil then
			if typeof(UseContextResult.anchor) ~= "Instance" then
				LoggerModule:warning("MeasurableRef cannot be an anchor for the tooltip")
				
				return
			end
			UseRefResult.current = UseContextResult.anchor:GetPropertyChangedSignal("GuiState"):Connect(function()
				-- upvalues: p1 (upval), UseContextResult (upval)
				p1.onHover(UseContextResult.anchor.GuiState == Enum.GuiState.Hover)
			end)
		end
		return function()
			-- upvalues: UseRefResult (upval)
			if UseRefResult.current ~= nil then
				UseRefResult.current:Disconnect()
			end
		end
	end, { UseContextResult.anchor, p1.onHover })
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1 then
		CResultEntry = ReactModule.createElement(PopoverModule.Anchor, WithCommonPropsModule(p1, {}), p1.children)
		CResult[1] = p1
		CResult[2] = CResultEntry
	end
	return CResultEntry
end

ReactCompilerRuntimeModule.am(AnchorWrapper, true)
local list = {
	{ ["col gap-xsmall auto-xy"] = true },
	{
		LayoutOrder = 1,
		tag = "row flex-between gap-small size-full-0 auto-y"
	}
}

return ReactModule.memo(function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), UseTokensModule (copy), UseScaledValueModule (copy), ConstantsModule (copy), UserInputService (copy), AnchorWrapper (copy), WithCommonPropsModule (copy), FlagsModule (copy), RadiusModule (copy), list (copy), TextModule (copy), ViewModule (copy), PopoverModule (copy)
	local WithDefaultsModuleResult1 = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(55)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback = UseStateResult2
	local UseTokensModuleResult = UseTokensModule()
	local IsNotTextMatch: boolean = WithDefaultsModuleResult1.text ~= nil and WithDefaultsModuleResult1.text ~= ""
	local UseScaledValueModuleResult = UseScaledValueModule(ConstantsModule.TOOLTIP_MAX_WIDTH)
	local Padding = nil
	
	if IsNotTextMatch then
		local _UDim = UDim.new(0, UseTokensModuleResult.Size.Size_150)
		local _UDim1 = UDim.new(0, UseTokensModuleResult.Size.Size_200)
		local _UDim2 = UDim.new(0, UseTokensModuleResult.Size.Size_200)
		local _UDim3 = UDim.new(0, UseTokensModuleResult.Size.Size_200)
		local CResultEntry = CResult[10]
		
		if CResult[6] ~= _UDim or CResult[7] ~= _UDim1 or CResult[8] ~= _UDim2 or CResult[9] ~= _UDim3 then
			CResultEntry = {
				top = _UDim,
				bottom = _UDim1,
				left = _UDim2,
				right = _UDim3
			}
			CResult[6] = _UDim
			CResult[7] = _UDim1
			CResult[8] = _UDim2
			CResult[9] = _UDim3
			CResult[10] = CResultEntry
		end
		Padding = CResultEntry
	else
		local _UDim4 = UDim.new(0, UseTokensModuleResult.Size.Size_100)
		local _UDim5 = UDim.new(0, UseTokensModuleResult.Size.Size_150)
		local _UDim6 = UDim.new(0, UseTokensModuleResult.Size.Size_150)
		local _UDim7 = UDim.new(0, UseTokensModuleResult.Size.Size_150)
		local CResultEntry1 = CResult[5]
		
		if CResult[1] ~= _UDim4 or CResult[2] ~= _UDim5 or CResult[3] ~= _UDim6 or CResult[4] ~= _UDim7 then
			CResultEntry1 = {
				top = _UDim4,
				bottom = _UDim5,
				left = _UDim6,
				right = _UDim7
			}
			CResult[1] = _UDim4
			CResult[2] = _UDim5
			CResult[3] = _UDim6
			CResult[4] = _UDim7
			CResult[5] = CResultEntry1
		end
		Padding = CResultEntry1
	end
	local UseMemoResult = ReactModule.useMemo(function(): string?
		-- upvalues: WithDefaultsModuleResult1 (ref), UserInputService (upval)
		if WithDefaultsModuleResult1.shortcut == nil then
			return nil
		end
		local Text = ""
		
		for i, value in WithDefaultsModuleResult1.shortcut do
			local StringForKeyCode = UserInputService:GetStringForKeyCode(value)
			
			if StringForKeyCode == nil or StringForKeyCode == "" then
				StringForKeyCode = value.Name
			end
			if i > 1 then
				Text ..= " + "
			end
			Text ..= StringForKeyCode
		end
		return Text
	end, { WithDefaultsModuleResult1.shortcut })
	local TestId = WithDefaultsModuleResult1.testId
	local TestId1 = WithDefaultsModuleResult.testId
	local CResultEntry = CResult[13]
	
	if CResult[11] ~= TestId1 or CResult[12] ~= UseStateResult then
		CResultEntry = { isOpen = UseStateResult, testId = TestId }
		CResult[11] = TestId1
		CResult[12] = UseStateResult
		CResult[13] = CResultEntry
	end
	local CResultEntry2 = CResult[15]
	
	if CResult[14] ~= WithDefaultsModuleResult then
		CResultEntry2 = ReactModule.createElement(AnchorWrapper, WithCommonPropsModule(WithDefaultsModuleResult1, { onHover = Callback }), WithDefaultsModuleResult1.children)
		CResult[14] = WithDefaultsModuleResult
		CResult[15] = CResultEntry2
	end
	local HasArrow = WithDefaultsModuleResult1.hasArrow
	local Align = WithDefaultsModuleResult1.align
	local Side = WithDefaultsModuleResult1.side
	local Size200 = UseTokensModuleResult.Size.Size_200
	local Side1 = WithDefaultsModuleResult.side
	local CResultEntry3 = CResult[18]
	
	if CResult[16] ~= Side1 or CResult[17] ~= Size200 then
		CResultEntry3 = { position = Side, offset = Size200 }
		CResult[16] = Side1
		CResult[17] = Size200
		CResult[18] = CResultEntry3
	end
	local Surface0 = UseTokensModuleResult.Inverse.Surface.Surface_0
	local OnPressedOutside = nil
	
	if FlagsModule.FoundationTooltipPressedOutside then
		local CResultEntry4: () -> () = CResult[20]
		
		if CResult[19] ~= true then
			CResultEntry4 = function()
				-- upvalues: Callback (ref)
				Callback(false)
			end
			
			CResult[19] = true
			CResult[20] = CResultEntry4
		end
		OnPressedOutside = CResultEntry4
	else
		OnPressedOutside = nil
	end
	local Align1 = WithDefaultsModuleResult.align
	local HasArrow1 = WithDefaultsModuleResult.hasArrow
	local CResultEntry5 = CResult[26]
	
	if CResult[21] ~= Align1 or CResult[22] ~= HasArrow1 or CResult[23] ~= Surface0 or CResult[24] ~= CResultEntry3 or CResult[25] ~= OnPressedOutside then
		CResultEntry5 = {
			selectionGroup = false,
			hasArrow = HasArrow,
			align = Align,
			side = CResultEntry3,
			radius = RadiusModule.Small,
			backgroundStyle = Surface0,
			onPressedOutside = OnPressedOutside
		}
		CResult[21] = Align1
		CResult[22] = HasArrow1
		CResult[23] = Surface0
		CResult[24] = CResultEntry3
		CResult[25] = OnPressedOutside
		CResult[26] = CResultEntry5
	end
	local _Vector2 = Vector2.new(UseScaledValueModuleResult, 1e999)
	local CResultEntry6 = CResult[29]
	
	if CResult[27] ~= Padding or CResult[28] ~= _Vector2 then
		CResultEntry6 = {
			tag = list[1],
			padding = Padding,
			sizeConstraint = { MaxSize = _Vector2 }
		}
		CResult[27] = Padding
		CResult[28] = _Vector2
		CResult[29] = CResultEntry6
	end
	local Header = nil
	if WithDefaultsModuleResult1.title ~= "" or WithDefaultsModuleResult1.shortcut then
		local Title1 = nil
		if WithDefaultsModuleResult1.title == "" then
			Title1 = nil
		else
			local Title = WithDefaultsModuleResult1.title
			local CResultEntry7 = CResult[31]
			
			if CResult[30] ~= IsNotTextMatch then
				CResultEntry7 = {
					["shrink auto-xy text-truncate-end content-inverse-emphasis"] = true,
					["text-caption-medium"] = IsNotTextMatch,
					["text-body-small"] = not IsNotTextMatch
				}
				CResult[30] = IsNotTextMatch
				CResult[31] = CResultEntry7
			end
			local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--title"
			local Title2 = WithDefaultsModuleResult.title
			local CResultEntry8 = CResult[35]
			
			if CResult[32] ~= Title2 or CResult[33] ~= CResultEntry7 or CResult[34] ~= Text then
				CResultEntry8 = ReactCompilerRuntimeModule.jsx(TextModule, {
					LayoutOrder = 1,
					Text = Title,
					tag = CResultEntry7,
					testId = Text
				})
				CResult[32] = Title2
				CResult[33] = CResultEntry7
				CResult[34] = Text
				CResult[35] = CResultEntry8
			end
			Title1 = CResultEntry8
		end
		local Shortcut = nil
		if WithDefaultsModuleResult1.shortcut then
			local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--shortcut"
			local JsxResult = CResult[38]
			
			if CResult[36] ~= UseMemoResult or CResult[37] ~= Text then
				JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
					LayoutOrder = 2,
					tag = "auto-xy text-body-small content-inverse-muted",
					Text = UseMemoResult,
					testId = Text
				})
				CResult[36] = UseMemoResult
				CResult[37] = Text
				CResult[38] = JsxResult
			end
			Shortcut = JsxResult
		else
			Shortcut = nil
		end
		local Element = CResult[41]
		
		if CResult[39] ~= Title1 or CResult[40] ~= Shortcut then
			Element = ReactModule.createElement(ViewModule, list[2], { Title = Title1, Shortcut = Shortcut })
			CResult[39] = Title1
			CResult[40] = Shortcut
			CResult[41] = Element
		end
		Header = Element
	else
		Header = nil
	end
	local Text3 = nil
	if WithDefaultsModuleResult1.text and WithDefaultsModuleResult1.text ~= "" then
		local Text = WithDefaultsModuleResult1.text
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--text"
		local Text2 = WithDefaultsModuleResult.text
		local CResultEntry9 = CResult[44]
		
		if CResult[42] ~= Text2 or CResult[43] ~= Text1 then
			CResultEntry9 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				tag = "auto-xy text-body-small text-wrap text-align-x-left content-inverse-default",
				Text = Text,
				testId = Text1
			})
			CResult[42] = Text2
			CResult[43] = Text1
			CResult[44] = CResultEntry9
		end
		Text3 = CResultEntry9
	else
		Text3 = nil
	end
	local CResultEntry10 = CResult[48]
	
	if CResult[45] ~= CResultEntry6 or CResult[46] ~= Header or CResult[47] ~= Text3 then
		CResultEntry10 = ReactModule.createElement(ViewModule, CResultEntry6, { Header = Header, Text = Text3 })
		CResult[45] = CResultEntry6
		CResult[46] = Header
		CResult[47] = Text3
		CResult[48] = CResultEntry10
	end
	local CResultEntry11 = CResult[51]
	
	if CResult[49] ~= CResultEntry5 or CResult[50] ~= CResultEntry10 then
		CResultEntry11 = ReactModule.createElement(PopoverModule.Content, CResultEntry5, CResultEntry10)
		CResult[49] = CResultEntry5
		CResult[50] = CResultEntry10
		CResult[51] = CResultEntry11
	end
	local CResultEntry12 = CResult[55]
	
	if CResult[52] ~= CResultEntry or CResult[53] ~= CResultEntry2 or CResult[54] ~= CResultEntry11 then
		CResultEntry12 = ReactModule.createElement(PopoverModule.Root, CResultEntry, { Anchor = CResultEntry2, Content = CResultEntry11 })
		CResult[52] = CResultEntry
		CResult[53] = CResultEntry2
		CResult[54] = CResultEntry11
		CResult[55] = CResultEntry12
	end
	return CResultEntry12
end)