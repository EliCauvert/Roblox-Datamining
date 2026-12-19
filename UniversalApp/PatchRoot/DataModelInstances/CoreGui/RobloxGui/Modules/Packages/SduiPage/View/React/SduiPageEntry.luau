local Parent = script:FindFirstAncestor("SduiPage").Parent
local FoundationModule = require(Parent.Foundation)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local SduiPageFieldReadersModule = require(script.Parent.sduiPageFieldReaders)
local UseAfterCommitModule = require(Parent.PageRuntime.View.React.useAfterCommit)
local UseEntryViewModelModule = require(Parent.PageRuntime.View.React.useEntryViewModel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local GetSduiListAdapterReactModule = require(Parent.SduiPage.List.View.React.getSduiListAdapterReact)
local ResolveIsStubModule = require(Parent.SduiPage.resolveIsStub)
local SignalsReactModule = require(Parent.SignalsReact)
local PageStatusModule = require(Parent.PageRuntime.View.React.PageStatus)
local SduiPageContainerModule = require(script.Parent.SduiPageContainer)
local PageContainerModule = require(Parent.PageRuntime.View.React.pageContainer)

local function SidecarSlot(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.viewModel.listSidecar)
	
	return if UseSignalStateResult == nil then nil else TypedReactModule.createElement(p1.Sidecar, { sidecar = UseSignalStateResult })
end

local function SduiPageLive(p1)
	-- upvalues: UseEntryViewModelModule (copy), SignalsReactModule (copy), UseAfterCommitModule (copy), TypedReactModule (copy), SduiPageFieldReadersModule (copy), GetSduiListAdapterReactModule (copy), PageContainerModule (copy), PageFrameModule (copy), SduiPageContainerModule (copy), PageStatusModule (copy), SidecarSlot (copy)
	local Definition = p1.definition
	local UseEntryViewModelModuleResult = UseEntryViewModelModule(p1.entry)
	local Resource = SignalsReactModule.useSignalState(UseEntryViewModelModuleResult.sdui).resource
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseEntryViewModelModuleResult.componentReady)
	UseAfterCommitModule(function()
		-- upvalues: UseSignalStateResult (copy), UseEntryViewModelModuleResult (copy)
		if UseSignalStateResult ~= nil then
			UseEntryViewModelModuleResult.reportCommitted(UseSignalStateResult)
		end
	end, { UseSignalStateResult })
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: Definition (copy), SduiPageFieldReadersModule (upval), GetSduiListAdapterReactModule (upval)
		local Layout = Definition.layout
		
		return {
			fieldReaders = SduiPageFieldReadersModule(),
			listAdapter = if Layout == nil or Layout.content ~= "surfacing" then nil else GetSduiListAdapterReactModule().get()
		}
	end, {})
	local ListAdapter = UseMemoResult.listAdapter
	local StickyHeader = p1.page.stickyHeader
	local BodyReplacement = p1.page.bodyReplacement
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: BodyReplacement (copy), PageContainerModule (upval)
		return if BodyReplacement then PageContainerModule(BodyReplacement, { isFocusTarget = false }) else nil
	end, { BodyReplacement })
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		Frame = TypedReactModule.createElement(PageFrameModule, {
			entry = p1.entry,
			resource = Resource,
			testId = Definition.testId,
			body = SduiPageContainerModule,
			bodyReplacement = UseMemoResult1,
			replacesBody = if UseMemoResult1 then UseEntryViewModelModuleResult.replacesBody else nil,
			stickyHeader = TypedReactModule.useMemo(function()
				-- upvalues: StickyHeader (copy), PageContainerModule (upval)
				return if StickyHeader then PageContainerModule(StickyHeader, { isFocusTarget = false }) else nil
			end, { StickyHeader }),
			row = if ListAdapter then ListAdapter.Row else nil,
			viewModel = UseEntryViewModelModuleResult,
			fieldReaders = UseMemoResult.fieldReaders,
			emptySlot = PageStatusModule.EmptySlot,
			isEmpty = UseEntryViewModelModuleResult.isEmpty
		}),
		Sidecar = if ListAdapter == nil or ListAdapter.Sidecar == nil then nil else TypedReactModule.createElement(SidecarSlot, {
			viewModel = UseEntryViewModelModuleResult,
			Sidecar = ListAdapter.Sidecar
		})
	})
end

local function SduiPageStub(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local Entry = p1.entry
	TypedReactModule.useEffect(function()
		-- upvalues: Entry (copy)
		Entry.reportSettled()
	end, { Entry })
	
	return TypedReactModule.createElement(FoundationModule.View, { tag = "auto-xy data-testid=SduiPageStub" })
end

return function(p1)
	-- upvalues: ResolveIsStubModule (copy), TypedReactModule (copy), SduiPageStub (copy), SduiPageLive (copy)
	return if ResolveIsStubModule(p1.page.data, p1.entry.routeParameters) then TypedReactModule.createElement(SduiPageStub, { entry = p1.entry }) else TypedReactModule.createElement(SduiPageLive, p1)
end