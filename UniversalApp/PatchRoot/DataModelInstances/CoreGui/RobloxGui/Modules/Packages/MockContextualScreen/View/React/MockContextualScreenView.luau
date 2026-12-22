local Parent = script:FindFirstAncestor("MockContextualScreen").Parent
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
			Text = "Contextual Screen: a Screen entered by navigation or a deep link rather than from the navigation items. It becomes a new Screen Context with EntryType=Contextual, suspending the one it came from. Its exit is Closure (the Close action or Back), which returns to the suspended context; switching tabs drops it. Pages pushed on it belong to its own PageStack.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockContextualScreenBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		})
	}
	
	for i, value in UseViewModelModuleResult(ViewModel.links) do
		config[value.name] = TypedReactModule.createElement(FoundationModule.Button, {
			text = value.label,
			LayoutOrder = 3 + i,
			onActivated = function()
				-- upvalues: ViewModel (copy), value (copy)
				ViewModel.onOpen(value.name)
			end
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockContextualScreenView"
	}, config)
end