-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local View = FoundationModule.View
local GetSduiComponentWrapperFunction = SduiCoreSystemModule.getSduiComponentWrapper

return ReactModule.memo(function(p1)
	-- upvalues: GetSduiComponentWrapperFunction (copy), ReactModule (copy), View (copy)
	if p1.items == nil or #p1.items == 0 then
		return nil
	end
	local Elements = {}
	
	for LayoutOrder, Item in p1.items do
		Elements["item_" .. tostring(LayoutOrder)] = ReactModule.createElement(GetSduiComponentWrapperFunction(Item), {
			componentConfig = Item,
			sduiContext = p1.sduiContext,
			extraLocalProps = { layoutOrder = LayoutOrder }
		})
	end
	if p1.footer == nil then
		return ReactModule.createElement(View, {
			tag = p1.rowTag or "row size-full-0 auto-y gap-small",
			size = p1.size,
			anchorPoint = p1.anchorPoint,
			position = p1.position,
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		}, Elements)
	else
		return ReactModule.createElement(View, {
			tag = p1.wrapperTag or "col size-full-0 auto-y gap-small",
			size = p1.size,
			anchorPoint = p1.anchorPoint,
			position = p1.position,
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		}, {
			ItemsRow = ReactModule.createElement(View, {
				layoutOrder = 1,
				tag = p1.rowTag or "row size-full-0 auto-y gap-small"
			}, Elements),
			Footer = p1.footer
		})
	end
end)