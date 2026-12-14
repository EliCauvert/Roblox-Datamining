local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local AvatarIconModule = require(Foundation.Components.AvatarIcon)
local AvatarIconSizeModule = require(Foundation.Enums.AvatarIconSize)
local IconModule = require(Foundation.Components.Icon)
local IconSizeModule = require(Foundation.Enums.IconSize)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicatorModule = require(Foundation.Components.StatusIndicator)
local StatusIndicatorSizeModule = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariantModule = require(Foundation.Enums.StatusIndicatorVariant)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local StateLayers = { false, { LayoutOrder = 1, tag = "size-600" } }

local function NavigationBarTab(Frame: Frame, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), NavigationBarTab (copy), UseTokensModule (copy), AvatarIconModule (copy), AvatarIconSizeModule (copy), ViewModule (copy), BuilderIconsModule (copy), IconModule (copy), IconSizeModule (copy), StateLayers (copy), StateLayerAffordanceModule (copy), StatusIndicatorVariantModule (copy), StatusIndicatorSizeModule (copy), ReactModule (copy), StatusIndicatorModule (copy), TextModule (copy)
	local Item = nil
	local CgResult = ReactCompilerRuntimeModule.cg(51, NavigationBarTab)
	local UseTokensModuleResult = UseTokensModule()
	Item = Frame.item
	local Icon = nil
	
	if typeof(Item.icon) == "table" and Item.icon.type == "Avatar" then
		local CgResultEntry = CgResult[7]
		
		if CgResult[6] ~= Frame.isActive then
			CgResultEntry = {
				["auto-xy radius-circle"] = true,
				["stroke-thick stroke-system-contrast"] = Frame.isActive,
				["stroke-standard stroke-emphasis"] = not Frame.isActive
			}
			CgResult[6] = Frame.isActive
			CgResult[7] = CgResultEntry
		end
		local Text = ("" .. tostring(Frame.testId)) .. "--avatar-ring"
		local UserId = Item.icon.userId
		local Text1 = ("" .. tostring(Frame.testId)) .. "--avatar"
		local UserId1 = Frame.item.icon.userId
		local _ = CgResult[12]
		local CgResultEntry1 = CgResult[13]
		
		if CgResult[8] ~= UserId1 or CgResult[9] ~= CgResultEntry or CgResult[10] ~= Text or CgResult[11] ~= Text1 then
			local JsxResult = ReactCompilerRuntimeModule.jsx(AvatarIconModule, {
				userId = UserId,
				size = AvatarIconSizeModule.Large,
				testId = Text1
			})
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = CgResultEntry, testId = Text }, { Avatar = JsxResult })
			CgResult[8] = UserId1
			CgResult[9] = CgResultEntry
			CgResult[10] = Text
			CgResult[11] = Text1
			CgResult[12] = JsxResult
			CgResult[13] = CgResultEntry1
		end
		Icon = CgResultEntry1
	elseif typeof(Item.icon) == "string" then
		local Icon1 = Item.icon
		local Filled = if Frame.isActive then BuilderIconsModule.IconVariant.Filled else BuilderIconsModule.IconVariant.Regular
		local Emphasis = UseTokensModuleResult.Color.Content.Emphasis
		local Text = ("" .. tostring(Frame.testId)) .. "--icon"
		local Icon2 = Frame.item.icon
		local CgResultEntry2 = CgResult[5]
		
		if CgResult[1] ~= Icon2 or CgResult[2] ~= Emphasis or CgResult[3] ~= Filled or CgResult[4] ~= Text then
			CgResultEntry2 = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Icon1,
				variant = Filled,
				size = IconSizeModule.Large,
				style = Emphasis,
				testId = Text
			})
			CgResult[1] = Icon2
			CgResult[2] = Emphasis
			CgResult[3] = Filled
			CgResult[4] = Text
			CgResult[5] = CgResultEntry2
		end
		Icon = CgResultEntry2
	else
		Icon = nil
	end
	local LayoutOrder = Frame.LayoutOrder
	local CgResultEntry: () -> () = CgResult[16]
	
	if CgResult[14] ~= Frame.item or CgResult[15] ~= Frame.onActivated then
		CgResultEntry = function()
			-- upvalues: Frame (copy), Item (ref)
			Frame.onActivated(Item.id)
		end
		
		local OnActivated = Frame.onActivated
		CgResult[14] = Frame.item
		CgResult[15] = OnActivated
		CgResult[16] = CgResultEntry
	end
	local StateLayer = StateLayers[1]
	
	if StateLayer == false then
		StateLayer = { affordance = StateLayerAffordanceModule.None }
		StateLayers[1] = StateLayer
	end
	local TestId = Frame.testId
	local CgResultEntry3 = CgResult[19]
	
	if CgResult[17] ~= Frame.hasLabel or CgResult[18] ~= Frame.isCapsule then
		CgResultEntry3 = {
			["col align-x-center"] = true,
			["gap-xxsmall size-full-0 auto-y"] = not Frame.isCapsule,
			["align-y-center"] = Frame.isCapsule,
			["gap-xsmall size-full-1400"] = Frame.isCapsule and Frame.hasLabel,
			["size-full-1200"] = Frame.isCapsule and not Frame.hasLabel
		}
		local IsCapsule = Frame.isCapsule
		CgResult[17] = Frame.hasLabel
		CgResult[18] = IsCapsule
		CgResult[19] = CgResultEntry3
	end
	local Padding = nil
	if Frame.isCapsule then
		Padding = nil
	else
		local _UDim = UDim.new(0, UseTokensModuleResult.Padding.XXSmall + UseTokensModuleResult.Padding.Small)
		local _UDim1 = UDim.new(0, UseTokensModuleResult.Padding.XXSmall + UseTokensModuleResult.Padding.Small)
		local CgResultEntry4 = CgResult[22]
		
		if CgResult[20] ~= _UDim or CgResult[21] ~= _UDim1 then
			CgResultEntry4 = { top = _UDim, bottom = _UDim1 }
			CgResult[20] = _UDim
			CgResult[21] = _UDim1
			CgResult[22] = CgResultEntry4
		end
		Padding = CgResultEntry4
	end
	local Text = ("" .. tostring(Frame.testId)) .. "--content"
	local Status = nil
	
	if Item.indicator then
		local CgResultEntry7 = nil
		if Item.indicator.value == nil then
			local NavigationBar1 = if Frame.isCapsule then nil else UseTokensModuleResult.Color.Common.NavigationBar
			local _Vector2_1 = Vector2.new(0.5, 0.5)
			local _UDim2_1: UDim2 = if Frame.isCapsule then UDim2.fromScale(1, 0) else UDim2.new(1, -UseTokensModuleResult.Size.Size_50, 0, UseTokensModuleResult.Size.Size_50)
			local Text3 = ("" .. tostring(Frame.testId)) .. "--status"
			local CgResultEntry6 = CgResult[26]
			
			if CgResult[23] ~= NavigationBar1 or CgResult[24] ~= _UDim2_1 or CgResult[25] ~= Text3 then
				CgResultEntry6 = {
					ZIndex = 2,
					variant = StatusIndicatorVariantModule.Emphasis,
					size = StatusIndicatorSizeModule.Small,
					mask = NavigationBar1,
					AnchorPoint = _Vector2_1,
					Position = _UDim2_1,
					testId = Text3
				}
				CgResult[23] = NavigationBar1
				CgResult[24] = _UDim2_1
				CgResult[25] = Text3
				CgResult[26] = CgResultEntry6
			end
			CgResultEntry7 = CgResultEntry6
		else
			local Value = Item.indicator.value
			local Max = Item.indicator.max or 99
			local NavigationBar = if Frame.isCapsule then nil else UseTokensModuleResult.Color.Common.NavigationBar
			local _Vector2 = Vector2.new(0, 0.5)
			local _UDim2: UDim2 = if Frame.isCapsule then UDim2.new(1, -UseTokensModuleResult.Size.Size_100, 0, 0) else UDim2.new(1, -UseTokensModuleResult.Size.Size_150, 0, UseTokensModuleResult.Size.Size_50)
			local Text2 = ("" .. tostring(Frame.testId)) .. "--status"
			local Value1 = Frame.item.indicator.value
			local CgResultEntry5 = CgResult[32]
			
			if CgResult[27] ~= Value1 or CgResult[28] ~= Max or (CgResult[29] ~= NavigationBar or CgResult[30] ~= _UDim2 or CgResult[31] ~= Text2) then
				CgResultEntry5 = {
					ZIndex = 2,
					value = Value,
					max = Max,
					variant = StatusIndicatorVariantModule.Emphasis,
					size = StatusIndicatorSizeModule.Small,
					mask = NavigationBar,
					AnchorPoint = _Vector2,
					Position = _UDim2,
					testId = Text2
				}
				CgResult[27] = Value1
				CgResult[28] = Max
				CgResult[29] = NavigationBar
				CgResult[30] = _UDim2
				CgResult[31] = Text2
				CgResult[32] = CgResultEntry5
			end
			CgResultEntry7 = CgResultEntry5
		end
		local CgResultEntry8 = CgResult[34]
		
		if CgResult[33] ~= CgResultEntry7 then
			CgResultEntry8 = ReactModule.createElement(StatusIndicatorModule, CgResultEntry7)
			CgResult[33] = CgResultEntry7
			CgResult[34] = CgResultEntry8
		end
		Status = CgResultEntry8
	else
		Status = nil
	end
	local Element = CgResult[37]
	
	if CgResult[35] ~= Status or CgResult[36] ~= Icon then
		Element = ReactModule.createElement(ViewModule, StateLayers[2], { Icon = Icon, Status = Status })
		CgResult[35] = Status
		CgResult[36] = Icon
		CgResult[37] = Element
	end
	local Label = nil
	if Frame.hasLabel then
		local Text4 = Item.text
		local Text5 = ("" .. tostring(Frame.testId)) .. "--label"
		local Text6 = Frame.item.text
		local CgResultEntry9 = CgResult[40]
		
		if CgResult[38] ~= Text6 or CgResult[39] ~= Text5 then
			CgResultEntry9 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end content-emphasis",
				Text = Text4,
				testId = Text5
			})
			CgResult[38] = Text6
			CgResult[39] = Text5
			CgResult[40] = CgResultEntry9
		end
		Label = CgResultEntry9
	else
		Label = nil
	end
	local _ = CgResult[50]
	local JsxResult1 = CgResult[51]
	
	if CgResult[41] ~= Frame.LayoutOrder or (CgResult[42] ~= Frame.testId or CgResult[43] ~= Ref or CgResult[44] ~= CgResultEntry or CgResult[45] ~= CgResultEntry3 or CgResult[46] ~= Padding or CgResult[47] ~= Text or CgResult[48] ~= Element or CgResult[49] ~= Label) then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = CgResultEntry3, padding = Padding, testId = Text }, { Media = Element, Label = Label })
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "fill auto-y",
			LayoutOrder = LayoutOrder,
			onActivated = CgResultEntry,
			stateLayer = StateLayer,
			ref = Ref,
			testId = TestId
		}, { Content = JsxResult })
		local TestId1 = Frame.testId
		CgResult[41] = Frame.LayoutOrder
		CgResult[42] = TestId1
		CgResult[43] = Ref
		CgResult[44] = CgResultEntry
		CgResult[45] = CgResultEntry3
		CgResult[46] = Padding
		CgResult[47] = Text
		CgResult[48] = Element
		CgResult[49] = Label
		CgResult[50] = JsxResult
		CgResult[51] = JsxResult1
	end
	return JsxResult1
end

return ReactModule.memo(ReactModule.forwardRef(NavigationBarTab))