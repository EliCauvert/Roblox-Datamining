-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local DividerModule = require(Foundation.Components.Divider)
local IconModule = require(Foundation.Components.Icon)
local OrientationModule = require(Foundation.Enums.Orientation)
local PaneGroupModule = require(script.Parent.PaneGroup)
local _ = require(script.Parent.PaneTypes)
local ScrollViewModule = require(Foundation.Components.ScrollView)
local StableFadeHostModule = require(script.Parent.Parent.StableFadeHost)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UsePaneVariantsModule = require(script.Parent.usePaneVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local Icon = BuilderIconsModule.Icon

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensModule (copy), UsePaneVariantsModule (copy), ReactModule (copy), PaneGroupModule (copy), ViewModule (copy), DividerModule (copy), OrientationModule (copy), StableFadeHostModule (copy), IconModule (copy), Icon (copy), TextModule (copy), ScrollViewModule (copy)
	local UsePaneVariantsModuleResult = UsePaneVariantsModule(UseTokensModule(), false)
	local Pane = p1.pane
	local UseRefResult = ReactModule.useRef(Pane)
	UseRefResult.current = Pane
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy)
		if p2.onActivated ~= nil then
			p2.onActivated()
			
			return
		end
		if UseRefResult.current.onActivated ~= nil then
			UseRefResult.current.onActivated(p2.id)
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: UseRefResult (copy)
		UseRefResult.current.onExpandedGroupChanged(p2, p3)
	end, {})
	local Id = nil
	local HasText = false
	
	if Pane.activeItemId ~= nil then
		for _, Group in Pane.groups do
			for _, Item in Group.items do
				if Item.id == Pane.activeItemId then
					Id = Group.id
					HasText = Group.text ~= nil
					break
				end
			end
			if Id ~= nil then break end
		end
	end
	ReactModule.useEffect(function()
		-- upvalues: Id (ref), HasText (ref), UseRefResult (copy)
		if Id == nil or not HasText then return end
		local Current = UseRefResult.current
		
		if Current.expandedGroups[Id] ~= true then
			Current.onExpandedGroupChanged(Id, true)
		end
	end, { Id, HasText, Pane.activeItemId })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return p1.openProgress:map(function(A: number): number
			return 1 - A
		end)
	end, { p1.openProgress })
	local Elements = {}
	
	for LayoutOrder, Group in Pane.groups do
		Elements[tostring(Group.id)] = ReactModule.createElement(PaneGroupModule, {
			activeItemId = if Group.id == Id then Pane.activeItemId else nil,
			group = Group,
			hasPaneAction = Pane.onActivated ~= nil,
			isExpanded = Pane.expandedGroups[Group.id] == true,
			LayoutOrder = LayoutOrder,
			onItemActivated = UseResult,
			onToggled = UseResult1,
			railTestId = p1.railTestId,
			testId = `{p1.testId}--group-{Group.id}`
		})
	end
	return ReactModule.createElement(ViewModule, {
		Position = p1.Position,
		Size = UDim2.new(0, p1.width, 1, 0),
		testId = p1.testId,
		Visible = Pane.isOpen or p1.isAnimating
	}, {
		Separator = ReactModule.createElement(DividerModule, {
			orientation = OrientationModule.Vertical,
			testId = `{p1.testId}--separator`,
			ZIndex = UsePaneVariantsModuleResult.separator.ZIndex
		}),
		FadingContent = ReactModule.createElement(StableFadeHostModule, {
			contentSize = Enum.AutomaticSize.None,
			isFading = p1.isAnimating,
			tag = UsePaneVariantsModuleResult.fadingContent.tag,
			transparency = UseMemoResult
		}, {
			Content = ReactModule.createElement(ViewModule, { tag = UsePaneVariantsModuleResult.content.tag }, {
				Header = ReactModule.createElement(ViewModule, {
					LayoutOrder = 1,
					tag = UsePaneVariantsModuleResult.header.tag,
					testId = `{p1.testId}--header`
				}, {
					Content = ReactModule.createElement(ViewModule, { tag = UsePaneVariantsModuleResult.headerContent.tag }, {
						Back = ReactModule.createElement(ViewModule, {
							onActivated = function()
								-- upvalues: UseRefResult (copy)
								UseRefResult.current.onClose()
							end,
							tag = UsePaneVariantsModuleResult.backRow.tag,
							testId = `{p1.testId}--back`
						}, {
							Leading = ReactModule.createElement(ViewModule, {
								LayoutOrder = 1,
								tag = UsePaneVariantsModuleResult.backLeading.tag
							}, {
								Icon = ReactModule.createElement(IconModule, { LayoutOrder = 1, name = Icon.ChevronLargeLeft })
							}),
							Text = ReactModule.createElement(TextModule, {
								LayoutOrder = 2,
								tag = UsePaneVariantsModuleResult.backText.tag,
								testId = `{p1.testId}--label`,
								Text = Pane.text
							})
						})
					}),
					HeaderDivider = ReactModule.createElement(ViewModule, { tag = UsePaneVariantsModuleResult.headerDivider.tag }, { Line = ReactModule.createElement(DividerModule, {}) })
				}),
				Body = ReactModule.createElement(ScrollViewModule, {
					LayoutOrder = 2,
					scroll = {
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.fromScale(1, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y
					},
					selection = { Selectable = false },
					tag = UsePaneVariantsModuleResult.body.tag,
					testId = `{p1.testId}--body`
				}, {
					List = ReactModule.createElement(ViewModule, { tag = UsePaneVariantsModuleResult.list.tag }, Elements)
				})
			})
		})
	})
end)