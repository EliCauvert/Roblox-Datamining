-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)

return function(Callback, Callback1)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return function()
		-- upvalues: Callback (copy), ReactModule (upval), FoundationModule (upval), Callback1 (copy)
		local CallbackResult = if Callback then Callback() else nil
		
		if CallbackResult then
			return ReactModule.createElement(FoundationModule.View, { tag = "row align-y-center gap-xsmall auto-xy" }, {
				Actions = ReactModule.createElement(FoundationModule.View, {
					tag = "row align-y-center gap-xsmall auto-xy",
					LayoutOrder = 1
				}, { Content = CallbackResult }),
				CloseButton = ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, { Button = Callback1() })
			})
		else
			return Callback1()
		end
	end
end