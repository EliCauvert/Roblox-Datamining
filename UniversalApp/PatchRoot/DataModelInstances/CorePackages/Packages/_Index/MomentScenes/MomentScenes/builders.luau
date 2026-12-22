local _ = require(script.Parent.Types)
local Snapshot3DModule = require(script.Parent.Builders.Snapshot3D)
local FlagsModule = require(script.Parent.Builders.Snapshot3D.Flags)
local config = {
	AvatarMoment = require(script.Parent.Builders.AvatarMoment)
}

if FlagsModule.MomentScenesSnapshot3D and FlagsModule.CaptureServiceGetScreenshotCaptureObject and FlagsModule.CaptureServiceScene3DSnapshot then
	config.Snapshot3D = Snapshot3DModule
end
return (table.freeze(config))