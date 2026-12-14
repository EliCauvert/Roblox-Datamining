local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local Components = Foundation.Components
local ConstantsModule = require(Foundation.Constants)
local IconModule = require(Components.Icon)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Components.View)
local BlendTransparenciesModule = require(Foundation.Utility.blendTransparencies)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UseNumberInputVariantsModule = require(Components.NumberInput.useNumberInputVariants)
local _ = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Enums.IconSize)
local _ = require(Foundation.Enums.InputVariant)
local _ = require(Foundation.Enums.NumberInputControlsVariant)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)

local function IncrementButton(Frame)
	-- upvalues: UseTokensModule (copy), ReactModule (copy), ViewModule (copy), ReactIsModule (copy), MapBindableModule (copy), StateLayerAffordanceModule (copy), IconModule (copy), BlendTransparenciesModule (copy), ConstantsModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	
	return ReactModule.createElement(ViewModule, {
		onActivated = Frame.onActivated,
		isDisabled = not ReactIsModule.isBinding(Frame.isDisabled) and Frame.isDisabled,
		selection = {
			Selectable = MapBindableModule(Frame.isDisabled, function(p1): boolean
				return not p1
			end)
		},
		stateLayer = {
			affordance = MapBindableModule(Frame.isDisabled, function(p1)
				-- upvalues: StateLayerAffordanceModule (upval)
				return if p1 then StateLayerAffordanceModule.None else StateLayerAffordanceModule.Background
			end)
		},
		cursor = ReactModule.useMemo(function()
			-- upvalues: Frame (copy), UseTokensModuleResult (copy)
			return {
				radius = UDim.new(0, Frame.radius),
				offset = UseTokensModuleResult.Size.Size_150,
				borderWidth = UseTokensModuleResult.Stroke.Thicker
			}
		end, {
			Frame.radius,
			UseTokensModuleResult.Size.Size_150,
			UseTokensModuleResult.Stroke.Thicker
		}),
		cornerRadius = UDim.new(0, Frame.radius),
		Size = UDim2.fromOffset(Frame.size, Frame.size),
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	}, {
		Divider = if Frame.hasDivider then ReactModule.createElement(ViewModule, {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.new(0, UseTokensModuleResult.Stroke.Standard, 1, 0),
			backgroundStyle = UseTokensModuleResult.Color.Stroke.Default,
			testId = `{Frame.testId}--divider`
		}) else nil,
		Icon = ReactModule.createElement(IconModule, {
			name = Frame.icon,
			size = Frame.iconSize,
			style = MapBindableModule(Frame.isDisabled, function(p1)
				-- upvalues: UseTokensModuleResult (copy), BlendTransparenciesModule (upval), ConstantsModule (upval)
				return {
					Color3 = UseTokensModuleResult.Color.ActionUtility.Foreground.Color3,
					Transparency = if p1 then BlendTransparenciesModule(UseTokensModuleResult.Color.ActionUtility.Foreground.Transparency, ConstantsModule.DISABLED_TRANSPARENCY) else UseTokensModuleResult.Color.ActionUtility.Foreground.Transparency
				}
			end),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			testId = `{Frame.testId}--icon`
		})
	})
end

local function IncrementControls(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), IncrementControls (copy), UseNumberInputVariantsModule (copy), UseTokensModule (copy), IncrementButton (copy), BuilderIconsModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(21, IncrementControls)
	local Controls = UseNumberInputVariantsModule(UseTokensModule(), p1.size).controls
	local Tag = Controls.tag
	local _UDim2 = UDim2.fromOffset(Controls.width, Controls.buttonSize)
	local Text = ("" .. tostring(p1.testId)) .. "--increment-buttons"
	local IconSize = Controls.iconSize
	local Radius = Controls.radius
	local ButtonSize = Controls.buttonSize
	local Text1 = ("" .. tostring(p1.testId)) .. "--decrement"
	local CgResultEntry = CgResult[7]
	
	if CgResult[1] ~= p1.decrement.isDisabled or CgResult[2] ~= p1.decrement.onClick or CgResult[3] ~= ButtonSize or CgResult[4] ~= IconSize or CgResult[5] ~= Radius or CgResult[6] ~= Text1 then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(IncrementButton, {
			LayoutOrder = 1,
			icon = BuilderIconsModule.Icon.MinusSmall,
			iconSize = IconSize,
			isDisabled = p1.decrement.isDisabled,
			onActivated = p1.decrement.onClick,
			radius = Radius,
			size = ButtonSize,
			testId = Text1
		})
		local OnClick = p1.decrement.onClick
		CgResult[1] = p1.decrement.isDisabled
		CgResult[2] = OnClick
		CgResult[3] = ButtonSize
		CgResult[4] = IconSize
		CgResult[5] = Radius
		CgResult[6] = Text1
		CgResult[7] = CgResultEntry
	end
	local IconSize1 = Controls.iconSize
	local Radius1 = Controls.radius
	local ButtonSize1 = Controls.buttonSize
	local Text2 = ("" .. tostring(p1.testId)) .. "--increment"
	local CgResultEntry1 = CgResult[15]
	
	if CgResult[8] ~= p1.hasDivider or CgResult[9] ~= p1.increment.isDisabled or CgResult[10] ~= p1.increment.onClick or CgResult[11] ~= ButtonSize1 or CgResult[12] ~= IconSize1 or CgResult[13] ~= Radius1 or CgResult[14] ~= Text2 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(IncrementButton, {
			LayoutOrder = 2,
			icon = BuilderIconsModule.Icon.PlusSmall,
			iconSize = IconSize1,
			hasDivider = p1.hasDivider,
			isDisabled = p1.increment.isDisabled,
			onActivated = p1.increment.onClick,
			radius = Radius1,
			size = ButtonSize1,
			testId = Text2
		})
		local IsDisabled = p1.increment.isDisabled
		local OnClick = p1.increment.onClick
		CgResult[8] = p1.hasDivider
		CgResult[9] = IsDisabled
		CgResult[10] = OnClick
		CgResult[11] = ButtonSize1
		CgResult[12] = IconSize1
		CgResult[13] = Radius1
		CgResult[14] = Text2
		CgResult[15] = CgResultEntry1
	end
	local JsxResult = CgResult[21]
	
	if CgResult[16] ~= Tag or CgResult[17] ~= _UDim2 or (CgResult[18] ~= Text or CgResult[19] ~= CgResultEntry or CgResult[20] ~= CgResultEntry1) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Tag, Size = _UDim2, testId = Text }, {
			ControlDecrement = CgResultEntry,
			ControlIncrement = CgResultEntry1
		})
		CgResult[16] = Tag
		CgResult[17] = _UDim2
		CgResult[18] = Text
		CgResult[19] = CgResultEntry
		CgResult[20] = CgResultEntry1
		CgResult[21] = JsxResult
	end
	return JsxResult
end

local function NumberInputControls(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), NumberInputControls (copy), ReactModule (copy), IncrementControls (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(2, NumberInputControls)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = ReactModule.createElement(IncrementControls, p1)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(NumberInputControls, true)

return NumberInputControls