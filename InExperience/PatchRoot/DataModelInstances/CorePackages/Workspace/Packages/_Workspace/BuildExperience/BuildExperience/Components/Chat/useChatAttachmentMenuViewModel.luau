-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local _ = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local _ = require(script.Parent.createComposerAttachmentTelemetry)
local ReleaseFocusedTextBoxModule = require(BuildExperience.utils.releaseFocusedTextBox)
local UseClosableFocusRootModule = require(BuildExperience.utils.useClosableFocusRoot)
local _ = require(script.Parent.ChatAttachmentMenuView)

return function(Frame: Frame)
	-- upvalues: ReactModule (copy), ReleaseFocusedTextBoxModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), UseClosableFocusRootModule (copy), FocusNavigationUtilsModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), UseStateResult2 (copy)
		if Frame.isDisabled then
			UseStateResult2(false)
		end
	end, { Frame.isDisabled })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: ReleaseFocusedTextBoxModule (upval), UseStateResult2 (copy)
		ReleaseFocusedTextBoxModule()
		UseStateResult2(function(p1): boolean
			return not p1
		end)
	end, {})
	local UseRefResult = if FFlagBuildChatAttachmentTelemetryModule then ReactModule.useRef(false) else nil
	local Telemetry = if FFlagBuildChatAttachmentTelemetryModule then Frame.telemetry else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), FFlagBuildChatAttachmentTelemetryModule (upval), Telemetry (copy), UseRefResult (copy), UseStateResult2 (copy)
		local List = {}
		
		for _, Item in Frame.items do
			local Callback = assert(Item.onActivated, `Attachment menu item "{Item.id}" needs an onActivated`)
			table.insert(List, {
				id = Item.id,
				text = Item.text,
				icon = Item.icon,
				onActivated = function()
					-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), Telemetry (upval), Item (copy), UseRefResult (upval), UseStateResult2 (upval), Callback (copy)
					if FFlagBuildChatAttachmentTelemetryModule and Telemetry ~= nil then
						Telemetry.logMenuItemClick(Item.id)
						UseRefResult.current = true
					end
					UseStateResult2(false)
					Callback()
				end
			})
		end
		return List
	end, if FFlagBuildChatAttachmentTelemetryModule then { Frame.items, Telemetry } else { Frame.items })
	local NoIsDisabled: boolean = UseStateResult and not Frame.isDisabled
	
	if FFlagBuildChatAttachmentTelemetryModule then
		local UseRefResult1 = ReactModule.useRef(false)
		ReactModule.useEffect(function()
			-- upvalues: NoIsDisabled (copy), UseRefResult1 (copy), UseRefResult (copy), Telemetry (copy), Frame (copy)
			if NoIsDisabled == UseRefResult1.current then return end
			UseRefResult1.current = NoIsDisabled
			local Current = UseRefResult.current
			UseRefResult.current = false
			
			if Telemetry == nil then return end
			if NoIsDisabled then
				Telemetry.logMenuOpen()
				
				return
			end
			if not Current and not Frame.isDisabled then
				Telemetry.logMenuDismissed()
			end
		end, { NoIsDisabled, Telemetry, Frame.isDisabled })
	end
	local UseClosableFocusRootModuleResult = UseClosableFocusRootModule({
		surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isOpen = NoIsDisabled,
		onClose = UseResult
	})
	
	return ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), NoIsDisabled (copy), Frame (copy), UseResult1 (copy), UseResult (copy), UseClosableFocusRootModuleResult (copy)
		return {
			items = UseMemoResult,
			isOpen = NoIsDisabled,
			isDisabled = Frame.isDisabled,
			onToggle = UseResult1,
			onClose = UseResult,
			focusRootRef = UseClosableFocusRootModuleResult,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		}
	end, {
		UseMemoResult, NoIsDisabled, Frame.isDisabled, UseResult1, UseResult,
		UseClosableFocusRootModuleResult, Frame.LayoutOrder, Frame.testId
	})
end