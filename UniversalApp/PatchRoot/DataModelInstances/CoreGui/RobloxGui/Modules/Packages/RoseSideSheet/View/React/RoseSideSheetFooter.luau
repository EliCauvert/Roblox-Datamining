local Parent = script:FindFirstAncestor("RoseSideSheet").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local IconName = FoundationModule.Enums.IconName
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), IconName (copy), ButtonVariant (copy), FillBehavior (copy)
	local ViewModel = p1.viewModel
	local v1 = UseViewModelModule(ViewModel)(ViewModel.footer)
	
	local function _(p2)
		-- upvalues: ViewModel (copy)
		return function()
			-- upvalues: ViewModel (upval), p2 (copy)
			ViewModel.onActivate(p2)
		end
	end
	
	local Id = v1.leave.id
	local config = {
		LayoutOrder = 1,
		text = v1.leave.label,
		icon = if v1.leave.icon == nil then nil else IconName[v1.leave.icon],
		variant = ButtonVariant.SoftEmphasis,
		fillBehavior = FillBehavior.Fill,
		onActivated = function()
			-- upvalues: ViewModel (copy), Id (copy)
			ViewModel.onActivate(Id)
		end,
		testId = v1.leave.id
	}
	local Id1 = v1.respawn.id
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "col size-full-0 auto-y bg-surface-0 data-testid=Footer"
	}, {
		Divider = TypedReactModule.createElement(FoundationModule.Divider, { LayoutOrder = 1 }),
		Buttons = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row size-full-0 auto-y gap-medium padding-y-large padding-x-xlarge",
			LayoutOrder = 2
		}, {
			Leave = TypedReactModule.createElement(FoundationModule.Button, config),
			Respawn = TypedReactModule.createElement(FoundationModule.Button, {
				LayoutOrder = 2,
				text = v1.respawn.label,
				icon = if v1.respawn.icon == nil then nil else IconName[v1.respawn.icon],
				variant = ButtonVariant.Standard,
				fillBehavior = FillBehavior.Fill,
				onActivated = function()
					-- upvalues: ViewModel (copy), Id1 (copy)
					ViewModel.onActivate(Id1)
				end,
				testId = v1.respawn.id
			})
		})
	})
end