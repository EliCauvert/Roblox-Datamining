local Parent = script:FindFirstAncestor("AppShell").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local CompanionEntryModule = require(script.Parent.CompanionEntry)

local function _()
	return require(script.Parent.DialogEntry)
end

local _ = function()
	return require(script.Parent.SheetEntry)
end

local _ = function()
	return require(script.Parent.SpotlightEntry)
end

return TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), CompanionEntryModule (copy)
	local Layout = p1.layout
	local Layer = p1.layer
	local UseSignalStateResult = SignalsReactModule.useSignalState(Layout.transientPresentation.entries(Layer))
	local Surfaces = UseSignalStateResult.surfaces
	local Closing = UseSignalStateResult.closing
	local Elements = {
		Companion = TypedReactModule.createElement(CompanionEntryModule, {
			layout = Layout,
			renderEntry = p1.renderEntry,
			layer = Layer
		})
	}
	
	local function _(Surface, IsClosing)
		-- upvalues: Elements (copy), TypedReactModule (upval), Layout (copy), p1 (copy), Layer (copy)
		Elements[Surface.entry.key] = TypedReactModule.createElement(require(script.Parent.SheetEntry), {
			layout = Layout,
			renderEntry = p1.renderEntry,
			surface = Surface,
			layer = Layer,
			isClosing = IsClosing
		})
	end
	
	for _, Surface in Closing do
		if Surface.element == "spotlight" then
			Elements[Surface.entry.key] = TypedReactModule.createElement(require(script.Parent.SpotlightEntry), {
				isClosing = true,
				layout = Layout,
				renderEntry = p1.renderEntry,
				surface = Surface,
				field = p1.spotlightField
			})
		else
			Elements[Surface.entry.key] = TypedReactModule.createElement(require(script.Parent.SheetEntry), {
				isClosing = true,
				layout = Layout,
				renderEntry = p1.renderEntry,
				surface = Surface,
				layer = Layer
			})
		end
	end
	for _, surface in Surfaces do
		if surface.element == "dialog" then
			Elements[surface.entry.key] = TypedReactModule.createElement(require(script.Parent.DialogEntry), {
				layout = Layout,
				renderEntry = p1.renderEntry,
				surface = surface
			})
		elseif surface.element == "spotlight" then
			Elements[surface.entry.key] = TypedReactModule.createElement(require(script.Parent.SpotlightEntry), {
				layout = Layout,
				renderEntry = p1.renderEntry,
				surface = surface,
				field = p1.spotlightField
			})
		else
			Elements[surface.entry.key] = TypedReactModule.createElement(require(script.Parent.SheetEntry), {
				isClosing = false,
				layout = Layout,
				renderEntry = p1.renderEntry,
				surface = surface,
				layer = Layer
			})
		end
	end
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, Elements)
end)