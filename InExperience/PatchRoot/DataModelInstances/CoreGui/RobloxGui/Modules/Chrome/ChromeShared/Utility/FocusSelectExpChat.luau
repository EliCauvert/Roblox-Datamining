-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UserInputService = game:GetService("UserInputService")
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local InputTypeModule = require(CorePackages.Workspace.Packages.InputType)
local GetInputGroupFunction = InputTypeModule.getInputGroup
local FocusNavigationStore = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetFocusNavigationStore(false)
local ChatSelectorModule = require(RobloxGui.Modules.ChatSelector)

local function isUsingGamepad(): boolean --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetInputGroupFunction (copy), UserInputService (copy), InputTypeModule (copy)
	return GetInputGroupFunction(UserInputService:GetLastInputType()) == InputTypeModule.InputTypeConstants.Gamepad
end

return function(_)
	-- upvalues: ChatSelectorModule (copy), GetInputGroupFunction (copy), UserInputService (copy), InputTypeModule (copy), FocusUtils (copy), FocusNavigationStore (copy), isUsingGamepad (copy)
	if ChatSelectorModule:GetVisibility() and isUsingGamepad() then
		FocusUtils.FocusOffChrome(function()
			-- upvalues: FocusNavigationStore (upval)
			FocusNavigationStore.focusChatInputBar()
		end)
	end
end