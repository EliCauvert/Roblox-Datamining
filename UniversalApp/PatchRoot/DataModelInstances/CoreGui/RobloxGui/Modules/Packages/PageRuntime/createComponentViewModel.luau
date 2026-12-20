local Parent = script:FindFirstAncestor("PageRuntime").Parent
local HostScopeModule = require(Parent.Host.HostScope)
local SignalsModule = require(Parent.Signals)
local ViewModelTreeModule = require(script.Parent.ViewModelTree)
local ContextTetheredModule = require(script.Parent.contextTethered)
local CreateScopeModule = require(script.Parent.createScope)
local ViewModelParentModule = require(script.Parent.viewModelParent)
local PageRuntimeComponentInstanceCounter = HostScopeModule.declare("PageRuntime.componentInstanceCounter", function()
	return { count = 0 }
end)

local function lazyField(ParentRecord, Key)
	-- upvalues: ViewModelParentModule (copy)
	return if Key == "whileAttached" then ViewModelParentModule.makeWhileAttached(ParentRecord) elseif Key == "createChild" then ViewModelParentModule.makeCreateChild(ParentRecord) elseif Key == "createOptionalChild" then ViewModelParentModule.makeCreateOptionalChild(ParentRecord) elseif Key == "createLazyChild" then ViewModelParentModule.makeCreateLazyChild(ParentRecord) elseif Key == "createChildren" then ViewModelParentModule.makeCreateChildren(ParentRecord) elseif Key == "defaultFocus" then ViewModelParentModule.makeDefaultFocus(ParentRecord) elseif Key == "defaultFocusRef" then ViewModelParentModule.makeDefaultFocusRef(ParentRecord) elseif Key == "defer" then ViewModelParentModule.makeDefer(ParentRecord) else nil
end

local function sharedFor(Inherited)
	-- upvalues: lazyField (copy)
	local ContextShared = Inherited.contextShared
	
	if ContextShared == nil then
		local EntryKey = Inherited.entryKey
		local Entry = Inherited.entry
		local FocusFrames = Inherited.focusFrames
		local Page = Inherited.page
		local NavPlacement = Inherited.navPlacement
		local ChromeLayout = Inherited.chromeLayout
		local PaneBounds = Inherited.paneBounds
		local IsEntryActive = Inherited.isEntryActive
		local Companion = Inherited.companion
		local ContextShared1 = {
			metatable = table.freeze({
				__index = function(p1, Key)
					-- upvalues: EntryKey (copy), Entry (copy), FocusFrames (copy), Page (copy), NavPlacement (copy), ChromeLayout (copy), PaneBounds (copy), IsEntryActive (copy), Companion (copy), lazyField (upval)
					if Key == "entryKey" then
						return EntryKey
					end
					if Key == "entry" then
						return Entry
					end
					if Key == "focusFrames" then
						return FocusFrames
					end
					if Key == "page" then
						return Page
					end
					if Key == "navPlacement" then
						return NavPlacement
					end
					if Key == "chromeLayout" then
						return ChromeLayout
					end
					if Key == "paneBounds" then
						return PaneBounds
					end
					if Key == "isEntryActive" then
						return IsEntryActive
					end
					if Key == "companion" then
						return Companion
					end
					local LazyFieldResult = lazyField(p1.parentRecord, Key)
					
					if LazyFieldResult ~= nil then
						p1[Key] = LazyFieldResult
					end
					return LazyFieldResult
				end
			}),
			source = {
				tethered = Inherited.tethered,
				focusFrames = Inherited.focusFrames
			}
		}
		Inherited.contextShared = ContextShared1
		
		return ContextShared1
	else
		return ContextShared
	end
end

local function contextOf(ParentRecord, Scope, Callback, InstanceKey)
	-- upvalues: sharedFor (copy), ContextTetheredModule (copy)
	local Inherited = ParentRecord.inherited
	local SharedForResult = sharedFor(Inherited)
	
	return (setmetatable({
		scope = Scope,
		inputs = Callback,
		peekInputs = function()
			-- upvalues: Callback (copy)
			return Callback(false)
		end,
		instanceKey = InstanceKey,
		tethered = ContextTetheredModule(Scope, SharedForResult.source, InstanceKey, Inherited.entryKey),
		attached = ParentRecord.attached,
		parentRecord = ParentRecord
	}, SharedForResult.metatable))
end

return table.freeze({
	createOwned = function(p1, p2, Callback, Callback1, p3, p4)
		-- upvalues: PageRuntimeComponentInstanceCounter (copy), CreateScopeModule (copy), SignalsModule (copy), ViewModelParentModule (copy), contextOf (copy), ViewModelTreeModule (copy)
		local GetResult = PageRuntimeComponentInstanceCounter.get()
		GetResult.count += 1
		local Text: string = `{p2.name}:{GetResult.count}`
		local ScopeModule, ScopeModule2 = CreateScopeModule()
		local AttachedFunction = p1.attached
		local AttachedFunction1 = if Callback1 == nil then AttachedFunction else SignalsModule.createComputed(function(p5)
			-- upvalues: AttachedFunction (copy), Callback1 (copy)
			return AttachedFunction(p5) and Callback1(p5)
		end)
		local KeyFunction = p2.key
		local config = {
			viewModel = nil,
			name = p2.name,
			key = if KeyFunction == nil then if p3 == nil then Text else p3 else KeyFunction(Callback(false)),
			attached = AttachedFunction1,
			children = {}
		}
		local IsTransparent = p2.transparent == true
		local Parent = ViewModelParentModule.newParent(ScopeModule, if IsTransparent then p1.node else config, AttachedFunction1, p4, false)
		local ContextOfResult = contextOf(Parent, ScopeModule, Callback, Text)
		local Success, Result = pcall(p2.viewModel, ContextOfResult)
		
		if not Success then
			ViewModelParentModule.disposeChildren(Parent)
			ScopeModule2()
			error(Result, 0)
		end
		config.viewModel = Result
		Parent.viewModel = Result
		Parent.built = true
		
		if p1.inherited.host ~= nil then
			ViewModelTreeModule.setDefaultFocusRef(Result, ContextOfResult.defaultFocusRef)
			ViewModelTreeModule.setParentRecord(Result, Parent)
			ScopeModule.onDispose(ViewModelTreeModule.recordsReleaser(Result))
		end
		if not IsTransparent then
			ScopeModule.onDispose(ViewModelParentModule.registerNode(p1, config))
		end
		ScopeModule.onDispose(function()
			-- upvalues: ViewModelParentModule (upval), Parent (copy)
			ViewModelParentModule.disposeChildren(Parent)
		end)
		local Owned = p1.owned or {}
		p1.owned = Owned
		local Live = p1.live or {}
		p1.live = Live
		Owned[Result] = Parent
		
		local function dispose()
			-- upvalues: Owned (copy), Result (copy), Parent (copy), Live (copy), ScopeModule2 (copy)
			if Owned[Result] == Parent then
				Owned[Result] = nil
			end
			Live[Parent] = nil
			ScopeModule2()
		end
		
		Live[Parent] = dispose
		
		return Result, dispose
	end
})