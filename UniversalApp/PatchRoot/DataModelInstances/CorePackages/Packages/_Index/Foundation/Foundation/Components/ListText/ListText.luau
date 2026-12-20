local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ListTextSizeModule = require(Foundation.Enums.ListTextSize)
local ListTextTypeModule = require(Foundation.Enums.ListTextType)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetMultiLineTextHeightModule = require(Foundation.Utility.getMultiLineTextHeight)
local UseTextSizeModule = require(Foundation.Utility.useTextSize)
local UseTextSizeOffsetModule = require(Foundation.Providers.Style.useTextSizeOffset)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ListTextMarkerModule = require(script.Parent.ListTextMarker)
local GetListTextLabelModule = require(script.Parent.getListTextLabel)
local UseListTextVariantsModule = require(script.Parent.useListTextVariants)
local config = {
	richText = false,
	testId = "--foundation-list-text",
	type = ListTextTypeModule.Unordered,
	size = ListTextSizeModule.Medium
}

local function addRows(List1, List, Items, Depth: number, ItemsName)
	-- upvalues: GetListTextLabelModule (copy), addRows (copy)
	for i, item in Items do
		local Config = if type(item) == "string" then { text = item } else item
		local ItemName: string = `{ItemsName}--item-{i}`
		local ListTextLabelModule: string = GetListTextLabelModule(i, Depth)
		local Replaced = string.gsub(ListTextLabelModule, "%d", "8")
		
		if #ListTextLabelModule > 2 and not table.find(List, Replaced) then
			table.insert(List, Replaced)
		end
		table.insert(List1, {
			item = Config,
			label = ListTextLabelModule,
			depth = Depth,
			testId = ItemName
		})
		
		if Config.items then
			addRows(List1, List, Config.items, Depth + 1, `{ItemName}--items`)
		end
	end
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseTextSizeOffsetModule (copy), UseListTextVariantsModule (copy), GetMultiLineTextHeightModule (copy), ReactModule (copy), addRows (copy), UseTextSizeModule (copy), ListTextTypeModule (copy), ViewModule (copy), ListTextMarkerModule (copy), TextModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local UseTextSizeOffsetModuleResult = UseTextSizeOffsetModule()
	local UseListTextVariantsModuleResult = UseListTextVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size)
	local FontStyle = UseListTextVariantsModuleResult.text.fontStyle
	local NewUseTextSizeOffsetModuleResult = (FontStyle.FontSize or 0) + UseTextSizeOffsetModuleResult
	local MultiLineTextHeightModule: number = GetMultiLineTextHeightModule(NewUseTextSizeOffsetModuleResult, 1, FontStyle.LineHeight or 1)
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: addRows (upval), WithDefaultsModuleResult (copy)
		local t = {}
		local t1 = {}
		addRows(t, t1, WithDefaultsModuleResult.items, 0, WithDefaultsModuleResult.testId)
		
		return t, t1
	end, {
		WithDefaultsModuleResult.items,
		WithDefaultsModuleResult.testId
	})
	local UseTextSizeModuleResult = UseTextSizeModule(if WithDefaultsModuleResult.type == ListTextTypeModule.Ordered and #UseMemoResult2 > 0 then table.concat(UseMemoResult2, "\n") else nil, {
		Font = FontStyle.Font,
		FontSize = NewUseTextSizeOffsetModuleResult
	})
	local Largest = if UseTextSizeModuleResult then math.max(MultiLineTextHeightModule, (math.ceil(UseTextSizeModuleResult.X))) else MultiLineTextHeightModule
	local Elements = {}
	
	for LayoutOrder, value in UseMemoResult do
		Elements[`Item{LayoutOrder}`] = ReactModule.createElement(ViewModule, {
			tag = UseListTextVariantsModuleResult.item.tag,
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, UseListTextVariantsModuleResult.item.gap),
				SortOrder = Enum.SortOrder.LayoutOrder
			},
			padding = if value.depth > 0 then {
				left = UDim.new(0, value.depth * UseListTextVariantsModuleResult.item.indent)
			} else nil,
			LayoutOrder = LayoutOrder,
			testId = value.testId
		}, {
			Marker = ReactModule.createElement(ListTextMarkerModule, {
				LayoutOrder = 1,
				type = WithDefaultsModuleResult.type,
				label = value.label,
				depth = value.depth,
				icon = value.item.icon or WithDefaultsModuleResult.icon,
				width = Largest,
				height = MultiLineTextHeightModule,
				variantProps = UseListTextVariantsModuleResult,
				testId = `{value.testId}--marker`
			}),
			Text = ReactModule.createElement(TextModule, {
				LayoutOrder = 2,
				Text = value.item.text,
				RichText = WithDefaultsModuleResult.richText,
				tag = UseListTextVariantsModuleResult.text.tag,
				testId = `{value.testId}--text`
			})
		})
	end
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseListTextVariantsModuleResult.container.tag,
		ref = Ref
	}), Elements)
end))