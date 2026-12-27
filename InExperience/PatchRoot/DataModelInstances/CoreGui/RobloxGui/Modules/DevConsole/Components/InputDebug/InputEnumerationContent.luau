local CorePackages = game:GetService("CorePackages")
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local InputDebugTableModule = require(script.Parent.InputDebugTable)
local InputDebugUtilsModule = require(script.Parent.InputDebugUtils)
local InputDebugConstantsModule = require(script.Parent.InputDebugConstants)
local Root = FoundationModule.Accordion.Root
local Item = FoundationModule.Accordion.Item
local Text = FoundationModule.Text
local View = FoundationModule.View

return function(p1)
	-- upvalues: InputDebugUtilsModule (copy), ReactModule (copy), Item (copy), InputDebugTableModule (copy), InputDebugConstantsModule (copy), View (copy), Text (copy), Root (copy)
	local EnumerationDisplay = InputDebugUtilsModule.buildEnumerationDisplay(p1.devices)
	local Elements = {}
	
	for LayoutOrder, section in ipairs(EnumerationDisplay.sections) do
		Elements[section.title] = ReactModule.createElement(Item, {
			isExpanded = true,
			id = section.title,
			text = string.format("%s (%d)", section.title, #section.devices),
			LayoutOrder = LayoutOrder
		}, {
			Table = ReactModule.createElement(InputDebugTableModule, {
				headers = section.headers,
				cellWidths = if section.showUsage then InputDebugConstantsModule.OtherDeviceCellWidths else InputDebugConstantsModule.DeviceCellWidths,
				rows = section.rows,
				emptyText = section.emptyText
			})
		})
	end
	return ReactModule.createElement(View, { tag = "col gap-small size-full-0 auto-y" }, {
		Header = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-title-medium text-align-x-left content-emphasis",
			LayoutOrder = 1,
			Text = EnumerationDisplay.header
		}),
		Sections = ReactModule.createElement(Root, { LayoutOrder = 2 }, Elements)
	})
end