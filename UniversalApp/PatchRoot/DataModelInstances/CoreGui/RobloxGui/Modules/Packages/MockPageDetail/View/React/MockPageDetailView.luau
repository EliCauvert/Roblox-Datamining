local Parent = script:FindFirstAncestor("MockPageDetail").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local config = {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Page with the Detail layout (Page.Detail): a depth 1+ page on the active Screen's PageStack, as Page.Discovery, using the Detail layout for one primary subject (the full-page experience details case).",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockPageDetailBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		CreateChat = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockPageDetailCreateChat",
			LayoutOrder = 2,
			Text = `Header createChat presses: {UseViewModelModuleResult(ViewModel.createChatPresses)}`,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 3,
			textArea = true,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		})
	}
	
	for i, value in UseViewModelModuleResult(ViewModel.links) do
		config[value.name] = TypedReactModule.createElement(FoundationModule.Button, {
			text = value.label,
			LayoutOrder = 4 + i,
			onActivated = function()
				-- upvalues: ViewModel (copy), value (copy)
				ViewModel.onOpen(value.name)
			end
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockPageDetailView"
	}, config)
end