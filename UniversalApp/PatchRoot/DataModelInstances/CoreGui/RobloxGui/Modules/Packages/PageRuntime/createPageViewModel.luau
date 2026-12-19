local Parent = script:FindFirstAncestor("PageRuntime").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SignalsModule = require(Parent.Signals)
local FocusRuleOfModule = require(script.Parent.focusRuleOf)
local Tbl = {}
table.freeze(Tbl)
local config = {
	addAction = function() end,
	removeAction = function() end
}

return function(p1)
	-- upvalues: SignalsModule (copy), Tbl (copy), RuntimeHostModule (copy), config (copy), FocusRuleOfModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p1.routeParameters or Tbl)
	local Scope, v1 = require(script.Parent.createScope)()
	local EntryKey = p1.entryKey
	local ViewModelParentModule = require(script.Parent.viewModelParent)
	local RuntimeHost = nil
	
	local function v13(_) end
	local HoldRootResult = nil
	
	if EntryKey == nil then
		HoldRootResult = {
			viewModel = nil,
			name = p1.resource.page,
			key = p1.resource.page,
			children = {}
		}
	else
		RuntimeHost = RuntimeHostModule.getRuntimeHost()
		local HoldRootResult3
		HoldRootResult, v13, HoldRootResult3 = require(script.Parent.ViewModelTree).holdRoot(EntryKey, p1.resource.page)
		Scope.onDispose(HoldRootResult3)
	end
	local Root = ViewModelParentModule.newRoot(Scope, HoldRootResult, p1.attached, {
		host = RuntimeHost,
		create = require(script.Parent.createComponentViewModel).createOwned,
		entryKey = EntryKey,
		entry = p1.entry,
		tethered = p1.tethered,
		focusFrames = p1.focusFrames,
		companion = p1.companion,
		page = p1.page,
		defaultFocusRef = p1.defaultFocusRef,
		navPlacement = p1.navPlacement,
		chromeLayout = p1.chromeLayout,
		paneBounds = p1.paneBounds,
		isEntryActive = p1.isEntryActive
	})
	local FieldsResult = ViewModelParentModule.fields(Root)
	local Success, Result = pcall(p1.create, {
		scope = Scope,
		data = p1.resource.data,
		resource = p1.resource,
		routeParameters = Signal,
		entry = p1.entry,
		tethered = require(script.Parent.contextTethered)(Scope, { tethered = p1.tethered, focusFrames = p1.focusFrames }, EntryKey or p1.resource.page, EntryKey),
		companion = p1.companion,
		presentation = p1.presentation or ViewModelParentModule.constantSource("page"),
		header = p1.header or config,
		setBackHandler = function(p2)
			-- upvalues: p1 (copy), Scope (copy)
			local SetBackHandlerFunction = p1.setBackHandler
			
			if SetBackHandlerFunction ~= nil then
				Scope.onDispose(SetBackHandlerFunction(p2))
			end
		end,
		setDismissHandler = function(p2)
			-- upvalues: p1 (copy), Scope (copy)
			local SetDismissHandlerFunction = p1.setDismissHandler
			
			if SetDismissHandlerFunction ~= nil then
				Scope.onDispose(SetDismissHandlerFunction(p2))
			end
		end,
		attached = FieldsResult.attached,
		whileAttached = FieldsResult.whileAttached,
		defer = FieldsResult.defer,
		createChild = FieldsResult.createChild,
		createOptionalChild = FieldsResult.createOptionalChild,
		createLazyChild = FieldsResult.createLazyChild,
		createChildren = FieldsResult.createChildren,
		defaultFocus = FieldsResult.defaultFocus,
		defaultFocusRef = FieldsResult.defaultFocusRef,
		entryKey = FieldsResult.entryKey,
		focusFrames = FieldsResult.focusFrames,
		page = FieldsResult.page,
		navPlacement = FieldsResult.navPlacement,
		chromeLayout = FieldsResult.chromeLayout,
		paneBounds = FieldsResult.paneBounds,
		isEntryActive = FieldsResult.isEntryActive
	})
	
	if not Success then
		v1()
		error(Result, 0)
	end
	Root.viewModel = Result
	
	if RuntimeHost ~= nil then
		local Page = p1.page
		
		if Page ~= nil then
			require(script.Parent.ViewModelTree).setPage(Result, Page)
		end
		local DefaultFocusRef = p1.defaultFocusRef
		require(script.Parent.ViewModelTree).setParentRecord(Result, Root)
		Scope.onDispose(require(script.Parent.ViewModelTree).recordsReleaser(Result))
		require(script.Parent.ViewModelTree).setDefaultFocusRef(Result, SignalsModule.createComputed(function(p2)
			-- upvalues: FocusRuleOfModule (upval), Root (copy), DefaultFocusRef (copy)
			return if FocusRuleOfModule(Root, p2) == nil then DefaultFocusRef else nil
		end))
	end
	local FocusFrames = p1.focusFrames
	
	if FocusFrames ~= nil and EntryKey ~= nil then
		local Signal1, Signal2_1 = SignalsModule.createSignal(false)
		local Connection = nil
		Scope.onDispose(function()
			-- upvalues: Connection (ref)
			if Connection ~= nil then
				Connection:Disconnect()
				Connection = nil
			end
		end)
		Scope.onDispose(SignalsModule.createEffect(function(p2)
			-- upvalues: Signal1 (copy), FocusRuleOfModule (upval), Root (copy), FocusFrames (copy), EntryKey (copy), Signal2_1 (copy), Connection (ref), p1 (copy)
			if Signal1(false) or FocusRuleOfModule(Root, p2) == nil then return end
			if FocusFrames.defaults(p2)[EntryKey] ~= nil then
				Signal2_1(true)
				
				return
			end
			if Connection == nil and p1.resource.uiStatus(p2) ~= "Loading" and FocusFrames.shown(EntryKey, p2) then
				Connection = FocusFrames.layoutStep():Connect(function()
					-- upvalues: Connection (upval), Signal2_1 (upval)
					if Connection ~= nil then
						Connection:Disconnect()
						Connection = nil
					end
					Signal2_1(true)
				end)
			end
		end))
		Scope.onDispose(FocusFrames.setPending(EntryKey, SignalsModule.createComputed(function(p2): boolean
			-- upvalues: FocusRuleOfModule (upval), Root (copy), Signal1 (copy)
			return FocusRuleOfModule(Root, p2) ~= nil and not Signal1(p2)
		end)))
	end
	v13(Result)
	
	return Result, v1, Signal2
end