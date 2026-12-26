-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Types)
local Snapshot3DModule = require(script.Parent.Builders.Snapshot3D)
local FlagsModule = require(script.Parent.Builders.Snapshot3D.Flags)
local Data = {
	AvatarMoment = require(script.Parent.Builders.AvatarMoment)
}

if FlagsModule.MomentScenesSnapshot3D and FlagsModule.CaptureServiceGetScreenshotCaptureObject and FlagsModule.CaptureServiceScene3DSnapshot then
	Data.Snapshot3D = Snapshot3DModule
end
return (table.freeze(Data))