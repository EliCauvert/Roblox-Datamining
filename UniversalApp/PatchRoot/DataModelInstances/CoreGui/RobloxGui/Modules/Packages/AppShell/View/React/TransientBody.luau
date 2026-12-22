local Parent = script:FindFirstAncestor("AppShell").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local UseEntryHandleModule = require(script.Parent.useEntryHandle)
local UseTextModule = require(Parent.Localization.View.React.useText)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)

return {
	TransientBody = TypedReactModule.memo(function(p1)
		-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), TypedFoundationHooksReactModule (copy), UseEntryHandleModule (copy)
		local Layout = p1.layout
		local Entry = p1.entry
		local Key = Entry.key
		local Transient = Layout.shell.registry.getTransient(Entry.name, Entry.element)
		local IsDoesFillLayer = p1.doesFillLayer == true
		local UseSignalBindingResult = SignalsReactModule.useSignalBinding(TypedReactModule.useCallback(function(p2): boolean
			-- upvalues: Layout (copy), Key (copy)
			local SurfacesResult = Layout.surfaces(p2)
			
			for _, value in { SurfacesResult.transients, SurfacesResult.appTransients } do
				for _, value1 in value do
					if value1.entry.key == Key then
						return true
					end
				end
			end
			return false
		end, { Layout, Key }))
		local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
		local UseEntryHandleModuleResult = UseEntryHandleModule(Layout, Entry, {
			sheet = not IsDoesFillLayer,
			scrollingFrame = p1.scrollingFrame,
			contentInset = if p1.scrollingFrame == nil then nil else UseTokensResult.Padding.Medium
		})
		local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(TypedReactModule.useMemo(function()
			-- upvalues: Layout (copy), Entry (copy)
			return Layout.entryWidthOf(Entry)
		end, { Layout, Entry }))
		local Frame = TypedReactModule.createElement("Frame", {
			AutomaticSize = if IsDoesFillLayer then Enum.AutomaticSize.None else Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Interactable = UseSignalBindingResult,
			Size = UDim2.fromScale(1, if IsDoesFillLayer then 1 else 0),
			ref = p1.bodyRef,
			[TypedReactModule.Tag] = `data-testid=TransientBody-{Entry.name}`
		}, {
			Screen = if Transient then p1.renderEntry(UseEntryHandleModuleResult, Transient) else nil
		})
		
		return if IsDoesFillLayer or p1.container == nil then Frame else TypedReactModule.createElement("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Size = UseSignalBindingResult1:map(function(XOffset): UDim2
				return UDim2.new(0, XOffset, 0, 0)
			end),
			[TypedReactModule.Tag] = `data-testid=ShellFoundationContainer.{p1.container}`
		}, { Body = Frame })
	end),
	TitleText = TypedReactModule.memo(function(p3)
		-- upvalues: UseTextModule (copy), TypedReactModule (copy), FoundationModule (copy)
		return TypedReactModule.createElement(FoundationModule.Text, {
			tag = "text-heading-small content-emphasis text-truncate-end text-align-x-left",
			Text = UseTextModule(p3.titleKey)
		})
	end),
	DialogTitle = TypedReactModule.memo(function(p3)
		-- upvalues: UseTextModule (copy), TypedReactModule (copy), FoundationModule (copy)
		return TypedReactModule.createElement(FoundationModule.Dialog.Title, { text = UseTextModule(p3.titleKey) })
	end)
}