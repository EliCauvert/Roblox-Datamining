-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CoreGui = game:GetService("CoreGui")
local GetCamMicPermissionsModule: (any, any, any) -> () = require(CoreGui.RobloxGui.Modules.Settings.getCamMicPermissions)
local MicrophoneDevicePermissionsLoggingModule = require(CoreGui.RobloxGui.Modules.Settings.Resources.MicrophoneDevicePermissionsLogging)
GetCamMicPermissionsModule(function(p1)
	-- upvalues: MicrophoneDevicePermissionsLoggingModule (copy)
	MicrophoneDevicePermissionsLoggingModule:init(p1.hasMicPermissions)
end, {
	require(game:GetService("CorePackages").Workspace.Packages.PermissionsProtocol).PermissionsProtocol.default.Permissions.MICROPHONE_ACCESS
}, true)