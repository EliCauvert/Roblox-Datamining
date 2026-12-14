local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ConstantsModule = require(Foundation.Constants)
local PopoverModule = require(Foundation.Components.Popover)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)
local RadiusModule = require(Foundation.Enums.Radius)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local IsPluginSecurityModule = require(Foundation.Utility.isPluginSecurity)
local UsePluginModule = require(Foundation.Providers.Plugin.usePlugin)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function NavigationRailTooltipPanel(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), UseScaledValueModule (copy), ConstantsModule (copy), PopoverSideModule (copy), PopoverModule (copy), TextModule (copy), ViewModule (copy), RadiusModule (copy)
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(26)
	local UseTokensModuleResult = UseTokensModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback = UseStateResult2
	ReactModule.useEffect(function()
		-- upvalues: Callback (ref), p1 (copy)
		Callback(p1.isHovered and p1.noLabel)
	end, { p1.isHovered, p1.noLabel })
	local UseScaledValueModuleResult = UseScaledValueModule(ConstantsModule.TOOLTIP_MAX_WIDTH)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= UseTokensModuleResult then
		CResultEntry = {
			position = PopoverSideModule.Right,
			offset = UseTokensModuleResult.Size.Size_200
		}
		CResult[1] = UseTokensModuleResult
		CResult[2] = CResultEntry
	end
	local NoLabel = UseStateResult and p1.noLabel
	local TestId = p1.testId
	local AnchorRef = p1.anchorRef
	local CResultEntry1 = CResult[4]
	
	if CResult[3] ~= p1.anchorRef then
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(PopoverModule.Anchor, { anchorRef = AnchorRef })
		CResult[3] = p1.anchorRef
		CResult[4] = CResultEntry1
	end
	local Surface0 = UseTokensModuleResult.Inverse.Surface.Surface_0
	local _UDim = UDim.new(0, UseTokensModuleResult.Size.Size_100)
	local _UDim1 = UDim.new(0, UseTokensModuleResult.Size.Size_150)
	local _UDim2 = UDim.new(0, UseTokensModuleResult.Size.Size_150)
	local _UDim3 = UDim.new(0, UseTokensModuleResult.Size.Size_150)
	local CResultEntry2 = CResult[9]
	
	if CResult[5] ~= _UDim or CResult[6] ~= _UDim1 or CResult[7] ~= _UDim2 or CResult[8] ~= _UDim3 then
		CResultEntry2 = {
			top = _UDim,
			bottom = _UDim1,
			left = _UDim2,
			right = _UDim3
		}
		CResult[5] = _UDim
		CResult[6] = _UDim1
		CResult[7] = _UDim2
		CResult[8] = _UDim3
		CResult[9] = CResultEntry2
	end
	local _Vector2 = Vector2.new(UseScaledValueModuleResult, 1e999)
	local CResultEntry3 = CResult[11]
	
	if CResult[10] ~= _Vector2 then
		CResultEntry3 = { MaxSize = _Vector2 }
		CResult[10] = _Vector2
		CResult[11] = CResultEntry3
	end
	local Title = p1.title
	local Text = ("" .. tostring(p1.testId)) .. "--title"
	local _ = CResult[16]
	local CResultEntry4 = CResult[17]
	
	if CResult[12] ~= p1.title or CResult[13] ~= CResultEntry2 or CResult[14] ~= CResultEntry3 or CResult[15] ~= Text then
		local JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 1,
			tag = "shrink auto-xy text-body-small text-truncate-end content-inverse-emphasis",
			Text = Title,
			testId = Text
		})
		CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "col gap-xsmall auto-xy",
			padding = CResultEntry2,
			sizeConstraint = CResultEntry3
		}, { Title = JsxResult })
		CResult[12] = p1.title
		CResult[13] = CResultEntry2
		CResult[14] = CResultEntry3
		CResult[15] = Text
		CResult[16] = JsxResult
		CResult[17] = CResultEntry4
	end
	local Surface0_1 = UseTokensModuleResult.Inverse.Surface.Surface_0
	local CResultEntry5 = CResult[21]
	
	if CResult[18] ~= Surface0_1 or CResult[19] ~= CResultEntry or CResult[20] ~= CResultEntry4 then
		CResultEntry5 = ReactCompilerRuntimeModule.jsx(PopoverModule.Content, {
			selectionGroup = false,
			side = CResultEntry,
			radius = RadiusModule.Small,
			backgroundStyle = Surface0
		}, CResultEntry4)
		CResult[18] = Surface0_1
		CResult[19] = CResultEntry
		CResult[20] = CResultEntry4
		CResult[21] = CResultEntry5
	end
	local JsxResult = CResult[26]
	
	if CResult[22] ~= p1.testId or CResult[23] ~= NoLabel or (CResult[24] ~= CResultEntry1 or CResult[25] ~= CResultEntry5) then
		JsxResult = ReactCompilerRuntimeModule.jsx(PopoverModule.Root, { isOpen = NoLabel, testId = TestId }, { Anchor = CResultEntry1, Content = CResultEntry5 })
		CResult[22] = p1.testId
		CResult[23] = NoLabel
		CResult[24] = CResultEntry1
		CResult[25] = CResultEntry5
		CResult[26] = JsxResult
	end
	return JsxResult
end

local function NavigationRailTooltip(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), NavigationRailTooltip (copy), UsePluginModule (copy), IsPluginSecurityModule (copy), ReactModule (copy), NavigationRailTooltipPanel (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(2, NavigationRailTooltip)
	local _, UsePluginModuleResult2 = UsePluginModule()
	
	if IsPluginSecurityModule() and UsePluginModuleResult2 then
		return nil
	end
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = ReactModule.createElement(NavigationRailTooltipPanel, p1)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	return CgResultEntry
end

return NavigationRailTooltip