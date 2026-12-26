-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Text = FoundationModule.Text
local View = FoundationModule.View

return function(p1)
	-- upvalues: ReactModule (copy), View (copy), Text (copy)
	return function(_)
		-- upvalues: ReactModule (upval), View (upval), Text (upval), p1 (copy)
		return ReactModule.createElement(View, { tag = "col align-x-center align-y-center size-full" }, {
			Label = ReactModule.createElement(Text, {
				tag = "auto-xy text-body-medium text-align-x-center content-default",
				Text = `{p1} placeholder`
			})
		})
	end
end