local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local OverflowScrollContainerModule = require(Foundation.Components.OverflowScrollContainer)
local StepperStepStateModule = require(Foundation.Enums.StepperStepState)
local StepItemModule = require(script.Parent.StepItem)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseAnimatedHighlightModule = require(Foundation.Utility.useAnimatedHighlight)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-stepper",
	ZIndex = 1,
	fillBehavior = FillBehaviorModule.Fill,
	size = require(Foundation.Enums.InputSize).Medium
}

local function _(p1, p2, p3)
	-- upvalues: StepperStepStateModule (copy)
	return if p3 then StepperStepStateModule.Current elseif p1 < p2 then StepperStepStateModule.Complete else StepperStepStateModule.Incomplete
end

local list = {
	function(p1, p2, p3)
		-- upvalues: StepperStepStateModule (copy)
		return if p3 then StepperStepStateModule.Current elseif p1 < p2 then StepperStepStateModule.Complete else StepperStepStateModule.Incomplete
	end,
	function(X): Vector2
		return Vector2.new(X, 1e999)
	end,
	function(Entry): UDim2
		return UDim2.fromOffset(Entry[1], Entry[2])
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), DashModule (copy), FillBehaviorModule (copy), ReactModule (copy), UseAnimatedHighlightModule (copy), list (copy), StepItemModule (copy), WithCommonPropsModule (copy), OverflowScrollContainerModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult = nil
	local ActiveStepId = nil
	local UseRefResult1 = nil
	local Callback = nil
	local Standard = nil
	local CResult = ReactCompilerRuntimeModule.c(26)
	WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	ActiveStepId = WithDefaultsModuleResult.activeStepId or DashModule.get(WithDefaultsModuleResult, { "steps", 1, "id" })
	local Index = DashModule.findIndex(WithDefaultsModuleResult.steps, function(p3): boolean
		-- upvalues: ActiveStepId (ref)
		return p3.id == ActiveStepId
	end) or 1
	local IsFillBehaviorMatch = WithDefaultsModuleResult.fillBehavior == FillBehaviorModule.Fill
	local UseRefResult = ReactModule.useRef(nil)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= true then
		CResultEntry = {}
		CResult[1] = true
		CResult[2] = CResultEntry
	end
	UseRefResult1 = ReactModule.useRef(CResultEntry)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult1 (ref), WithDefaultsModuleResult (ref), ReactModule (upval)
		local Current = UseRefResult1.current
		
		for _, step in WithDefaultsModuleResult.steps do
			if not Current[step.id] then
				Current[step.id] = ReactModule.createRef()
			end
		end
		return Current
	end, { WithDefaultsModuleResult.steps })
	local UseAnimatedHighlightModuleResult = UseAnimatedHighlightModule(ActiveStepId, p2 or UseRefResult, UseMemoResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.fillBehavior)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	Callback = UseBindingResult2
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: Callback (ref)
		Callback(Frame.AbsoluteSize.X)
	end, {})
	Standard = UseTokensModuleResult.Stroke.Standard
	local JsxResults = {}
	
	for Index1, step in ipairs(WithDefaultsModuleResult.steps) do
		JsxResults["Step" .. tostring(step.id)] = ReactCompilerRuntimeModule.jsx(StepItemModule, {
			step = step,
			index = Index1,
			stepState = list[1](Index1, Index, ActiveStepId == step.id),
			size = WithDefaultsModuleResult.size,
			fillBehavior = WithDefaultsModuleResult.fillBehavior,
			LayoutOrder = Index1,
			testId = (("" .. tostring(WithDefaultsModuleResult.testId)) .. "--step-") .. tostring(step.id),
			ref = UseMemoResult[step.id]
		})
	end
	local HighlightWidth = UseAnimatedHighlightModuleResult.highlightWidth
	local JoinBindingsResult = ReactModule.joinBindings({
		UseAnimatedHighlightModuleResult.highlightPosition,
		UseAnimatedHighlightModuleResult.activeItemHeight
	})
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = "size-full-0 auto-y no-clip",
		sizeConstraint = if IsFillBehaviorMatch then nil else {
			MaxSize = UseBindingResult.map(UseBindingResult, list[2])
		}
	}), {
		Stepper = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "col size-full-0 auto-y",
			ref = p2 or UseRefResult,
			ZIndex = WithDefaultsModuleResult.ZIndex,
			testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--container"
		}, {
			ScrollContainer = ReactCompilerRuntimeModule.jsx(OverflowScrollContainerModule, {
				LayoutOrder = 1,
				size = WithDefaultsModuleResult.size,
				scrimBottomInset = Standard,
				testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--scroll-container"
			}, {
				StepList = ReactCompilerRuntimeModule.jsx(ViewModule, {
					onAbsoluteSizeChanged = UseResult,
					tag = {
						["row flex-y-fill auto-xy"] = true,
						["size-full-0"] = IsFillBehaviorMatch
					},
					testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--list"
				}, JsxResults)
			}),
			Border = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 2,
				tag = "position-bottom-left anchor-bottom-left",
				Size = UDim2.new(1, 0, 0, UseTokensModuleResult.Stroke.Standard),
				backgroundStyle = UseTokensModuleResult.Color.Stroke.Default,
				testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--border"
			})
		}),
		AnimatedBorder = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 0,
			tag = "anchor-bottom-left bg-system-contrast",
			ZIndex = WithDefaultsModuleResult.ZIndex + 1,
			Size = HighlightWidth.map(HighlightWidth, function(XOffset): UDim2
				-- upvalues: Standard (ref)
				return UDim2.fromOffset(XOffset, Standard)
			end),
			Position = JoinBindingsResult.map(JoinBindingsResult, list[3]),
			testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--animated-border"
		})
	})
end))