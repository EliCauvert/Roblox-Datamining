-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local _ = RobloxGui:WaitForChild("Modules")
require(CorePackages.Packages.UIBlox).init(require(CorePackages.Workspace.Packages.CoreScriptsInitializer).UIBloxInGameConfig)
local FFlagBuildExperienceInstanceSelection = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBuildExperienceInstanceSelection
local InstanceSelectionProtocolModule = if FFlagBuildExperienceInstanceSelection then require(CorePackages.Workspace.Packages.BuildExperience.InstanceSelectionProtocol) else nil

local function isSelectingInstance(): boolean --[[ Line: 19 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceInstanceSelection (copy), InstanceSelectionProtocolModule (copy)
	return FFlagBuildExperienceInstanceSelection and InstanceSelectionProtocolModule.getActiveRequest() ~= nil
end

if game:DefineFastFlag("FeedbackModuleEarlyFontInitialization", false) then
	local TextService = game:GetService("TextService")
	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Text = "random text"
	GetTextBoundsParams.Font = Font.fromEnum(Enum.Font.Gotham)
	GetTextBoundsParams.Size = 19
	GetTextBoundsParams.Width = 0
	local _ = TextService:GetTextBoundsAsync(GetTextBoundsParams)
end
local MessageBusService = game:GetService("MessageBusService")
local CaptureModeMessageId = MessageBusService:GetMessageId("CaptureMode", "sceneSelectionExitReason")
game:GetService("GuiService").NativeClose:Connect(function()
	-- upvalues: FFlagBuildExperienceInstanceSelection (copy), InstanceSelectionProtocolModule (copy), MessageBusService (copy), CaptureModeMessageId (copy), isSelectingInstance (copy)
	if isSelectingInstance() then
		InstanceSelectionProtocolModule.finishSelection({ status = "cancelled" })
	else
		MessageBusService:Publish(CaptureModeMessageId, { reason = "nativeExit" })
		game:GetService("ExperienceStateCaptureService"):ToggleCaptureMode()
	end
end)
game:WaitForChild("SafetyService")
local SafetyService = game:GetService("SafetyService")

if isSelectingInstance() then
	require(CorePackages.Workspace.Packages.BuildExperience.mountInstanceSelection)()
	
	return
end
if SafetyService.IsCaptureModeForReport then
	require(CorePackages.Workspace.Packages.InGameAssetReporting).initialize()
else
	require(RobloxGui.Modules.Feedback).initialize()
end