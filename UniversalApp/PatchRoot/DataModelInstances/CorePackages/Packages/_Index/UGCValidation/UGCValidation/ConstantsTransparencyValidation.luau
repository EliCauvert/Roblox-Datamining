-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent
local GetFIntUGCValidationHeadThresholdModule = require(Parent.flags.getFIntUGCValidationHeadThreshold)
local GetFIntUGCValidationTorsoThresholdFrontModule = require(Parent.flags.getFIntUGCValidationTorsoThresholdFront)
local GetFIntUGCValidationTorsoThresholdBackModule = require(Parent.flags.getFIntUGCValidationTorsoThresholdBack)
local GetFIntUGCValidationTorsoThresholdSideModule = require(Parent.flags.getFIntUGCValidationTorsoThresholdSide)
local GetFIntUGCValidationTorsoThresholdTopBottomModule = require(Parent.flags.getFIntUGCValidationTorsoThresholdTopBottom)
local GetFIntUGCValidationArmThresholdFrontModule = require(Parent.flags.getFIntUGCValidationArmThresholdFront)
local GetFIntUGCValidationArmThresholdBackModule = require(Parent.flags.getFIntUGCValidationArmThresholdBack)
local GetFIntUGCValidationArmThresholdSideModule = require(Parent.flags.getFIntUGCValidationArmThresholdSide)
local GetFIntUGCValidationArmThresholdTopBottomModule = require(Parent.flags.getFIntUGCValidationArmThresholdTopBottom)
local GetFIntUGCValidationLegThresholdFrontModule = require(Parent.flags.getFIntUGCValidationLegThresholdFront)
local GetFIntUGCValidationLegThresholdBackModule = require(Parent.flags.getFIntUGCValidationLegThresholdBack)
local GetFIntUGCValidationLegThresholdSideModule = require(Parent.flags.getFIntUGCValidationLegThresholdSide)
local GetFIntUGCValidationLegThresholdTopBottomModule = require(Parent.flags.getFIntUGCValidationLegThresholdTopBottom)
local Module = {
	CAMERA_ANGLES = {
		Front = "Front",
		Back = "Back",
		Left = "Left",
		Right = "Right",
		Top = "Top",
		Bottom = "Bottom"
	},
	ASSET_TRANSPARENCY_THRESHOLDS = {}
}
Module.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.DynamicHead] = {
	[Module.CAMERA_ANGLES.Front] = GetFIntUGCValidationHeadThresholdModule() / 100,
	[Module.CAMERA_ANGLES.Back] = GetFIntUGCValidationHeadThresholdModule() / 100,
	[Module.CAMERA_ANGLES.Left] = GetFIntUGCValidationHeadThresholdModule() / 100,
	[Module.CAMERA_ANGLES.Right] = GetFIntUGCValidationHeadThresholdModule() / 100,
	[Module.CAMERA_ANGLES.Top] = GetFIntUGCValidationHeadThresholdModule() / 100,
	[Module.CAMERA_ANGLES.Bottom] = GetFIntUGCValidationHeadThresholdModule() / 100
}
Module.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.Torso] = {
	[Module.CAMERA_ANGLES.Front] = GetFIntUGCValidationTorsoThresholdFrontModule() / 100,
	[Module.CAMERA_ANGLES.Back] = GetFIntUGCValidationTorsoThresholdBackModule() / 100,
	[Module.CAMERA_ANGLES.Left] = GetFIntUGCValidationTorsoThresholdSideModule() / 100,
	[Module.CAMERA_ANGLES.Right] = GetFIntUGCValidationTorsoThresholdSideModule() / 100,
	[Module.CAMERA_ANGLES.Top] = GetFIntUGCValidationTorsoThresholdTopBottomModule() / 100,
	[Module.CAMERA_ANGLES.Bottom] = GetFIntUGCValidationTorsoThresholdTopBottomModule() / 100
}
local Map = {
	[Module.CAMERA_ANGLES.Front] = GetFIntUGCValidationArmThresholdFrontModule() / 100,
	[Module.CAMERA_ANGLES.Back] = GetFIntUGCValidationArmThresholdBackModule() / 100,
	[Module.CAMERA_ANGLES.Left] = GetFIntUGCValidationArmThresholdSideModule() / 100,
	[Module.CAMERA_ANGLES.Right] = GetFIntUGCValidationArmThresholdSideModule() / 100,
	[Module.CAMERA_ANGLES.Top] = GetFIntUGCValidationArmThresholdTopBottomModule() / 100,
	[Module.CAMERA_ANGLES.Bottom] = GetFIntUGCValidationArmThresholdTopBottomModule() / 100
}
Module.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.LeftArm] = Map
Module.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.RightArm] = Map
local Map1 = {
	[Module.CAMERA_ANGLES.Front] = GetFIntUGCValidationLegThresholdFrontModule() / 100,
	[Module.CAMERA_ANGLES.Back] = GetFIntUGCValidationLegThresholdBackModule() / 100,
	[Module.CAMERA_ANGLES.Left] = GetFIntUGCValidationLegThresholdSideModule() / 100,
	[Module.CAMERA_ANGLES.Right] = GetFIntUGCValidationLegThresholdSideModule() / 100,
	[Module.CAMERA_ANGLES.Top] = GetFIntUGCValidationLegThresholdTopBottomModule() / 100,
	[Module.CAMERA_ANGLES.Bottom] = GetFIntUGCValidationLegThresholdTopBottomModule() / 100
}
Module.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.LeftLeg] = Map1
Module.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.RightLeg] = Map1
Module.ASSET_TRANSPARENCY_RASTER_SIZE = 100

return Module