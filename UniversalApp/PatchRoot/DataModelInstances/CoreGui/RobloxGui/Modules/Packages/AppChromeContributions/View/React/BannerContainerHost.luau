local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local BannerStackModule = require(script.Parent.Parent.Parent.bannerStack)

return TypedReactModule.memo(function()
	-- upvalues: Parent (copy), SignalsReactModule (copy), TypedReactModule (copy), BannerStackModule (copy)
	local GetResult = require(Parent.AppBanners.Generated.StateStores.BannerContainerStateStore).get()
	local v1 = require(Parent.AppBanners.View.React.getBannerContents)()
	local config = {
		Layout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	
	for LayoutOrder, value in SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p1)
		-- upvalues: BannerStackModule (upval), GetResult (copy)
		return BannerStackModule.shownBanners(p1, GetResult.getKinds(p1))
	end, { GetResult })) do
		local GetResult1 = v1.get(value.kind)
		
		if GetResult1 ~= nil then
			config[value.kind] = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = LayoutOrder,
				Size = UDim2.new(1, 0, 0, value.height)
			}, { Content = TypedReactModule.createElement(GetResult1, {}) })
		end
	end
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1)
	}, config)
end)