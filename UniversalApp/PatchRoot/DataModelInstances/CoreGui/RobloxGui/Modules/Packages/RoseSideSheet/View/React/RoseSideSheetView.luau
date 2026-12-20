local Parent = script:FindFirstAncestor("RoseSideSheet").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local ControlTileModule = require(script.Parent.ControlTile)
local NavigationRowModule = require(script.Parent.NavigationRow)
local IconName = FoundationModule.Enums.IconName

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), ControlTileModule (copy), IconName (copy), NavigationRowModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local OnActivateFunction = ViewModel.onActivate
	
	local function _(p2)
		-- upvalues: OnActivateFunction (copy)
		return function()
			-- upvalues: OnActivateFunction (upval), p2 (copy)
			OnActivateFunction(p2)
		end
	end
	
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.experience)
	local Elements = {}
	
	for LayoutOrder, value in UseViewModelModuleResult(ViewModel.controls) do
		local Id = value.id
		Elements[value.id] = TypedReactModule.createElement(ControlTileModule, {
			label = value.label,
			icon = if value.icon == nil then nil else IconName[value.icon],
			onActivated = function()
				-- upvalues: OnActivateFunction (copy), Id (copy)
				OnActivateFunction(Id)
			end,
			layoutOrder = LayoutOrder,
			testId = value.id
		})
	end
	local Elements1 = {}
	
	for LayoutOrder1, value1 in UseViewModelModuleResult(ViewModel.rows) do
		local Id1 = value1.id
		Elements1[value1.id] = TypedReactModule.createElement(NavigationRowModule, {
			label = value1.label,
			icon = if value1.icon == nil then nil else IconName[value1.icon],
			onActivated = function()
				-- upvalues: OnActivateFunction (copy), Id1 (copy)
				OnActivateFunction(Id1)
			end,
			layoutOrder = LayoutOrder1,
			testId = value1.id
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-none padding-x-xlarge padding-top-small padding-bottom-large data-testid=RoseSideSheetView"
	}, {
		Header = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row size-full-1000 align-y-center gap-small data-testid=Header",
			LayoutOrder = 1
		}, {
			Icon = TypedReactModule.createElement(FoundationModule.Image, {
				tag = "size-500 radius-small",
				LayoutOrder = 1,
				Image = UseViewModelModuleResultResult.icon
			}),
			Title = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "fill text-label-medium text-truncate-end content-emphasis data-testid=HeaderTitle",
				LayoutOrder = 2,
				Text = UseViewModelModuleResultResult.name
			})
		}),
		HeaderDivider = TypedReactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y padding-y-medium data-testid=HeaderDivider",
			LayoutOrder = 2
		}, {
			Line = TypedReactModule.createElement(FoundationModule.Divider)
		}),
		Controls = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row wrap size-full-0 auto-y gap-medium data-testid=Controls",
			LayoutOrder = 3
		}, Elements),
		ControlsDivider = TypedReactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y padding-y-medium data-testid=ControlsDivider",
			LayoutOrder = 4
		}, {
			Line = TypedReactModule.createElement(FoundationModule.Divider)
		}),
		Rows = TypedReactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y gap-none data-testid=Rows",
			LayoutOrder = 5
		}, Elements1)
	})
end