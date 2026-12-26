-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Text = FoundationModule.Text

return function(Frame)
	-- upvalues: ReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
		testId = "build-header-text",
		Text = Frame.text,
		LayoutOrder = Frame.LayoutOrder
	})
end