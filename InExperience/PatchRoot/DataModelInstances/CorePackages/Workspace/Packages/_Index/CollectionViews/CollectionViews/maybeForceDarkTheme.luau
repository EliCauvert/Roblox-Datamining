-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("CollectionViews").Parent
local ReactModule = require(Parent.React)
local StyleModule = require(Parent.Style)
local UiModeStyleProvider = StyleModule.UiModeStyleProvider
local DesignTokenProvider = StyleModule.DesignTokenProvider

return function(Content, p1)
	-- upvalues: ReactModule (copy), UiModeStyleProvider (copy), DesignTokenProvider (copy)
	if p1 then
		return ReactModule.createElement(UiModeStyleProvider, { style = { themeName = "Dark", fontName = nil } }, {
			DesignTokenProvider = ReactModule.createElement(DesignTokenProvider, { tokenMappers = {} }, { Content = Content })
		})
	else
		return Content
	end
end