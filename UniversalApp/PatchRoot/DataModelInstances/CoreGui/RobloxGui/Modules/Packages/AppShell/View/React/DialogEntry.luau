local Parent = script:FindFirstAncestor("AppShell").Parent
local UseInputStoreModule = require(Parent.Adaptivity.View.React.useInputStore)
local UseMeasureBeforeShowModule = require(Parent.LayoutCore.View.React.useMeasureBeforeShow)
local DATADIALOG = require(Parent.AppShell.transientRoutes).DATA_DIALOG
local DialogContentModule = require(Parent.AppShell.dialogContent)
local ReportShellErrorModule = require(Parent.AppShell.reportShellError)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local DataDialogModule = require(script.Parent.DataDialog)
local TransientBodyModule = require(script.Parent.TransientBody)
local UseFocusFrameRefModule = require(script.Parent.useFocusFrameRef)

local function _(): boolean
	-- upvalues: UseInputStoreModule (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState(UseInputStoreModule().getLastInput) == "Directional"
end

local function RouteDialog(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), UseFocusFrameRefModule (copy), UseMeasureBeforeShowModule (copy), DialogContentModule (copy), ReportShellErrorModule (copy), FoundationModule (copy), TransientBodyModule (copy)
	local Layout = p1.layout
	local Entry = p1.surface.entry
	local Key = Entry.key
	local FocusFrames = Layout.focusFrames
	local UseSignalStateResult = SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p2)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.hasControl(Key, p2)
	end, { FocusFrames, Key }))
	local UseFocusFrameRefModuleResult = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p2)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setEntry(Key, p2)
	end, { FocusFrames, Key }))
	local UseFocusFrameRefModuleResult1 = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p2)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setDefault(Key, p2)
	end, { FocusFrames, Key }))
	local UseMeasureBeforeShowModuleResult = UseMeasureBeforeShowModule(Layout.transientPresentation.dialog(Key).reveal)
	local FoundationRootRefFunction = UseMeasureBeforeShowModuleResult.foundationRootRef
	local RefFunction = UseMeasureBeforeShowModuleResult.ref
	local UseSignalStateResult1 = SignalsReactModule.useSignalState((TypedReactModule.useMemo(function()
		-- upvalues: DialogContentModule (upval), Key (copy)
		return DialogContentModule.getterOf(Key)
	end, { Key })))
	local Actions = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.actions
	local v1: boolean = Actions ~= nil and #Actions > 0
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: v1 (copy), UseFocusFrameRefModuleResult1 (copy), RefFunction (copy)
		if not v1 then
			UseFocusFrameRefModuleResult1(p2)
		end
		RefFunction(p2)
	end, { UseFocusFrameRefModuleResult1, RefFunction, v1 })
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: Actions (copy), UseFocusFrameRefModuleResult1 (copy)
		local t = {}
		local Actions1 = Actions or {}
		for i, value in Actions1 do
			t[i] = {
				variant = value.variant,
				text = value.text,
				icon = value.icon,
				inputDelay = value.inputDelay,
				testId = value.testId,
				onActivated = value.onActivated,
				ref = if i == 1 then UseFocusFrameRefModuleResult1 else nil
			}
		end
		return t
	end, { Actions, UseFocusFrameRefModuleResult1 })
	local IsDirectional = p1.isDirectional
	local Copy = table.clone(p1.surface.props)
	Copy.ref = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseFocusFrameRefModuleResult (copy), FoundationRootRefFunction (copy)
		UseFocusFrameRefModuleResult(p2)
		FoundationRootRefFunction(p2)
	end, { UseFocusFrameRefModuleResult, FoundationRootRefFunction })
	Copy.hasBackdrop = true
	Copy.disablePortal = false
	Copy.onClose = if p1.surface.isDismissible and (not IsDirectional or not UseSignalStateResult and not v1) then function()
		-- upvalues: Layout (copy), Key (copy), ReportShellErrorModule (upval), Entry (copy)
		local DismissHandler = Layout.shell.state.getDismissHandler(Key)
		
		if DismissHandler ~= nil then
			local Success, Result = pcall(DismissHandler)
			
			if not Success then
				ReportShellErrorModule(Result, {
					source = "AppShell",
					handler = "dismiss",
					route = Entry.name
				})
			end
		end
		Layout.shell.commands.dismissByUser(Key)
	end else nil
	local TitleKey = p1.surface.titleKey
	local Media = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.media
	local Title = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.title
	
	return TypedReactModule.createElement(FoundationModule.Dialog.Root, Copy, {
		Title = if Title == nil then if TitleKey then TypedReactModule.createElement(TransientBodyModule.DialogTitle, { titleKey = TitleKey }) else nil else TypedReactModule.createElement(FoundationModule.Dialog.Title, { text = Title }),
		HeroMedia = if Media == nil then nil else TypedReactModule.createElement(FoundationModule.Dialog.HeroMedia, {
			media = Media.image,
			mediaStyle = Media.style,
			height = Media.height,
			aspectRatio = Media.aspectRatio,
			scaleType = Media.scaleType
		}),
		Content = TypedReactModule.createElement(FoundationModule.Dialog.Content, nil, {
			Screen = TypedReactModule.createElement(TransientBodyModule.TransientBody, {
				scrollingFrame = nil,
				container = "Dialog",
				layout = Layout,
				renderEntry = p1.renderEntry,
				entry = Entry,
				bodyRef = UseResult
			})
		}),
		Actions = if v1 then TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			label = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.actionsLabel,
			orientation = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.actionsOrientation,
			actions = UseMemoResult
		}) else nil
	})
end

return function(p2)
	-- upvalues: UseInputStoreModule (copy), SignalsReactModule (copy), DATADIALOG (copy), TypedReactModule (copy), DataDialogModule (copy), RouteDialog (copy)
	local Entry = p2.surface.entry
	local IsDirectional = SignalsReactModule.useSignalState(UseInputStoreModule().getLastInput) == "Directional"
	
	return if Entry.name == DATADIALOG then TypedReactModule.createElement(DataDialogModule, {
		layout = p2.layout,
		entry = Entry,
		isDismissible = p2.surface.isDismissible,
		isDirectional = IsDirectional
	}) else TypedReactModule.createElement(RouteDialog, {
		layout = p2.layout,
		renderEntry = p2.renderEntry,
		surface = p2.surface,
		isDirectional = IsDirectional
	})
end