local Parent = script:FindFirstAncestor("MockAsyncFocus").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local DefaultFocusRef = p1.defaultFocusRef
	local config = {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Async focus: the list arrives 2 s after the page mounts. Until then the selection is on the Open Dialog button (the first selectable thing). When the list loads, the selection moves to the third item, but only if you have not moved it yourself since the page took focus. The third item puts the `defaultFocusRef` prop on itself; nothing else is wired. Open Dialog presents a Dialog whose action arrives after 2 s: the X shows until then, and the selection moves to the action only if you have not moved it.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockAsyncFocusBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Activated = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockAsyncFocusActivated",
			TextWrapped = true,
			LayoutOrder = 2,
			Text = "Activated: " .. UseViewModelModuleResult(ViewModel.activated),
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		OpenDialog = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Open Dialog (action arrives after 2 s)",
			LayoutOrder = 3,
			onActivated = ViewModel.onOpenDialog
		}),
		Status = if UseViewModelModuleResult(ViewModel.loaded) then nil else TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Loading...",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockAsyncFocusLoading",
			LayoutOrder = 4,
			TextXAlignment = Enum.TextXAlignment.Left
		})
	}
	
	if UseViewModelModuleResult(ViewModel.loaded) then
		for i, Text in UseViewModelModuleResult(ViewModel.items) do
			config["Item" .. i] = TypedReactModule.createElement(FoundationModule.Button, {
				text = Text,
				ref = if i == 3 then DefaultFocusRef else nil,
				LayoutOrder = 4 + i,
				onActivated = function()
					-- upvalues: ViewModel (copy), Text (copy)
					ViewModel.onActivateItem(Text)
				end
			})
		end
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockAsyncFocusView"
	}, config)
end