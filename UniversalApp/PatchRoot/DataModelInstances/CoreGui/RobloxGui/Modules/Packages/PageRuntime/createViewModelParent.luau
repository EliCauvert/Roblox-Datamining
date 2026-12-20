local RuntimeHostModule = require(script:FindFirstAncestor("PageRuntime").Parent.Host.RuntimeHost)
local CreateScopeModule = require(script.Parent.createScope)
local ViewModelParentModule = require(script.Parent.viewModelParent)
local ViewModelTreeModule = require(script.Parent.ViewModelTree)

return function(p1)
	-- upvalues: CreateScopeModule (copy), RuntimeHostModule (copy), ViewModelTreeModule (copy), ViewModelParentModule (copy)
	local P0 = p1 or {}
	local ScopeModule, ScopeModule2 = CreateScopeModule()
	local RuntimeHost = nil
	local RootKey = P0.rootKey
	local HoldRootResult = nil
	
	if RootKey == nil then
		HoldRootResult = {
			name = "parent",
			key = "parent",
			viewModel = nil,
			children = {}
		}
	else
		RuntimeHost = RuntimeHostModule.getRuntimeHost()
		local _, HoldRootResult3
		HoldRootResult, _, HoldRootResult3 = ViewModelTreeModule.holdRoot(RootKey, RootKey)
		ScopeModule.onDispose(HoldRootResult3)
	end
	local Root = ViewModelParentModule.newRoot(ScopeModule, HoldRootResult, P0.attached, {
		host = RuntimeHost,
		create = require(script.Parent.createComponentViewModel).createOwned,
		entryKey = P0.entryKey,
		entry = P0.entry,
		tethered = P0.tethered,
		focusFrames = P0.focusFrames,
		companion = P0.companion,
		page = P0.page,
		navPlacement = P0.navPlacement,
		chromeLayout = P0.chromeLayout,
		paneBounds = P0.paneBounds,
		isEntryActive = P0.isEntryActive,
		defaultFocusRef = P0.defaultFocusRef
	})
	local FieldsResult = ViewModelParentModule.fields(Root)
	
	return {
		scope = ScopeModule,
		attached = FieldsResult.attached,
		whileAttached = FieldsResult.whileAttached,
		defer = FieldsResult.defer,
		createChild = FieldsResult.createChild,
		createOptionalChild = FieldsResult.createOptionalChild,
		createLazyChild = FieldsResult.createLazyChild,
		createChildren = FieldsResult.createChildren,
		defaultFocus = FieldsResult.defaultFocus,
		defaultFocusTarget = Root.inherited.focusTarget
	}, ScopeModule2
end