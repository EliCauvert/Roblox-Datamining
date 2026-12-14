local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Components.Types)
local BlendColorsModule = require(Foundation.Utility.blendColors)
local GetOriginalBackgroundStyleModule = require(script.Parent.getOriginalBackgroundStyle)
local GetStateLayerStyleModule = require(script.Parent.getStateLayerStyle)
local JoinBindablesModule = require(Foundation.Utility.joinBindables)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UseCursorModule = require(Foundation.Providers.Cursor.useCursor)
local UseGuiControlStateModule = require(Foundation.Utility.Control.useGuiControlState)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Enums.StateLayerMode)
local ControlStateModule = require(Foundation.Enums.ControlState)
local config = { component = "ImageButton", isDisabled = false }
local _Color3 = Color3.fromRGB(163, 162, 165)
local list = {
	function(p1)
		return p1.Color3
	end,
	function(p1)
		return p1.Transparency
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), UseTokensModule (copy), UseCursorModule (copy), ControlStateModule (copy), _Color3 (copy), GetOriginalBackgroundStyleModule (copy), StateLayerAffordanceModule (copy), GetStateLayerStyleModule (copy), BlendColorsModule (copy), JoinBindablesModule (copy), UseGuiControlStateModule (copy), MapBindableModule (copy), list (copy), DashModule (copy)
	local Frame = nil
	local UseRefResult = nil
	local UseTokensModuleResult = nil
	local UseBindingResult = nil
	local UseBindingResult2 = nil
	local UseRefResult1 = nil
	local UseMemoResult = nil
	local UseResult = nil
	local CResult = ReactCompilerRuntimeModule.c(3)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Frame = WithDefaultsModuleResult
	UseRefResult = ReactModule.useRef(nil)
	UseTokensModuleResult = UseTokensModule()
	local UseCursorModuleResult = UseCursorModule(Frame.cursor)
	UseBindingResult, UseBindingResult2 = ReactModule.useBinding(ControlStateModule.Initialize)
	UseRefResult1 = ReactModule.useRef(nil)
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetOriginalBackgroundStyleModule (upval), Frame (ref)
		return GetOriginalBackgroundStyleModule(Frame.BackgroundColor3, Frame.BackgroundTransparency)
	end, { Frame.BackgroundColor3, Frame.BackgroundTransparency })
	UseResult = ReactModule.useCallback(function(Default, p3, p4, None)
		-- upvalues: ControlStateModule (upval), StateLayerAffordanceModule (upval), UseRefResult1 (ref), GetStateLayerStyleModule (upval), UseTokensModuleResult (ref), BlendColorsModule (upval)
		if Default == ControlStateModule.Initialize or Default == ControlStateModule.Default or Default == ControlStateModule.Disabled or None == StateLayerAffordanceModule.None then
			return p3
		end
		local config = { Color3 = p3.Color3, Transparency = p3.Transparency }
		
		if p3.Color3 == nil then
			config.Color3 = if UseRefResult1.current then UseRefResult1.current.Color3 else nil
		end
		if p3.Transparency == nil then
			config.Transparency = if UseRefResult1.current then UseRefResult1.current.Transparency else nil
		end
		return BlendColorsModule(config, (GetStateLayerStyleModule(UseTokensModuleResult, p4, Default)))
	end, {
		UseTokensModuleResult,
		Frame.BackgroundColor3,
		Frame.BackgroundTransparency
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: JoinBindablesModule (upval), UseBindingResult (ref), UseMemoResult (ref), Frame (ref), UseResult (ref)
		return JoinBindablesModule({
			controlState = UseBindingResult,
			backgroundStyle = UseMemoResult,
			mode = if Frame.stateLayer then Frame.stateLayer.mode else nil,
			affordance = if Frame.stateLayer then Frame.stateLayer.affordance else nil
		}, function(p3)
			-- upvalues: UseResult (upval)
			return UseResult(p3.controlState, p3.backgroundStyle, p3.mode, p3.affordance)
		end)
	end, {
		UseMemoResult,
		UseBindingResult,
		UseResult,
		if Frame.stateLayer then Frame.stateLayer.mode else nil,
		if Frame.stateLayer then Frame.stateLayer.affordance else nil
	})
	local UseGuiControlStateModuleResult = UseGuiControlStateModule(UseRefResult, (ReactModule.useCallback(function(p3)
		-- upvalues: UseBindingResult (ref), ControlStateModule (upval), UseRefResult (ref), _Color3 (upval), UseRefResult1 (ref), UseBindingResult2 (ref), Frame (ref)
		if UseBindingResult:getValue() == ControlStateModule.Default and UseRefResult.current ~= nil then
			local BackgroundColor3Styled = UseRefResult.current:GetStyled("BackgroundColor3")
			local BackgroundTransparencyStyled = UseRefResult.current:GetStyled("BackgroundTransparency")
			
			if BackgroundColor3Styled ~= _Color3 or BackgroundTransparencyStyled ~= 0 then
				UseRefResult1.current = {
					Color3 = BackgroundColor3Styled,
					Transparency = BackgroundTransparencyStyled
				}
			end
		end
		UseBindingResult2(p3)
		
		if Frame.onStateChanged ~= nil then
			Frame.onStateChanged(p3)
		end
	end, { Frame.onStateChanged })))
	ReactModule.useImperativeHandle(p2, function()
		-- upvalues: UseRefResult (ref)
		return UseRefResult.current
	end, {})
	local UnionResult = DashModule.union(Frame, {
		BackgroundColor3 = MapBindableModule(UseMemoResult1, list[1]),
		BackgroundTransparency = MapBindableModule(UseMemoResult1, list[2]),
		Active = not Frame.isDisabled,
		Interactable = not Frame.isDisabled,
		[ReactModule.Event.Activated] = if Frame.isDisabled then nil else Frame.onActivated,
		[ReactModule.Event.SecondaryActivated] = if Frame.isDisabled then nil else Frame.onSecondaryActivated,
		ref = UseGuiControlStateModuleResult,
		SelectionImageObject = Frame.SelectionImageObject or UseCursorModuleResult
	})
	UnionResult.component = nil
	UnionResult.isDisabled = nil
	UnionResult.onActivated = nil
	UnionResult.onSecondaryActivated = nil
	UnionResult.onStateChanged = nil
	UnionResult.stateLayer = nil
	UnionResult.cursor = nil
	local Component = Frame.component
	local Component1 = WithDefaultsModuleResult.component
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Component1 or CResult[2] ~= UnionResult then
		CResultEntry = ReactModule.createElement(Component, UnionResult)
		CResult[1] = Component1
		CResult[2] = UnionResult
		CResult[3] = CResultEntry
	end
	return CResultEntry
end))