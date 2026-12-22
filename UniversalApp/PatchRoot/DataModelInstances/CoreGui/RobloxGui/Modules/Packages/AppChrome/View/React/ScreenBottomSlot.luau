local Parent = script:FindFirstAncestor("AppChrome").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy)
	local ChromeProps = p1.chromeProps
	local Chrome = ChromeProps.chrome
	local UseSignalStateResult = SignalsReactModule.useSignalState(Chrome.screenBottomShown)
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Chrome.sharedInsets)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(Chrome.deviceInsets)
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding(Chrome.screenBottomHeight)
	local ContributionRenderers = ChromeProps.contributionRenderers
	local ScreenBottom = if ContributionRenderers then ContributionRenderers.screenBottom else nil
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy)
		return TypedReactModule.joinBindings({
			insets = UseSignalBindingResult,
			deviceInsets = UseSignalBindingResult1
		}):map(function(p2)
			return if p2.insets.left > 0 then p2.insets.left else -math.ceil(p2.deviceInsets.left)
		end)
	end, { UseSignalBindingResult, UseSignalBindingResult1 })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseMemoResult (copy), UseSignalBindingResult1 (copy), UseSignalBindingResult (copy)
		return TypedReactModule.joinBindings({
			left = UseMemoResult,
			deviceInsets = UseSignalBindingResult1,
			insets = UseSignalBindingResult
		}):map(function(p2): UDim2
			local Panel: number = p2.insets.panel
			
			return UDim2.new(0, p2.left, 1, if Panel > 0 then -Panel else math.ceil(p2.deviceInsets.bottom))
		end)
	end, {
		UseMemoResult,
		UseSignalBindingResult1,
		UseSignalBindingResult
	})
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseMemoResult (copy), UseSignalBindingResult1 (copy), UseSignalBindingResult2 (copy), UseSignalBindingResult (copy)
		return TypedReactModule.joinBindings({
			left = UseMemoResult,
			deviceInsets = UseSignalBindingResult1,
			height = UseSignalBindingResult2,
			insets = UseSignalBindingResult
		}):map(function(p2): UDim2
			local Panel: number = p2.insets.panel
			
			return UDim2.new(1, (if Panel > 0 then -Panel else math.ceil(p2.deviceInsets.right)) - p2.left, 0, p2.height)
		end)
	end, {
		UseMemoResult,
		UseSignalBindingResult1,
		UseSignalBindingResult2,
		UseSignalBindingResult
	})
	
	return if ScreenBottom == nil or not UseSignalStateResult then nil else TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0, 1),
		Position = UseMemoResult1,
		Size = UseMemoResult2,
		ZIndex = p1.zIndex,
		[TypedReactModule.Tag] = "data-testid=ScreenBottomSlot"
	}, {
		Contribution = TypedReactModule.createElement(ScreenBottom)
	})
end