local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

return TypedReactModule.memo(function(p1)
	-- upvalues: Parent (copy), UseTokensFunction (copy), TypedReactModule (copy), SignalsReactModule (copy), FoundationModule (copy)
	local GetResult = require(Parent.AppBanners.Generated.StateStores.AppTopBannerStateStore).get()
	local v1 = require(Parent.AppBanners.View.React.getAppTopBannerContents)()
	local UseTokensResult = UseTokensFunction()
	local UseRefResult = TypedReactModule.useRef(nil)
	local FocusFrames = p1.focusFrames
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetResult.getOnClick)
	local GetResult1 = v1.get((SignalsReactModule.useSignalState(GetResult.getType)))
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy), FocusFrames (copy)
		local CurrentFunction: () -> () = UseRefResult.current
		UseRefResult.current = nil
		
		if CurrentFunction ~= nil then
			CurrentFunction()
		end
		if p2 ~= nil and FocusFrames ~= nil then
			UseRefResult.current = FocusFrames.setAuxiliary(p2)
		end
	end, { FocusFrames })
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return p1.deviceStatusBarHeight:map(function(YOffset): UDim2
			return UDim2.new(0, 0, 0, YOffset)
		end)
	end, { p1.deviceStatusBarHeight })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return p1.deviceStatusBarHeight:map(function(p2): UDim2
			return UDim2.new(1, 0, 1, -p2)
		end)
	end, { p1.deviceStatusBarHeight })
	
	return if GetResult1 == nil then nil else TypedReactModule.createElement(FoundationModule.View, {
		testId = "AppTopBanner",
		Size = UDim2.fromScale(1, 1),
		backgroundStyle = UseTokensResult.Color.Extended.Green.Green_800,
		onActivated = if UseSignalStateResult then UseSignalStateResult.callback else nil,
		ref = UseResult
	}, {
		Content = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Position = UseMemoResult,
			Size = UseMemoResult1
		}, {
			Padding = TypedReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, UseTokensResult.Padding.XLarge),
				PaddingRight = UDim.new(0, UseTokensResult.Padding.XLarge)
			}),
			Content = TypedReactModule.createElement(GetResult1, {})
		})
	})
end)