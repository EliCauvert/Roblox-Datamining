-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local FoundationModule = require(CorePackages.Packages.Foundation)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)

return function(p1)
	-- upvalues: ConstantsModule (copy), ReactModule (copy), FoundationModule (copy)
	local ValueCellWidth = ConstantsModule.LuauHeapFormatting.ValueCellWidth
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "padding-x-small clip",
		Size = UDim2.fromScale(if p1.column == 1 then 1 - ValueCellWidth * (p1.columnCount - 1) else ValueCellWidth, 1),
		LayoutOrder = p1.column
	}, p1.children or {
		Text = ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full text-caption-small text-no-wrap text-align-x-left text-truncate-end content-default",
			Text = p1.text,
			RichText = not p1.isHeader
		})
	})
end