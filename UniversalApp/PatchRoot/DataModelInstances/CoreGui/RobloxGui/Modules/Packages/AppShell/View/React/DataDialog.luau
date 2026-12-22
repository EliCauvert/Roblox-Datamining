local Parent = script:FindFirstAncestor("AppShell").Parent
local UseMeasureBeforeShowModule = require(Parent.LayoutCore.View.React.useMeasureBeforeShow)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local UseFocusFrameRefModule = require(script.Parent.useFocusFrameRef)

local function useDialogTexts(RouteParameters)
	-- upvalues: Parent (copy), SignalsReactModule (copy), TypedReactModule (copy)
	local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	
	return TypedReactModule.useMemo(function()
		-- upvalues: RouteParameters (copy), LocalizationStore (copy)
		local function _(p1)
			-- upvalues: RouteParameters (upval), LocalizationStore (upval)
			return if RouteParameters.isLocalized then p1 else LocalizationStore.getText(p1)(false)
		end
		
		local Actions = {}
		
		for i, action in RouteParameters.actions do
			local Text = action.text
			Actions[i] = if RouteParameters.isLocalized then Text else LocalizationStore.getText(Text)(false)
		end
		local Title = RouteParameters.title
		local Title1 = if RouteParameters.isLocalized then Title else LocalizationStore.getText(Title)(false)
		local Body = RouteParameters.body
		
		return {
			title = Title1,
			body = if RouteParameters.isLocalized then Body else LocalizationStore.getText(Body)(false),
			actions = Actions
		}
	end, {
		RouteParameters,
		LocalizationStore,
		(SignalsReactModule.useSignalState(LocalizationStore.getLocaleId))
	})
end

return TypedReactModule.memo(function(p1)
	-- upvalues: UseFocusFrameRefModule (copy), TypedReactModule (copy), UseMeasureBeforeShowModule (copy), useDialogTexts (copy), FoundationModule (copy)
	local FocusFrames = p1.layout.focusFrames
	local Key = p1.entry.key
	local UseFocusFrameRefModuleResult = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p2)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setEntry(Key, p2)
	end, { FocusFrames, Key }))
	local UseFocusFrameRefModuleResult1 = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p2)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setDefault(Key, p2)
	end, { FocusFrames, Key }))
	local UseMeasureBeforeShowModuleResult = UseMeasureBeforeShowModule(p1.layout.transientPresentation.dialog(Key).reveal)
	local FoundationRootRefFunction = UseMeasureBeforeShowModuleResult.foundationRootRef
	local RefFunction = UseMeasureBeforeShowModuleResult.ref
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseFocusFrameRefModuleResult (copy), FoundationRootRefFunction (copy), RefFunction (copy)
		UseFocusFrameRefModuleResult(p2)
		FoundationRootRefFunction(p2)
		RefFunction(p2)
	end, {
		UseFocusFrameRefModuleResult,
		FoundationRootRefFunction,
		RefFunction
	})
	local RouteParameters = p1.entry.routeParameters
	local UseDialogTextsResult = useDialogTexts(RouteParameters)
	local OnDismiss = if p1.isDirectional and p1.isDismissible then nil elseif RouteParameters.showCloseButton then RouteParameters.onDismiss else nil
	
	return TypedReactModule.createElement(FoundationModule.Dialog.Root, {
		hasBackdrop = true,
		disablePortal = false,
		ref = UseResult,
		size = RouteParameters.size,
		onClose = if OnDismiss then function()
			-- upvalues: OnDismiss (copy)
			OnDismiss()
		end else nil
	}, {
		DialogTitle = TypedReactModule.createElement(FoundationModule.Dialog.Title, { text = UseDialogTextsResult.title }),
		DialogContent = TypedReactModule.createElement(FoundationModule.Dialog.Content, nil, {
			DialogText = TypedReactModule.createElement(FoundationModule.Dialog.Text, { Text = UseDialogTextsResult.body })
		}),
		DialogActions = TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			orientation = RouteParameters.orientation,
			actions = TypedReactModule.useMemo(function()
				-- upvalues: RouteParameters (copy), UseDialogTextsResult (copy), UseFocusFrameRefModuleResult1 (copy)
				local t = {}
				
				for i, action in RouteParameters.actions do
					t[i] = {
						variant = action.variant,
						text = UseDialogTextsResult.actions[i],
						onActivated = action.onActivated,
						ref = if i == 1 then UseFocusFrameRefModuleResult1 else nil
					}
				end
				return t
			end, {
				RouteParameters,
				UseDialogTextsResult,
				UseFocusFrameRefModuleResult1
			})
		})
	})
end)