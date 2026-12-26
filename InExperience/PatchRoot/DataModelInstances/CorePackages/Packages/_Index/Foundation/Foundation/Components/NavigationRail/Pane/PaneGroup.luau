-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local IconModule = require(Foundation.Components.Icon)
local PaneItemModule = require(script.Parent.PaneItem)
local _ = require(script.Parent.PaneTypes)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseEasedProgressModule = require(script.Parent.useEasedProgress)
local UsePaneVariantsModule = require(script.Parent.usePaneVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local Icon = BuilderIconsModule.Icon

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensModule (copy), UsePaneVariantsModule (copy), UseEasedProgressModule (copy), ReactModule (copy), PaneItemModule (copy), ViewModule (copy), TextModule (copy), IconModule (copy), Icon (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Group = Frame.group
	local HasText = Group.text ~= nil
	local UsePaneVariantsModuleResult = UsePaneVariantsModule(UseTokensModuleResult, HasText)
	local IsExpanded = Frame.isExpanded or not HasText
	local UseEasedProgressModuleResult, UseEasedProgressModuleResult2 = UseEasedProgressModule(if IsExpanded then 1 else 0)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(1)
	local Size1000 = UseTokensModuleResult.Size.Size_1000
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2_1 (copy), Size1000 (copy)
		local Y: number = Frame.AbsoluteSize.Y
		
		if Y > 0 then
			UseBindingResult2_1(Y / Size1000)
		end
	end, { Size1000 })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), UseBindingResult (copy), UseEasedProgressModuleResult (copy), UseBindingResult1 (copy)
		return ReactModule.joinBindings({
			height = UseBindingResult,
			progress = UseEasedProgressModuleResult,
			scale = UseBindingResult1
		}):map(function(p1): UDim2
			return UDim2.new(1, 0, 0, p1.height / (if p1.scale > 0 then p1.scale else 1) * p1.progress)
		end)
	end, {
		UseBindingResult,
		UseEasedProgressModuleResult,
		UseBindingResult1
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseEasedProgressModuleResult (copy)
		return UseEasedProgressModuleResult:map(function(Scale: number): number
			return Scale * -180
		end)
	end, { UseEasedProgressModuleResult })
	local Elements = {}
	
	for LayoutOrder, Item in Group.items do
		Elements[tostring(Item.id)] = ReactModule.createElement(PaneItemModule, {
			depth = Item.depth or (if HasText then 1 else 0),
			isActive = Item.id == Frame.activeItemId,
			item = Item,
			LayoutOrder = LayoutOrder,
			onActivated = if Item.onActivated == nil and not Frame.hasPaneAction then nil else Frame.onItemActivated,
			testId = Item.testId or `{Frame.railTestId}--pane-item-{Item.id}`
		})
	end
	return ReactModule.createElement(ViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		tag = UsePaneVariantsModuleResult.group.tag,
		testId = Frame.testId
	}, {
		Header = if HasText then ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			onActivated = function()
				-- upvalues: Frame (copy), Group (copy)
				Frame.onToggled(Group.id, not Frame.isExpanded)
			end,
			onAbsoluteSizeChanged = UseResult,
			tag = UsePaneVariantsModuleResult.groupHeader.tag,
			testId = `{Frame.testId}--header`
		}, {
			Text = ReactModule.createElement(TextModule, {
				LayoutOrder = 1,
				tag = UsePaneVariantsModuleResult.groupHeaderText.tag,
				testId = `{Frame.testId}--text`,
				Text = Group.text
			}),
			Chevron = ReactModule.createElement(IconModule, {
				LayoutOrder = 2,
				name = Icon.ChevronLargeDown,
				Rotation = UseMemoResult1,
				testId = `{Frame.testId}--chevron`
			})
		}) else nil,
		Items = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			Size = if HasText then UseMemoResult else nil,
			tag = UsePaneVariantsModuleResult.groupItems.tag,
			testId = `{Frame.testId}--items`,
			Visible = IsExpanded or UseEasedProgressModuleResult2
		}, {
			Rows = ReactModule.createElement(ViewModule, {
				onAbsoluteSizeChanged = if HasText then function(Frame)
					-- upvalues: UseBindingResult2 (copy)
					UseBindingResult2(Frame.AbsoluteSize.Y)
				end else nil,
				tag = UsePaneVariantsModuleResult.groupRows.tag,
				testId = `{Frame.testId}--rows`
			}, Elements)
		})
	})
end)