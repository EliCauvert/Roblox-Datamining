-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Image = FoundationModule.Image
local Icon = FoundationModule.Icon

return function(p1)
	-- upvalues: ReactModule (copy), Icon (copy), Image (copy)
	local Icon1 = p1.icon
	
	if Icon1 == nil or Icon1 == "" then
		return nil
	end
	local Size = p1.size
	
	if typeof(Icon1) == "table" and Icon1.isFoundationIcon then
		return ReactModule.createElement(Icon, {
			name = Icon1.name,
			variant = Icon1.variant,
			size = Size,
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		})
	elseif typeof(Icon1) == "string" then
		return ReactModule.createElement(Image, {
			Image = Icon1,
			Size = UDim2.fromOffset(Size, Size),
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		})
	elseif typeof(Icon1) == "table" and Icon1.Image ~= nil then
		return ReactModule.createElement(Image, {
			Image = Icon1.Image,
			imageRect = {
				offset = Icon1.ImageRectOffset,
				size = Icon1.ImageRectSize
			},
			Size = UDim2.fromOffset(Size, Size),
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		})
	else
		return nil
	end
end