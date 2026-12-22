local Parent = script:FindFirstAncestor("MockAffixedConditional").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockAffixedConditionalView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Affixed Elements, Conditional: affixed elements whose presence adapts to the active page or Screen state. This page keeps the top bar (with Back) and declares navBar = hidden, so only the navigation bar is absent while it is on top; it returns on Back.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockAffixedConditionalBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		})
	})
end