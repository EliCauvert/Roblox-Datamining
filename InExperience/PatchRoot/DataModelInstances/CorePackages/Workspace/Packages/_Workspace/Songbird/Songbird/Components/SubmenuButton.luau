-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local CryoModule = require(Songbird.Parent.Cryo)
local ReactModule = require(Songbird.Parent.React)
local FoundationModule = require(Songbird.Parent.Foundation)
local ReactUtilsModule = require(Songbird.Parent.ReactUtils)
local UseCallbackFunction = ReactModule.useCallback
local CreateNextOrderFunction = ReactUtilsModule.createNextOrder
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Data = { iconSize = FoundationModule.Enums.IconSize.Medium }

return function(p1)
	-- upvalues: CryoModule (copy), Data (copy), CreateNextOrderFunction (copy), UseTokensFunction (copy), UseCallbackFunction (copy), FoundationModule (copy), ReactModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local NextOrder = CreateNextOrderFunction()
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y row gap-small padding-small align-y-center radius-medium",
		onStateChanged = UseCallbackFunction(function(Pressed)
			-- upvalues: FoundationModule (upval), JoinResult (copy)
			if Pressed == FoundationModule.Enums.ControlState.Pressed and JoinResult.onActivated then
				JoinResult.onActivated()
			end
		end, { JoinResult.onActivated }),
		LayoutOrder = JoinResult.LayoutOrder
	}, {
		Icon = if JoinResult.icon then ReactModule.createElement(FoundationModule.Icon, {
			name = JoinResult.icon,
			size = JoinResult.iconSize,
			style = UseTokensResult.Color.Content.Emphasis,
			LayoutOrder = NextOrder()
		}) else nil,
		Text = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy content-default text-label-large",
			Text = JoinResult.text,
			LayoutOrder = NextOrder()
		})
	})
end