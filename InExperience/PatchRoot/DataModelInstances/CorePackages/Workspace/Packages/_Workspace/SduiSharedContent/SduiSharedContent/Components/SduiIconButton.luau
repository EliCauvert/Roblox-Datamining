-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.SduiCompat)
local IconButton = FoundationModule.IconButton

local function v5() end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), IconButton (copy), v5 (copy)
	if p1.icon and p1.icon.name then
		return ReactModule.createElement(IconButton, {
			icon = p1.icon,
			isCircular = p1.isCircular,
			width = p1.width,
			size = p1.size,
			variant = p1.variant,
			onActivated = p1.onActivated or v5,
			LayoutOrder = p1.layoutOrder,
			AnchorPoint = p1.anchorPoint,
			Position = p1.position,
			Visible = p1.visible,
			ZIndex = p1.zIndex,
			isDisabled = p1.isDisabled,
			testId = p1.testId
		})
	else
		return nil
	end
end)