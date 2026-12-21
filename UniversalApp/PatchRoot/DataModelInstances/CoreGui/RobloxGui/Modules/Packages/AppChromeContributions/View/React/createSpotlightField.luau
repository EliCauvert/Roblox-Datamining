local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local CaptureFocusOnMountFunction = require(Parent.AppFocus.captureFocusOnMount).captureFocusOnMount
local ConfirmFieldTextModule = require(script.Parent.confirmFieldText)
local ConnectSubmitModule = require(script.Parent.connectSubmit)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local UseSearchHeaderWidgetViewModelModule = require(Parent.AppChromeContributions.Generated.View.React.useSearchHeaderWidgetViewModel)

local function ignore() end

local MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: Parent (copy), TypedReactModule (copy), ignore (copy)
	local CrossFade = p1.crossFade
	
	return TypedReactModule.createElement("CanvasGroup", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = CrossFade.iconTransparency,
		Interactable = false,
		Visible = TypedReactModule.useMemo(function()
			-- upvalues: CrossFade (copy)
			return CrossFade.iconTransparency:map(function(p2: number): boolean
				return p2 < 1
			end)
		end, { CrossFade }),
		Position = CrossFade.iconPosition,
		Size = CrossFade.iconSize,
		ZIndex = 2,
		[TypedReactModule.Tag] = "data-testid=SpotlightIconStandInFade"
	}, {
		Icon = TypedReactModule.createElement(require(Parent.SearchIconButton.Components.SearchIconButton).react(), {
			testId = "--spotlight-search-icon-standin",
			selectable = false,
			onActivated = ignore
		})
	})
end)

local function BoundField(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), CaptureFocusOnMountFunction (copy), ConnectSubmitModule (copy), ConfirmFieldTextModule (copy), GetInputStoreModule (copy), TypedFoundationHooksReactModule (copy), FoundationModule (copy), MemoResult (copy)
	local ViewModel = p1.viewModel
	local UseSignalStateResult = SignalsReactModule.useSignalState(ViewModel.text)
	local UseRefResult = TypedReactModule.useRef(UseSignalStateResult)
	
	if not p1.isClosing then
		UseRefResult.current = UseSignalStateResult
	end
	local Current = if p1.isClosing then UseRefResult.current else UseSignalStateResult
	local FocusRefFunction = p1.focusRef
	local UseRefResult1 = TypedReactModule.useRef(nil)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: UseTokensResult (copy)
		return {
			Color = UseTokensResult.Color.Stroke.Emphasis.Color3,
			Transparency = UseTokensResult.Color.Stroke.Emphasis.Transparency,
			Thickness = UseTokensResult.Stroke.Standard,
			BorderStrokePosition = Enum.BorderStrokePosition.Inner
		}
	end, { UseTokensResult })
	local Element = TypedReactModule.createElement(FoundationModule.SearchInput, {
		testId = "spotlight-search-input",
		text = Current,
		onChanged = ViewModel.onTextChanged,
		onFocusGained = ViewModel.onFocused,
		shape = p1.shape,
		variant = FoundationModule.Enums.InputVariant.Utility,
		size = FoundationModule.Enums.InputSize.Medium,
		width = UDim.new(1, 0)
	})
	local Element1 = if p1.hasOwnStroke then TypedReactModule.createElement(FoundationModule.View, {
		tag = "auto-y",
		testId = "spotlight-search-input--border",
		Size = UDim2.fromScale(1, 0),
		cornerRadius = UDim.new(0.5, 0),
		stroke = UseMemoResult
	}, { Input = Element }) else Element
	local CrossFade = p1.crossFade
	
	return TypedReactModule.createElement(FoundationModule.View, {
		ref = TypedReactModule.useCallback(function(Object)
			-- upvalues: FocusRefFunction (copy), UseRefResult1 (copy), CaptureFocusOnMountFunction (upval), ConnectSubmitModule (upval), ConfirmFieldTextModule (upval), GetInputStoreModule (upval)
			if FocusRefFunction ~= nil then
				FocusRefFunction(Object)
			end
			local CurrentFunction: () -> () = UseRefResult1.current
			
			if CurrentFunction ~= nil then
				CurrentFunction()
				UseRefResult1.current = nil
			end
			local TextBox = if Object == nil then nil else Object:FindFirstChildWhichIsA("TextBox", true)
			
			if TextBox ~= nil and FocusRefFunction ~= nil then
				CaptureFocusOnMountFunction(TextBox)
			end
			if TextBox ~= nil then
				UseRefResult1.current = ConnectSubmitModule(TextBox, ConfirmFieldTextModule, function()
					-- upvalues: GetInputStoreModule (upval)
					return GetInputStoreModule().getLastInputMethod(false)
				end)
			end
		end, { FocusRefFunction }),
		Size = UDim2.fromScale(1, 1)
	}, {
		Input = if CrossFade == nil then Element1 else TypedReactModule.createElement("CanvasGroup", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			GroupTransparency = CrossFade.fieldTransparency,
			Size = UDim2.fromScale(1, 1),
			[TypedReactModule.Tag] = "data-testid=SpotlightFieldFade"
		}, { Input = Element1 }),
		IconStandIn = if CrossFade == nil then nil else TypedReactModule.createElement(MemoResult, { crossFade = CrossFade })
	})
end

local function SpotlightSearchField(p1)
	-- upvalues: UseSearchHeaderWidgetViewModelModule (copy), TypedReactModule (copy), BoundField (copy), FoundationModule (copy)
	local UseSearchHeaderWidgetViewModelModuleResult = UseSearchHeaderWidgetViewModelModule(p1.viewModel)
	
	return if UseSearchHeaderWidgetViewModelModuleResult == nil then nil else TypedReactModule.createElement(BoundField, {
		viewModel = UseSearchHeaderWidgetViewModelModuleResult,
		focusRef = p1.focusRef,
		shape = if p1.contained then FoundationModule.Enums.SearchInputShape.Rounded else FoundationModule.Enums.SearchInputShape.Pill,
		hasOwnStroke = not p1.contained,
		crossFade = p1.iconCrossFade,
		isClosing = p1.isClosing
	})
end

return function(ViewModel)
	-- upvalues: TypedReactModule (copy), SpotlightSearchField (copy)
	return function(p1)
		-- upvalues: TypedReactModule (upval), SpotlightSearchField (upval), ViewModel (copy)
		return TypedReactModule.createElement(SpotlightSearchField, {
			entryKey = p1.entryKey,
			focusRef = p1.focusRef,
			isClosing = p1.isClosing,
			contained = p1.contained,
			iconCrossFade = p1.iconCrossFade,
			viewModel = ViewModel
		})
	end
end