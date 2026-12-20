local Parent = script:FindFirstAncestor("AppChrome").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local ScreenBottomSlotModule = require(script.Parent.ScreenBottomSlot)
local ScreenTopSlotModule = require(script.Parent.ScreenTopSlot)

return function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), ScreenBottomSlotModule (copy), ScreenTopSlotModule (copy)
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = p1.zIndex or 2
	}, {
		ScreenBottom = TypedReactModule.createElement(ScreenBottomSlotModule, { zIndex = 1, chromeProps = p1.chromeProps }),
		Navigation = TypedReactModule.createElement(if SignalsReactModule.useSignalState(p1.chromeProps.chrome.navPlacement) == "bottom" then p1.navigationBar else p1.navigationRail, { zIndex = 2, chromeProps = p1.chromeProps }),
		ScreenTop = TypedReactModule.createElement(ScreenTopSlotModule, { zIndex = 3, chromeProps = p1.chromeProps })
	})
end