-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local ReactModule = require(Parent.React)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local FlyoutNavigationItemModule = require(script.Parent.FlyoutNavigationItem)

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), FlyoutNavigationItemModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), UseTokensResult (copy), p1 (copy), FlyoutNavigationItemModule (upval)
		local Data = {
			ListLayout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, UseTokensResult.Gap.Small)
			})
		}
		
		for LayoutOrder, NavigationItem in ipairs(p1.navigationItems) do
			if NavigationItem and NavigationItem.textKey then
				Data[NavigationItem.itemType] = ReactModule.createElement(FlyoutNavigationItemModule, {
					item = NavigationItem,
					layoutOrder = LayoutOrder,
					closeDrawer = p1.closeDrawer,
					buildCreatorWebNavUrl = p1.buildCreatorWebNavUrl
				})
			end
		end
		return Data
	end, {
		p1.navigationItems,
		p1.buildCreatorWebNavUrl,
		p1.closeDrawer,
		UseTokensResult.Gap.Small
	})
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = p1.layoutOrder
	}, UseMemoResult)
end