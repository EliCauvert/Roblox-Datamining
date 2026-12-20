local Parent = script:FindFirstAncestor("AppShellDev").Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)

local function noop() end

local function viewportWidth(p1)
	-- upvalues: Parent (copy)
	return require(Parent.Host.RuntimeHost).getRuntimeHost().getDisplayStore().getViewportSize(p1 or false).X
end

return function(Callback: (any) -> ())
	-- upvalues: Parent (copy), SignalsModule (copy), noop (copy), viewportWidth (copy), TypedReactModule (copy)
	local Disposes = {}
	local Count = 0
	Callback(function()
		-- upvalues: Disposes (ref)
		local Disposes1 = Disposes
		Disposes = {}
		
		for i = #Disposes1, 1, -1 do
			Disposes1[i]()
		end
	end)
	
	return function(p1, p2)
		-- upvalues: Count (ref), Parent (upval), SignalsModule (upval), noop (upval), viewportWidth (upval), Disposes (ref), TypedReactModule (upval)
		Count += 1
		local CreateEntryPresentationModule = require(Parent.AppShell.createEntryPresentation)
		local Name = if p2 and p2.name then p2.name else "TestEntry"
		local Text: string = `{Name}-{Count}`
		local Scope, Dispose = require(Parent.AppShell.createEntryScope)()
		local Frozen = table.freeze(table.clone(if p2 and p2.routeParameters then p2.routeParameters else {}))
		local Callback = nil
		local Callback2 = nil
		
		if p2 and p2.changingRouteParameters then
			Callback, Callback2 = SignalsModule.createSignal(Frozen)
		end
		local Frozen1 = table.freeze({
			kind = "page",
			openedAt = 0,
			openCause = "initial",
			key = Text,
			name = Name,
			routeParameters = Frozen,
			scope = Scope
		})
		local EntryPresentationModule = CreateEntryPresentationModule(if p2 and p2.presentation then p2.presentation else "page")
		local Callback1 = nil
		local EntryViewModel = p1.createEntryViewModel(Frozen1, {
			tethered = nil,
			routeParameters = function(p3)
				-- upvalues: Callback (ref), Frozen (copy)
				return if Callback then Callback(p3 or false) else Frozen
			end,
			setBackHandler = function(_)
				-- upvalues: noop (upval)
				return noop
			end,
			setDismissHandler = function(_)
				-- upvalues: noop (upval)
				return noop
			end,
			presentation = EntryPresentationModule,
			focusFrames = if p2 then p2.focusFrames else nil,
			companion = if p2 then p2.companion else nil,
			chromeLayout = if p2 then p2.chromeLayout else nil,
			width = if p2 and p2.width then p2.width else viewportWidth,
			margin = if p2 then p2.margin else nil,
			height = if p2 then p2.height else nil,
			defaultFocusRef = if p2 then p2.defaultFocusRef else nil,
			holdReveal = if p2 then p2.holdReveal else nil,
			waitsForData = if p2 then p2.waitsForData else nil,
			header = { addAction = noop, removeAction = noop },
			onReentered = function(p3)
				-- upvalues: Callback1 (ref)
				Callback1 = p3
				
				return function()
					-- upvalues: Callback1 (upval)
					Callback1 = nil
				end
			end,
			whenOpened = function(Callback: () -> ())
				Callback()
			end
		})
		table.insert(Disposes, Dispose)
		local RetapTarget = nil
		local ScrollSource = nil
		local Entry = {
			sheet = false,
			isView = false,
			scrollingFrame = nil,
			key = Text,
			name = Name,
			kind = Frozen1.kind,
			routeParameters = Frozen,
			scope = Scope,
			openedAt = Frozen1.openedAt,
			openCause = Frozen1.openCause,
			chromeLayout = if p2 then p2.chromeLayout else nil,
			contentBleedTop = if p2 and p2.chromeLayout then p2.chromeLayout.getContentBleed().top else 0,
			getLoadingHost = if p2 then p2.getLoadingHost else nil,
			setScrollSource = function(Value)
				-- upvalues: ScrollSource (ref)
				ScrollSource = Value
				
				return function()
					-- upvalues: ScrollSource (upval), Value (copy)
					if ScrollSource == Value then
						ScrollSource = nil
					end
				end
			end,
			setRetapTarget = function(Value)
				-- upvalues: RetapTarget (ref)
				RetapTarget = Value
				
				return function()
					-- upvalues: RetapTarget (upval), Value (copy)
					if RetapTarget == Value then
						RetapTarget = nil
					end
				end
			end,
			setBackHandler = function()
				-- upvalues: noop (upval)
				return noop
			end,
			reportSettled = noop,
			presentation = EntryPresentationModule,
			viewModel = EntryViewModel
		}
		table.freeze(Entry)
		
		return {
			entry = Entry,
			viewModel = EntryViewModel,
			retapTarget = function()
				-- upvalues: RetapTarget (ref)
				return RetapTarget
			end,
			scrollSource = function()
				-- upvalues: ScrollSource (ref)
				return ScrollSource
			end,
			element = function(p3, Tbl)
				-- upvalues: Entry (copy), TypedReactModule (upval)
				local Copy = if Tbl then table.clone(Tbl) else {}
				Copy.entry = Entry
				
				return TypedReactModule.createElement(p3, Copy)
			end,
			reenter = function(p3)
				-- upvalues: Callback1 (ref)
				assert(Callback1, "reenter needs an entry whose ViewModel registers onReentered")
				Callback1(p3)
			end,
			setRouteParameters = function(List)
				-- upvalues: Callback (ref), Callback2 (ref)
				assert(Callback and Callback2, "setRouteParameters needs the entry made with changingRouteParameters")
				local Copy = table.clone(Callback(false))
				
				for i, value in List do
					Copy[i] = value
				end
				Callback2(table.freeze(Copy))
			end,
			dispose = Dispose
		}
	end
end