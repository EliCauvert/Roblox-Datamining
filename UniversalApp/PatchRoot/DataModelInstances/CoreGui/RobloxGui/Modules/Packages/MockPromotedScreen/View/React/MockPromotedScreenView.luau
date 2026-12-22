local Parent = script:FindFirstAncestor("MockPromotedScreen").Parent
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
			Text = "Promoted Screen: the contextual Screen a promotable Sheet becomes (Progressive Promotion). It is a new Screen Context with EntryType=Contextual, and the Sheet it came from is gone: the source context is suspended without it. Close or Back is Closure and returns to the source, with no Sheet; it never collapses back into one. Pages pushed on it belong to its own PageStack.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockPromotedScreenBlurb",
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
		tag = "size-full-0 auto-y col gap-medium data-testid=MockPromotedScreenView"
	}, config)
end