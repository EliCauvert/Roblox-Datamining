-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("UserList").Parent
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local FoundationModule = require(Parent.Foundation)
local UseTopBarHeightFunction = require(Parent.RobloxAppHooks).useTopBarHeight
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local View = FoundationModule.View
local IconButton = FoundationModule.IconButton

return function(p1)
	-- upvalues: UseSelectorFunction (copy), UseTopBarHeightFunction (copy), ReactModule (copy), View (copy), IconButton (copy)
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return p2.TopBar.statusBarHeight
	end)
	local UseTopBarHeightResult = UseTopBarHeightFunction()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		p1.navigateBack()
	end, { p1.navigateBack })
	
	return ReactModule.createElement(View, {
		tag = "bg-surface-100",
		Active = true,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(0, 0, 0, UseTopBarHeightResult)
	}, {
		LeftNavigationButton = ReactModule.createElement(IconButton, {
			BackgroundTransparency = 1,
			icon = "icons/navigation/close",
			Position = UDim2.new(0, 15, 0, UseSelectorResult),
			onActivated = UseResult
		})
	})
end