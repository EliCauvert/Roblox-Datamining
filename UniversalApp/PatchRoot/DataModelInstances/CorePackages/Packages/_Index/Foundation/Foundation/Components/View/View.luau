local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local LoggerModule = require(Foundation.Utility.Logger)
local InteractableModule = require(Foundation.Components.Interactable)
local FlagsModule = require(Foundation.Utility.Flags)
local GuiObjectChildrenModule = require(Foundation.Utility.GuiObjectChildren)
local _ = require(Foundation.Components.Types)
local UseDefaultTagsModule = require(Foundation.Utility.useDefaultTags)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local WithGuiObjectPropsModule = require(Foundation.Utility.withGuiObjectProps)
local UseStyleTagsModule = require(Foundation.Providers.Style.useStyleTags)
local _ = require(Foundation.Enums.ControlState)
local config = {
	AutoLocalize = false,
	BorderSizePixel = 0,
	isDisabled = false,
	layout = { SortOrder = Enum.SortOrder.LayoutOrder }
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseStyleTagsModule (copy), UseDefaultTagsModule (copy), FlagsModule (copy), ReactModule (copy), LoggerModule (copy), WithGuiObjectPropsModule (copy), InteractableModule (copy), GuiObjectChildrenModule (copy)
	local WithDefaultsModuleResult1 = nil
	local HasOnStateChanged = nil
	local IsTable = nil
	local CResult = ReactCompilerRuntimeModule.c(6)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseStyleTagsModuleResult = UseStyleTagsModule((UseDefaultTagsModule(WithDefaultsModuleResult1.tag, if WithDefaultsModuleResult1.backgroundStyle == nil then "gui-object-defaults" else "gui-object-defaults x-default-transparency")))
	HasOnStateChanged = WithDefaultsModuleResult1.onStateChanged ~= nil or WithDefaultsModuleResult1.onActivated ~= nil or WithDefaultsModuleResult1.onSecondaryActivated ~= nil
	IsTable = nil
	
	if FlagsModule.FoundationViewMemoizationChanges then
		local HasGroupTransparency = WithDefaultsModuleResult1.GroupTransparency ~= nil
		IsTable = if HasGroupTransparency then type(WithDefaultsModuleResult1.GroupTransparency) == "table" or WithDefaultsModuleResult1.GroupTransparency > 0 else HasGroupTransparency
	else
		IsTable = ReactModule.useMemo(function(): boolean
			-- upvalues: WithDefaultsModuleResult1 (ref)
			return WithDefaultsModuleResult1.GroupTransparency ~= nil and (type(WithDefaultsModuleResult1.GroupTransparency) == "table" or WithDefaultsModuleResult1.GroupTransparency > 0)
		end, { WithDefaultsModuleResult1.GroupTransparency })
	end
	local UseMemoResult = nil
	if FlagsModule.FoundationViewMemoizationChanges then
		local CanvasGroup: string = if IsTable then "CanvasGroup" elseif HasOnStateChanged then "ImageButton" else "Frame"
		
		if IsTable and HasOnStateChanged and not WithDefaultsModuleResult1.isDisabled then
			LoggerModule.warningOnce(LoggerModule, "Some state changes are not supported with GroupTransparency")
		end
		UseMemoResult = CanvasGroup
	else
		UseMemoResult = ReactModule.useMemo(function(): string
			-- upvalues: IsTable (ref), HasOnStateChanged (ref), WithDefaultsModuleResult1 (ref), LoggerModule (upval)
			if not IsTable then
				return if HasOnStateChanged then "ImageButton" else "Frame"
			end
			if HasOnStateChanged and not WithDefaultsModuleResult1.isDisabled then
				LoggerModule:warning("Some state changes are not supported with GroupTransparency")
			end
			return "CanvasGroup"
		end, { IsTable, HasOnStateChanged })
	end
	local WithGuiObjectPropsModuleResult = WithGuiObjectPropsModule(WithDefaultsModuleResult1, {
		AutoButtonColor = UseMemoResult ~= "ImageButton" and nil,
		GroupTransparency = if IsTable then WithDefaultsModuleResult1.GroupTransparency else nil,
		ref = Ref,
		[ReactModule.Tag] = UseStyleTagsModuleResult
	})
	local InteractableModule1 = nil
	
	if HasOnStateChanged then
		WithGuiObjectPropsModuleResult.component = UseMemoResult
		WithGuiObjectPropsModuleResult.onActivated = WithDefaultsModuleResult1.onActivated
		WithGuiObjectPropsModuleResult.onSecondaryActivated = WithDefaultsModuleResult1.onSecondaryActivated
		WithGuiObjectPropsModuleResult.onStateChanged = WithDefaultsModuleResult1.onStateChanged
		WithGuiObjectPropsModuleResult.stateLayer = WithDefaultsModuleResult1.stateLayer
		WithGuiObjectPropsModuleResult.isDisabled = WithDefaultsModuleResult1.isDisabled
		WithGuiObjectPropsModuleResult.cursor = WithDefaultsModuleResult1.cursor
		InteractableModule1 = InteractableModule
	else
		InteractableModule1 = UseMemoResult
	end
	local Packed = table.pack(GuiObjectChildrenModule(WithDefaultsModuleResult1))
	local Element = CResult[6]
	
	if CResult[3] ~= WithDefaultsModuleResult or CResult[4] ~= WithGuiObjectPropsModuleResult or CResult[5] ~= InteractableModule1 then
		Element = ReactModule.createElement(InteractableModule1, WithGuiObjectPropsModuleResult, table.unpack(Packed, 1, Packed.n))
		CResult[3] = WithDefaultsModuleResult
		CResult[4] = WithGuiObjectPropsModuleResult
		CResult[5] = InteractableModule1
		CResult[6] = Element
	end
	return Element
end))