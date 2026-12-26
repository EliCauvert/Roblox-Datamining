-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local _ = require(Parent.Components.Common.ActionText)
local ControlActionRowModule = require(Parent.Components.Common.ControlActionRow)
local TouchControlIconModule = require(script.Parent.TouchControlIcon)

return ReactModule.memo(function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), ControlActionRowModule (copy), TouchControlIconModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local IsShowIconBackground = p1.showIconBackground ~= false
	local Elements = {}
	
	for LayoutOrder, Control in ipairs(p1.controls) do
		Elements[Control.id] = ReactModule.createElement(ControlActionRowModule, {
			textVariant = p1.textVariant or "label-small",
			actionLabels = { { label = Control.label, disabled = Control.disabled } },
			layoutOrderReversed = p1.layoutOrderReversed,
			layoutOrder = LayoutOrder,
			iconWidth = UseTokensResult.Size.Size_500,
			testId = "TouchActionText-" .. Control.id,
			icon = ReactModule.createElement(TouchControlIconModule, {
				name = Control.icon,
				assetId = Control.assetId,
				diameter = UseTokensResult.Size.Size_500,
				iconDiameter = if IsShowIconBackground then UseTokensResult.Size.Size_300 else UseTokensResult.Size.Size_500,
				disabled = Control.disabled,
				showBackground = IsShowIconBackground,
				LayoutOrder = if p1.layoutOrderReversed then 1 else 2,
				testId = "TouchActionIcon-" .. Control.id
			})
		})
	end
	return ReactModule.createElement(FoundationModule.View, { tag = "col gap-small size-full-0 auto-y" }, Elements)
end)