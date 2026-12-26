-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local ReactModule = require(Parent.React)
local Text = require(Parent.Foundation).Text

return function(Frame)
	-- upvalues: ReactModule (copy), Text (copy)
	if Frame.text == nil or Frame.text == "" then
		return nil
	else
		return ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-system-alert",
			Text = Frame.text,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		})
	end
end