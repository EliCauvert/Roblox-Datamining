local Parent = script:FindFirstAncestor("RoseChrome").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ImageButtonModule = require(script.Parent.ImageButton)
local UseKeepOutAreaModule = require(script.Parent.useKeepOutArea)
local IconName = FoundationModule.Enums.IconName
local BackgroundStyle = { Transparency = 1 }

local function iconButtons(Pill, Callback)
	-- upvalues: ImageButtonModule (copy), TypedReactModule (copy), FoundationModule (copy), IconName (copy)
	local Elements = {}
	
	for LayoutOrder, value in Pill do
		local Icon = value.icon
		
		local function activate()
			-- upvalues: Callback (copy), value (copy)
			Callback(value.id)
		end
		
		if Icon ~= nil then
			if ImageButtonModule.isImage(Icon) then
				Elements[value.id] = TypedReactModule.createElement(ImageButtonModule.ImageButton, {
					image = Icon,
					onActivated = activate,
					layoutOrder = LayoutOrder,
					testId = value.id
				})
			else
				Elements[value.id] = TypedReactModule.createElement(FoundationModule.IconButton, {
					icon = IconName[Icon],
					onActivated = activate,
					LayoutOrder = LayoutOrder,
					testId = value.id
				})
			end
		end
	end
	return Elements
end

return function(p1)
	-- upvalues: UseKeepOutAreaModule (copy), TypedReactModule (copy), FoundationModule (copy), iconButtons (copy), BackgroundStyle (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full data-testid=RoseChrome",
		backgroundStyle = BackgroundStyle
	}, {
		TopLeft = TypedReactModule.createElement(FoundationModule.View, {
			tag = "col auto-y gap-small padding-large data-testid=TopLeft",
			Size = UDim2.fromScale(1, 0)
		}, {
			Pill = TypedReactModule.createElement(FoundationModule.View, {
				tag = "row auto-xy padding-x-xsmall radius-circle bg-over-media-0 data-testid=Pill",
				LayoutOrder = 0,
				ref = UseKeepOutAreaModule("Pill", ViewModel)
			}, {
				Tray = TypedReactModule.createElement(FoundationModule.View, { tag = "row auto-xy align-y-center data-testid=PillTray" }, (iconButtons(ViewModel.pill, ViewModel.onActivate)))
			})
		})
	})
end