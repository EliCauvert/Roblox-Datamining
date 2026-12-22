local Parent = script:FindFirstAncestor("DemoList").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local Badge = {
	kind = "count",
	count = TypedReactModule.createBinding(5)
}
local Badge1 = {
	kind = "count",
	count = TypedReactModule.createBinding(120)
}
local Badge2 = {
	kind = "dot",
	visible = TypedReactModule.createBinding(true)
}

local function previewPressed() end

local function HeaderBarBadgePreview(Frame)
	-- upvalues: Parent (copy), FoundationModule (copy), TypedReactModule (copy), previewPressed (copy), Badge (copy), Badge1 (copy), Badge2 (copy)
	local HeaderBarIconButtonViewModule = require(Parent.HeaderBarIconButton.Components.HeaderBarIconButton.View.React.HeaderBarIconButtonView)
	local IconName = FoundationModule.Enums.IconName
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "auto-xy row align-y-center gap-xsmall data-testid=DemoListBadgePreview",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Label = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Top bar badges",
			tag = "auto-xy shrink text-truncate-end text-body-medium content-default",
			LayoutOrder = 1
		}),
		Count = TypedReactModule.createElement(HeaderBarIconButtonViewModule, {
			layoutOrder = 2,
			icon = IconName.Bell,
			onActivated = previewPressed,
			badge = Badge
		}),
		OverMax = TypedReactModule.createElement(HeaderBarIconButtonViewModule, {
			layoutOrder = 3,
			icon = IconName.Bell,
			onActivated = previewPressed,
			badge = Badge1
		}),
		Dot = TypedReactModule.createElement(HeaderBarIconButtonViewModule, {
			layoutOrder = 4,
			icon = IconName.Robux,
			onActivated = previewPressed,
			badge = Badge2
		})
	})
end

local function entryRow(p1, LayoutOrder, Callback)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local config = {
		Select = TypedReactModule.createElement(FoundationModule.Button, {
			LayoutOrder = 1,
			text = p1.label,
			onActivated = function()
				-- upvalues: Callback (copy), p1 (copy)
				Callback(p1.name)
			end
		})
	}
	
	if #p1.openItems > 0 then
		config.NotToSpec = TypedReactModule.createElement(FoundationModule.Badge, {
			LayoutOrder = 2,
			text = `Not to the specification: {table.concat(p1.openItems, ", ")}`,
			variant = FoundationModule.Enums.BadgeVariant.Warning
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "row size-full-0 auto-y align-y-center gap-small",
		BackgroundTransparency = 1,
		LayoutOrder = LayoutOrder
	}, config)
end

local function groupTools(p1, p2, Callback)
	-- upvalues: TypedReactModule (copy), HeaderBarBadgePreview (copy), MarginFixtureModule (copy), FoundationModule (copy)
	return if p1.id == "screens" then {
		HeaderBarBadgePreview = TypedReactModule.createElement(HeaderBarBadgePreview, { LayoutOrder = 1 })
	} elseif p1.id == "regions" then {
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 1,
			popover = Callback(p2.marginPopover),
			menu = Callback(p2.marginMenu)
		})
	} elseif p1.id == "data" then {
		Fixtures = TypedReactModule.createElement(FoundationModule.Toggle, {
			label = "Fixtures",
			LayoutOrder = 1,
			isChecked = Callback(p2.fixturesOn),
			onActivated = p2.onToggleFixtures
		}),
		Reload = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Reload",
			LayoutOrder = 2,
			onActivated = p2.onReload
		})
	} else {}
end

local function groupSection(p1, LayoutOrder, ViewModel, p2)
	-- upvalues: entryRow (copy), groupTools (copy), TypedReactModule (copy), FoundationModule (copy)
	local t = {}
	
	for i, entry in p1.entries do
		t[entry.name] = entryRow(entry, i, ViewModel.onSelect)
	end
	local GroupToolsResult = groupTools(p1, ViewModel, p2)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		BackgroundTransparency = 1,
		tag = `size-full-0 auto-y col gap-small data-testid=DemoListGroup-{p1.id}`,
		LayoutOrder = LayoutOrder
	}, {
		Heading = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-heading-small content-emphasis",
			LayoutOrder = 1,
			Text = p1.title,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Description = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-body-medium content-muted",
			TextWrapped = true,
			LayoutOrder = 2,
			Text = p1.description,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Routes = if #p1.entries > 0 then TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y col gap-small",
			LayoutOrder = 3,
			BackgroundTransparency = 1
		}, t) else nil,
		Tools = if next(GroupToolsResult) == nil then nil else TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y col gap-small",
			LayoutOrder = 4,
			BackgroundTransparency = 1
		}, GroupToolsResult)
	})
end

return function(p3)
	-- upvalues: UseViewModelModule (copy), groupSection (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p3.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local t = {}
	
	for i, value in UseViewModelModuleResult(ViewModel.groups) do
		t[`Group-{value.id}`] = groupSection(value, i, ViewModel, UseViewModelModuleResult)
	end
	if #UseViewModelModuleResult(ViewModel.templateWide) > 0 then
		t.TemplateWide = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row size-full-0 auto-y align-y-center gap-small padding-medium bg-surface-0 data-testid=DemoListTemplateWide",
			LayoutOrder = 0
		}, {
			Badge = TypedReactModule.createElement(FoundationModule.Badge, {
				LayoutOrder = 1,
				text = `Not to the specification: {table.concat(UseViewModelModuleResult(ViewModel.templateWide), ", ")}`,
				variant = FoundationModule.Enums.BadgeVariant.Warning
			}),
			Label = TypedReactModule.createElement(FoundationModule.Text, {
				Text = "All pages (generated page template)",
				tag = "auto-xy shrink text-truncate-end text-body-medium content-default",
				LayoutOrder = 2
			})
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-large data-testid=DemoListView",
		BackgroundTransparency = 1
	}, t)
end