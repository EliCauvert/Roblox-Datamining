local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local SignalsModule = require(Parent.Signals)
local CreateControlFocusModule = require(Parent.AppFocus.createControlFocus)
local MenuMaxHeightModule = require(Parent.LayoutCore.menuMaxHeight)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local CreatePreviewStateModule = require(script.Parent.ViewModel.createPreviewState)
local ErrorCollectorModule = require(script.Parent.ErrorCollector)
local HubJsonReadsModule = require(script.Parent.HubJsonReads)
local HubJsonTreeModule = require(script.Parent.HubJsonTree)
local JsonDraftModule = require(script.Parent.JsonDraft)
local PreviewDataModule = require(script.Parent.PreviewData)
local PreviewEntriesModule = require(script.Parent.PreviewEntries)
local PreviewKeysModule = require(script.Parent.PreviewKeys)
local PreviewPayloadModule = require(script.Parent.PreviewPayload)
local PreviewSeedModule = require(script.Parent.PreviewSeed)
local PreviewSourcesModule = require(script.Parent.PreviewSources)
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})

local function _(Tbl, Key, p1)
	local Copy = table.clone(Tbl)
	Copy[Key] = p1
	
	return Copy
end

return function(p1)
	-- upvalues: PreviewSourcesModule (copy), ErrorCollectorModule (copy), CreatePreviewStateModule (copy), PreviewEntriesModule (copy), JsonDraftModule (copy), SignalsModule (copy), PreviewPayloadModule (copy), HubJsonReadsModule (copy), PreviewKeysModule (copy), Frozen (copy), PreviewSeedModule (copy), PreviewDataModule (copy), HubJsonTreeModule (copy), ChildNodeFunction (copy), MenuMaxHeightModule (copy), CreateControlFocusModule (copy), Frozen1 (copy)
	local NewPreviewSources = PreviewSourcesModule.create()
	local NewErrorCollector = ErrorCollectorModule.create(p1.defer)
	p1.scope.onDispose(NewPreviewSources.dispose)
	local PreviewStateModule = CreatePreviewStateModule(NewPreviewSources, NewErrorCollector)
	local GetModeFunction = PreviewStateModule.getMode
	local SetMode = PreviewStateModule.setMode
	local GetEnvironmentFunction = PreviewStateModule.getEnvironment
	local SetEnvironmentFunction = PreviewStateModule.setEnvironment
	local GetTemplateOwnerIdFunction = PreviewStateModule.getTemplateOwnerId
	local SetTemplateOwnerId = PreviewStateModule.setTemplateOwnerId
	local GetMockOwnerIdFunction = PreviewStateModule.getMockOwnerId
	local SetMockOwnerId = PreviewStateModule.setMockOwnerId
	local GetDraftOwnerIdFunction = PreviewStateModule.getDraftOwnerId
	local SetDraftOwnerId = PreviewStateModule.setDraftOwnerId
	local GetCanvasSizeFunction = PreviewStateModule.getCanvasSize
	local SetCanvasSize = PreviewStateModule.setCanvasSize
	local SetPane = PreviewStateModule.setPane
	local GetSelectedTemplateId = PreviewStateModule.getSelectedTemplateId
	local SetSelectedTemplateIdFunction = PreviewStateModule.setSelectedTemplateId
	local GetSelectedMockIdFunction = PreviewStateModule.getSelectedMockId
	local SetSelectedMockIdFunction = PreviewStateModule.setSelectedMockId
	local GetMappingSourceFunction = PreviewStateModule.getMappingSource
	local SetMappingSourceFunction = PreviewStateModule.setMappingSource
	local GetSelectedDraftNameFunction = PreviewStateModule.getSelectedDraftName
	local SetSelectedDraftNameFunction = PreviewStateModule.setSelectedDraftName
	local SetSelectedDisplayLocationFunction = PreviewStateModule.setSelectedDisplayLocation
	local EditsByScope = PreviewStateModule.editsByScope
	local OverridesByEnvironment = PreviewStateModule.overridesByEnvironment
	local RequestedIds = PreviewStateModule.requestedIds
	local GetSeedInputs = PreviewStateModule.getSeedInputs
	local SetSeedInputsFunction = PreviewStateModule.setSeedInputs
	local GetSeedCountFunction = PreviewStateModule.getSeedCount
	local SetSeedCountFunction = PreviewStateModule.setSeedCount
	local TemplateIndex = PreviewStateModule.templateIndex
	local MockConfigs = PreviewStateModule.mockConfigs
	local DraftConfigs = PreviewStateModule.draftConfigs
	local DisplayLocations = PreviewStateModule.displayLocations
	local DisplayLocationChoices = PreviewStateModule.displayLocationChoices
	local DisplayLocation = PreviewStateModule.displayLocation
	local Overrides = PreviewStateModule.overrides
	local EditsKeyFunction = PreviewStateModule.editsKey
	local EditsFunction = PreviewStateModule.edits
	local PatchEditsFunction = PreviewStateModule.patchEdits
	local MockEntriesFunction = PreviewStateModule.mockEntries
	local EditedPageEntriesFunction = PreviewStateModule.editedPageEntries
	local RootTemplateId = PreviewStateModule.rootTemplateId
	local RootRct = PreviewStateModule.rootRct
	local InputDataFunction = PreviewStateModule.inputData
	local HydrationDataFunction = PreviewStateModule.hydrationData
	local IdentifierFunction = PreviewStateModule.identifier
	local InScope = PreviewStateModule.inScope
	local FetchTargetsFunction = PreviewStateModule.fetchTargets
	local AssembledFunction = PreviewStateModule.assembled
	local PickableRcts = PreviewStateModule.pickableRcts
	local ActiveRct = PreviewStateModule.activeRct
	local SetPickedRct = PreviewStateModule.setPickedRct
	local StoryErrorsFunction = PreviewStateModule.storyErrors
	local RctChoices = PreviewStateModule.rctChoices
	local EntryChoices = PreviewStateModule.entryChoices
	local Pane = PreviewStateModule.pane
	local Loading = PreviewStateModule.loading
	local Errors = PreviewStateModule.errors
	local PaneTabs = PreviewStateModule.paneTabs
	local StatusText = PreviewStateModule.statusText
	local NeededInputPaths = PreviewStateModule.neededInputPaths
	local HydrationReads = PreviewStateModule.hydrationReads
	local InputRows = PreviewStateModule.inputRows
	local TemplateRows = PreviewStateModule.templateRows
	local EntryRows = PreviewStateModule.entryRows
	
	local function _(PageEntries)
		-- upvalues: PatchEditsFunction (copy), MockEntriesFunction (copy)
		PatchEditsFunction(function(p2)
			-- upvalues: PageEntries (copy), MockEntriesFunction (upval)
			p2.pageEntries = PageEntries
			
			if math.max(#(PageEntries or MockEntriesFunction(false)), 1) < p2.entryIndex then
				p2.entryIndex = 1
			end
		end)
	end
	
	local NewJsonDraft = JsonDraftModule.create({
		emptyText = "[]",
		value = PreviewStateModule.templateJson,
		commit = function(TemplateJson)
			-- upvalues: PatchEditsFunction (copy)
			PatchEditsFunction(function(p2)
				-- upvalues: TemplateJson (copy)
				p2.templateJson = TemplateJson
			end)
		end
	})
	local NewJsonDraft1 = JsonDraftModule.create({
		emptyText = "[]",
		value = SignalsModule.createComputed(function(p2)
			-- upvalues: EditsFunction (copy), GetSelectedMockIdFunction (copy), EditedPageEntriesFunction (copy)
			return if EditsFunction(p2).pageEntries == nil and GetSelectedMockIdFunction(p2) == nil then nil else EditedPageEntriesFunction(p2)
		end),
		validate = function(p2)
			-- upvalues: PreviewPayloadModule (upval)
			return if p2 == nil then nil else PreviewPayloadModule.pageEntriesError(p2)
		end,
		commit = function(p2)
			-- upvalues: HubJsonReadsModule (upval), PatchEditsFunction (copy), MockEntriesFunction (copy)
			local ValuesOfResult = if p2 == nil then nil else HubJsonReadsModule.valuesOf(p2)
			PatchEditsFunction(function(p3)
				-- upvalues: ValuesOfResult (copy), MockEntriesFunction (upval)
				p3.pageEntries = ValuesOfResult
				
				if math.max(#(ValuesOfResult or MockEntriesFunction(false)), 1) < p3.entryIndex then
					p3.entryIndex = 1
				end
			end)
		end
	})
	local NewJsonDraft2 = JsonDraftModule.create({
		value = InputDataFunction,
		commit = function(p2)
			-- upvalues: PatchEditsFunction (copy), GetModeFunction (copy), MockEntriesFunction (copy), PreviewEntriesModule (upval)
			PatchEditsFunction(function(p3)
				-- upvalues: GetModeFunction (upval), MockEntriesFunction (upval), PreviewEntriesModule (upval), p2 (copy)
				if GetModeFunction(false) == "mock" then
					local PageEntries = p3.pageEntries or MockEntriesFunction(false)
					local PageEntry = PageEntries[p3.entryIndex]
					
					if PageEntry ~= nil then
						p3.pageEntries = PreviewEntriesModule.replaced(PageEntries, p3.entryIndex, PreviewEntriesModule.withInput(PageEntry, p2))
						
						return
					end
				else
					local Copy = table.clone(p3.inputs)
					Copy[p3.entryIndex] = p2
					p3.inputs = Copy
				end
			end)
		end
	})
	local NewJsonDraft3 = JsonDraftModule.create({
		value = HydrationDataFunction,
		commit = function(Hydration)
			-- upvalues: PatchEditsFunction (copy)
			PatchEditsFunction(function(p2)
				-- upvalues: Hydration (copy)
				p2.hydration = Hydration
			end)
		end
	})
	local SeedCount = 0
	p1.whileAttached(function(p2)
		-- upvalues: GetEnvironmentFunction (copy), NewPreviewSources (copy), GetTemplateOwnerIdFunction (copy), GetModeFunction (copy), GetMockOwnerIdFunction (copy), GetSelectedMockIdFunction (copy), GetMappingSourceFunction (copy), GetDraftOwnerIdFunction (copy), GetSelectedDraftNameFunction (copy), FetchTargetsFunction (copy), PreviewKeysModule (upval), RequestedIds (copy), Frozen (upval), PreviewSeedModule (upval), NewErrorCollector (copy), PreviewDataModule (upval), InputDataFunction (copy), HubJsonTreeModule (upval), PatchEditsFunction (copy), MockEntriesFunction (copy), PreviewEntriesModule (upval), AssembledFunction (copy), IdentifierFunction (copy), StoryErrorsFunction (copy), SetSeedInputsFunction (copy), SeedCount (ref), SetSeedCountFunction (copy)
		local t = {}
		p2.effect(function(p3)
			-- upvalues: GetEnvironmentFunction (upval), NewPreviewSources (upval), GetTemplateOwnerIdFunction (upval), GetModeFunction (upval), GetMockOwnerIdFunction (upval), GetSelectedMockIdFunction (upval), GetMappingSourceFunction (upval), GetDraftOwnerIdFunction (upval), GetSelectedDraftNameFunction (upval)
			local Environment = GetEnvironmentFunction(p3)
			
			local function _(Promise)
				Promise:catch(function() end)
			end
			
			NewPreviewSources.templates.load({
				environment = Environment,
				ownerId = GetTemplateOwnerIdFunction(p3)
			}):catch(function() end)
			
			if GetModeFunction(p3) == "mock" then
				NewPreviewSources.mockConfigs.load({
					environment = Environment,
					ownerId = GetMockOwnerIdFunction(p3)
				}):catch(function() end)
				local SelectedMockId = GetSelectedMockIdFunction(p3)
				
				if SelectedMockId ~= nil then
					NewPreviewSources.mockConfig.load({ environment = Environment, id = SelectedMockId }):catch(function() end)
				end
			end
			if GetMappingSourceFunction(p3) == "published" then
				NewPreviewSources.mappings.load({ environment = Environment }):catch(function() end)
				
				return
			end
			NewPreviewSources.draftConfigs.load({
				environment = Environment,
				ownerId = GetDraftOwnerIdFunction(p3)
			}):catch(function() end)
			local SelectedDraftName = GetSelectedDraftNameFunction(p3)
			
			if SelectedDraftName ~= nil then
				NewPreviewSources.draftConfig.load({ environment = Environment, id = SelectedDraftName }):catch(function() end)
			end
		end)
		p2.effect(function(p3)
			-- upvalues: GetEnvironmentFunction (upval), FetchTargetsFunction (upval), PreviewKeysModule (upval), t (copy), RequestedIds (upval), Frozen (upval), NewPreviewSources (upval)
			local Environment = GetEnvironmentFunction(p3)
			
			for _, Id in FetchTargetsFunction(p3) do
				local Template = PreviewKeysModule.request(Environment, "template", Id)
				
				if not t[Template] then
					t[Template] = true
					local GetResultEntry = RequestedIds.get(false)[Environment] or Frozen
					
					if not table.find(GetResultEntry, Id) then
						local Copy = table.clone(GetResultEntry)
						table.insert(Copy, Id)
						RequestedIds.set(Environment, Copy)
					end
					NewPreviewSources.template.load({ environment = Environment, id = Id }):finally(function()
						-- upvalues: t (upval), Template (copy)
						t[Template] = nil
					end)
				end
			end
		end)
		local InstallResult = PreviewSeedModule.install(NewErrorCollector, function(p4)
			-- upvalues: PreviewDataModule (upval), InputDataFunction (upval), HubJsonTreeModule (upval), PatchEditsFunction (upval), GetModeFunction (upval), MockEntriesFunction (upval), PreviewEntriesModule (upval)
			local InputKindResult = PreviewDataModule.inputKind(InputDataFunction(false))
			
			if InputKindResult ~= nil then
				local SetAtResult = HubJsonTreeModule.setAt(InputDataFunction(false), { InputKindResult, "selectedOption" }, p4)
				PatchEditsFunction(function(p5)
					-- upvalues: GetModeFunction (upval), MockEntriesFunction (upval), PreviewEntriesModule (upval), SetAtResult (copy)
					if GetModeFunction(false) == "mock" then
						local PageEntries = p5.pageEntries or MockEntriesFunction(false)
						local PageEntry = PageEntries[p5.entryIndex]
						
						if PageEntry ~= nil then
							p5.pageEntries = PreviewEntriesModule.replaced(PageEntries, p5.entryIndex, PreviewEntriesModule.withInput(PageEntry, SetAtResult))
							
							return
						end
					else
						local Copy = table.clone(p5.inputs)
						Copy[p5.entryIndex] = SetAtResult
						p5.inputs = Copy
					end
				end)
			end
		end)
		p2.effect(function(p4)
			-- upvalues: AssembledFunction (upval), IdentifierFunction (upval), NewErrorCollector (upval), StoryErrorsFunction (upval), SetSeedInputsFunction (upval), SeedCount (upval), PreviewSeedModule (upval), PreviewKeysModule (upval), SetSeedCountFunction (upval)
			local AssembledResult = AssembledFunction(p4)
			local IdentifierResult = IdentifierFunction(p4)
			NewErrorCollector.clear()
			
			for _, value in StoryErrorsFunction(p4) do
				NewErrorCollector.add(value)
			end
			if AssembledResult == nil or AssembledResult.payload == nil then
				SetSeedInputsFunction(nil)
				
				return
			end
			SeedCount += 1
			local SeedResult = PreviewSeedModule.seed({
				surface = PreviewKeysModule.SURFACE,
				seedCount = SeedCount,
				payload = AssembledResult.payload,
				identifier = IdentifierResult,
				dependencies = PreviewSeedModule.createDependencies(NewErrorCollector)
			})
			
			for _, _error in SeedResult.errors do
				NewErrorCollector.add(_error)
			end
			SetSeedCountFunction(SeedCount)
			SetSeedInputsFunction(SeedResult.inputs)
		end)
		
		return InstallResult
	end)
	local ContentWidth = if p1.page then p1.page.contentWidth else nil
	local ChildNodeResult = ChildNodeFunction(p1, GetSeedInputs, {
		contentWidth = SignalsModule.createComputed(function(p5)
			-- upvalues: GetCanvasSizeFunction (copy), ContentWidth (copy)
			local Width = GetCanvasSizeFunction(p5).width
			
			if not Width then
				if ContentWidth then
					return (ContentWidth(p5))
				end
				Width = 0
			end
			return Width
		end)
	})
	local Registrations = if p1.page then p1.page.registrations else nil
	local Callback = nil
	
	local function onCanvasScroller(Object)
		-- upvalues: Callback (ref), p1 (copy)
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
		local Page = p1.page
		
		if Page ~= nil and Object ~= nil and Object:IsA("ScrollingFrame") then
			local ScrollStore = Page.scrollStore
			ScrollStore.setScrollingFrame(Object)
			ScrollStore.setExtentsFromScrollingFrame(Object)
			ScrollStore.setCanvasPositionFromScrollingFrame(Object)
			local Connections = {
				Object:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
					-- upvalues: ScrollStore (copy), Object (copy)
					ScrollStore.setCanvasPositionFromScrollingFrame(Object)
				end),
				Object:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
					-- upvalues: ScrollStore (copy), Object (copy)
					ScrollStore.setExtentsFromScrollingFrame(Object)
				end),
				Object:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
					-- upvalues: ScrollStore (copy), Object (copy)
					ScrollStore.setExtentsFromScrollingFrame(Object)
				end)
			}
			
			Callback = function()
				-- upvalues: Connections (copy), ScrollStore (copy)
				for _, connection in Connections do
					connection:Disconnect()
				end
				ScrollStore.setScrollingFrame(nil)
			end
			
			return
		end
	end
	
	p1.scope.onDispose(function()
		-- upvalues: onCanvasScroller (copy)
		onCanvasScroller(nil)
	end)
	local GetSticky = if Registrations then Registrations.getSticky else SignalsModule.createComputed(function(_)
		return nil
	end)
	local GetTopInset = if Registrations then Registrations.getTopInset else SignalsModule.createComputed(function(_): number
		return 0
	end)
	local MenuMaxHeightModuleResult = MenuMaxHeightModule(48)
	
	local _ = function()
		-- upvalues: CreateControlFocusModule (upval), p1 (copy), MenuMaxHeightModuleResult (copy)
		local ControlFocusModule = CreateControlFocusModule()
		p1.scope.onDispose(ControlFocusModule.destroy)
		
		return function(p5)
			-- upvalues: ControlFocusModule (copy), MenuMaxHeightModuleResult (upval)
			return {
				instanceKey = ControlFocusModule.instanceKey(p5),
				onMenuScroller = ControlFocusModule.onMenuScroller,
				onControlRef = ControlFocusModule.onControlRef,
				maxHeight = MenuMaxHeightModuleResult(p5)
			}
		end
	end
	
	local ControlFocusModule = CreateControlFocusModule()
	p1.scope.onDispose(ControlFocusModule.destroy)
	
	local function v73(p5)
		-- upvalues: ControlFocusModule (copy), MenuMaxHeightModuleResult (copy)
		return {
			instanceKey = ControlFocusModule.instanceKey(p5),
			onMenuScroller = ControlFocusModule.onMenuScroller,
			onControlRef = ControlFocusModule.onControlRef,
			maxHeight = MenuMaxHeightModuleResult(p5)
		}
	end
	
	local ControlFocusModule1 = CreateControlFocusModule()
	p1.scope.onDispose(ControlFocusModule1.destroy)
	
	local function v75(p5)
		-- upvalues: ControlFocusModule1 (copy), MenuMaxHeightModuleResult (copy)
		return {
			instanceKey = ControlFocusModule1.instanceKey(p5),
			onMenuScroller = ControlFocusModule1.onMenuScroller,
			onControlRef = ControlFocusModule1.onControlRef,
			maxHeight = MenuMaxHeightModuleResult(p5)
		}
	end
	
	local ControlFocusModule2 = CreateControlFocusModule()
	p1.scope.onDispose(ControlFocusModule2.destroy)
	
	local function v77(p5)
		-- upvalues: ControlFocusModule2 (copy), MenuMaxHeightModuleResult (copy)
		return {
			instanceKey = ControlFocusModule2.instanceKey(p5),
			onMenuScroller = ControlFocusModule2.onMenuScroller,
			onControlRef = ControlFocusModule2.onControlRef,
			maxHeight = MenuMaxHeightModuleResult(p5)
		}
	end
	
	local ControlFocusModule3 = CreateControlFocusModule()
	p1.scope.onDispose(ControlFocusModule3.destroy)
	
	local function v79(p5)
		-- upvalues: ControlFocusModule3 (copy), MenuMaxHeightModuleResult (copy)
		return {
			instanceKey = ControlFocusModule3.instanceKey(p5),
			onMenuScroller = ControlFocusModule3.onMenuScroller,
			onControlRef = ControlFocusModule3.onControlRef,
			maxHeight = MenuMaxHeightModuleResult(p5)
		}
	end
	
	return {
		dropdownFocus = SignalsModule.createComputed(function(p5)
			-- upvalues: v73 (copy), v75 (copy), v77 (copy), v79 (copy)
			return {
				environment = v73(p5),
				rootRct = v75(p5),
				entry = v77(p5),
				displayLocation = v79(p5)
			}
		end),
		mode = GetModeFunction,
		environment = GetEnvironmentFunction,
		templateOwnerId = GetTemplateOwnerIdFunction,
		mockOwnerId = GetMockOwnerIdFunction,
		draftOwnerId = GetDraftOwnerIdFunction,
		selectedTemplateId = GetSelectedTemplateId,
		selectedMockId = GetSelectedMockIdFunction,
		mappingSource = GetMappingSourceFunction,
		selectedDraftName = GetSelectedDraftNameFunction,
		displayLocation = DisplayLocation,
		displayLocations = DisplayLocations,
		displayLocationChoices = DisplayLocationChoices,
		overrides = Overrides,
		canvasSize = GetCanvasSizeFunction,
		stickyHeader = GetSticky,
		topInset = GetTopInset,
		onCanvasScroller = onCanvasScroller,
		paneTabs = PaneTabs,
		pane = Pane,
		templateIndex = TemplateIndex,
		mockConfigs = MockConfigs,
		draftConfigs = DraftConfigs,
		rctChoices = RctChoices,
		entryChoices = EntryChoices,
		entryIndex = SignalsModule.createComputed(function(p5)
			-- upvalues: EditsFunction (copy)
			return EditsFunction(p5).entryIndex
		end),
		rootTemplateId = RootTemplateId,
		rootRct = RootRct,
		pickableRcts = PickableRcts,
		activeRct = ActiveRct,
		templatesInScope = InScope,
		templateRows = TemplateRows,
		entryRows = EntryRows,
		isTemplateEdited = SignalsModule.createComputed(function(p5): boolean
			-- upvalues: EditsFunction (copy)
			return EditsFunction(p5).templateJson ~= nil
		end),
		isEntriesEdited = SignalsModule.createComputed(function(p5): boolean
			-- upvalues: EditsFunction (copy)
			return EditsFunction(p5).pageEntries ~= nil
		end),
		neededInputPaths = NeededInputPaths,
		hydrationReads = HydrationReads,
		inputRows = InputRows,
		templateText = NewJsonDraft.text,
		templateParseError = NewJsonDraft.parseError,
		entriesText = NewJsonDraft1.text,
		entriesParseError = NewJsonDraft1.parseError,
		inputText = NewJsonDraft2.text,
		inputParseError = NewJsonDraft2.parseError,
		hydrationText = NewJsonDraft3.text,
		hydrationParseError = NewJsonDraft3.parseError,
		statusText = StatusText,
		loading = Loading,
		errors = Errors,
		previewRoot = ChildNodeResult,
		previewKey = SignalsModule.createComputed(function(p5)
			-- upvalues: PreviewKeysModule (upval), GetSeedCountFunction (copy)
			return PreviewKeysModule.seedConfig(PreviewKeysModule.SURFACE, GetSeedCountFunction(p5))
		end),
		onModeSelected = SetMode,
		onEnvironmentSelected = function(p5)
			-- upvalues: GetEnvironmentFunction (copy), SetEnvironmentFunction (copy), SetSelectedTemplateIdFunction (copy), SetSelectedMockIdFunction (copy), SetSelectedDraftNameFunction (copy), SetSelectedDisplayLocationFunction (copy)
			if p5 ~= GetEnvironmentFunction(false) then
				SetEnvironmentFunction(p5)
				SetSelectedTemplateIdFunction(nil)
				SetSelectedMockIdFunction(nil)
				SetSelectedDraftNameFunction(nil)
				SetSelectedDisplayLocationFunction(nil)
				
				return
			end
		end,
		onTemplateOwnerIdChanged = SetTemplateOwnerId,
		onMockOwnerIdChanged = SetMockOwnerId,
		onDraftOwnerIdChanged = SetDraftOwnerId,
		onTemplateSelected = SetSelectedTemplateIdFunction,
		onMockSelected = SetSelectedMockIdFunction,
		onEntrySelected = function(EntryIndex)
			-- upvalues: PatchEditsFunction (copy)
			PatchEditsFunction(function(p5)
				-- upvalues: EntryIndex (copy)
				p5.entryIndex = EntryIndex
				p5.rootRct = nil
			end)
		end,
		onRctSelected = function(RootRct)
			-- upvalues: PatchEditsFunction (copy)
			PatchEditsFunction(function(p5)
				-- upvalues: RootRct (copy)
				p5.rootRct = RootRct
			end)
		end,
		onMappingSourceSelected = function(p5)
			-- upvalues: SetMappingSourceFunction (copy), SetSelectedDraftNameFunction (copy)
			SetMappingSourceFunction(p5)
			SetSelectedDraftNameFunction(nil)
		end,
		onDraftSelected = SetSelectedDraftNameFunction,
		onDisplayLocationSelected = SetSelectedDisplayLocationFunction,
		onActiveRctSelected = SetPickedRct,
		onOverrideChanged = function(Key, p5)
			-- upvalues: GetEnvironmentFunction (copy), OverridesByEnvironment (copy), Frozen1 (upval)
			local Environment = GetEnvironmentFunction(false)
			local Copy = table.clone(OverridesByEnvironment.get(false)[Environment] or Frozen1)
			Copy[Key] = p5
			OverridesByEnvironment.set(Environment, Copy)
		end,
		onCanvasSizeChanged = SetCanvasSize,
		onPaneSelected = SetPane,
		onEditsReset = function()
			-- upvalues: EditsByScope (copy), EditsKeyFunction (copy)
			EditsByScope.set(EditsKeyFunction(false), nil)
		end,
		onTemplateReset = function()
			-- upvalues: PatchEditsFunction (copy)
			local TemplateJson = nil
			PatchEditsFunction(function(p5)
				-- upvalues: TemplateJson (copy)
				p5.templateJson = TemplateJson
			end)
		end,
		onEntriesReset = function()
			-- upvalues: PatchEditsFunction (copy)
			PatchEditsFunction(function(p5)
				p5.pageEntries = nil
				p5.entryIndex = 1
			end)
		end,
		onTemplateTextChanged = NewJsonDraft.onTextChanged,
		onTemplateTextCommitted = NewJsonDraft.onTextCommitted,
		onEntriesTextChanged = NewJsonDraft1.onTextChanged,
		onEntriesTextCommitted = NewJsonDraft1.onTextCommitted,
		onInputTextChanged = NewJsonDraft2.onTextChanged,
		onInputTextCommitted = NewJsonDraft2.onTextCommitted,
		onHydrationReadAdded = function(p5, p6)
			-- upvalues: HubJsonTreeModule (upval), HydrationDataFunction (copy), PatchEditsFunction (copy)
			local SetAtResult = HubJsonTreeModule.setAt(HydrationDataFunction(false), { p5, p6 }, {})
			PatchEditsFunction(function(p7)
				-- upvalues: SetAtResult (copy)
				p7.hydration = SetAtResult
			end)
		end,
		onHydrationTextChanged = NewJsonDraft3.onTextChanged,
		onHydrationTextCommitted = NewJsonDraft3.onTextCommitted,
		onRenderFailed = function(p5)
			-- upvalues: NewErrorCollector (copy), ErrorCollectorModule (upval)
			NewErrorCollector.add(ErrorCollectorModule.storyError("RenderFailed", p5))
		end
	}
end