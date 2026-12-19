local Parent = script:FindFirstAncestor("AppChrome").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1)
	-- upvalues: SignalsReactModule (copy), GetRuntimeHostFunction (copy), TypedReactModule (copy)
	local ChromeProps = p1.chromeProps
	local Chrome = ChromeProps.chrome
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Chrome.sharedInsets)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(Chrome.deviceInsets)
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding(GetRuntimeHostFunction().getDisplayStore().getStatusBarHeight)
	local UseSignalStateResult = SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p2): boolean
		-- upvalues: Chrome (copy)
		return Chrome.sharedInsets(p2).screenTop > 0
	end, { Chrome }))
	local ContributionRenderers = ChromeProps.contributionRenderers
	local ScreenTop = if ContributionRenderers then ContributionRenderers.screenTop else nil
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy)
		return TypedReactModule.joinBindings({
			insets = UseSignalBindingResult,
			deviceInsets = UseSignalBindingResult1
		}):map(function(p2): UDim2
			return if p2.insets.panel > 0 then UDim2.fromOffset(p2.insets.left, p2.insets.panel) else UDim2.new(0, -p2.deviceInsets.left, 0, -p2.deviceInsets.top)
		end)
	end, { UseSignalBindingResult, UseSignalBindingResult1 })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy), UseSignalBindingResult2 (copy)
		return TypedReactModule.joinBindings({
			insets = UseSignalBindingResult,
			deviceInsets = UseSignalBindingResult1,
			statusBar = UseSignalBindingResult2
		}):map(function(p2)
			return if p2.insets.panel > 0 then p2.statusBar else p2.deviceInsets.top + p2.statusBar
		end)
	end, {
		UseSignalBindingResult,
		UseSignalBindingResult1,
		UseSignalBindingResult2
	})
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy), UseSignalBindingResult2 (copy)
		return TypedReactModule.joinBindings({
			insets = UseSignalBindingResult,
			deviceInsets = UseSignalBindingResult1,
			statusBar = UseSignalBindingResult2
		}):map(function(p2): UDim2
			return if p2.insets.panel > 0 then UDim2.new(1, -(p2.insets.left + p2.insets.panel), 0, p2.statusBar + p2.insets.screenTop) else UDim2.new(1, p2.deviceInsets.left + p2.deviceInsets.right, 0, p2.deviceInsets.top + p2.statusBar + p2.insets.screenTop)
		end)
	end, {
		UseSignalBindingResult,
		UseSignalBindingResult1,
		UseSignalBindingResult2
	})
	
	return if ScreenTop == nil or not UseSignalStateResult then nil else TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UseMemoResult,
		Size = UseMemoResult2,
		ZIndex = p1.zIndex,
		[TypedReactModule.Tag] = "data-testid=ScreenTopSlot"
	}, {
		Contribution = TypedReactModule.createElement(ScreenTop, {
			deviceStatusBarHeight = UseMemoResult1,
			focusFrames = ChromeProps.focusFrames
		})
	})
end