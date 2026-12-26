-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.0ms ]]

local Parent = script.Parent
local CryoModule = require(Parent.Parent.Cryo)
local ValidationRulesUtilModule = require(Parent.util.ValidationRulesUtil)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local GetFFlagUGCValidationEyebrowEyelashSupportModule = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashSupport)
local GetFFlagUGCValidateCheckHSROwnerModule = require(Parent.flags.getFFlagUGCValidateCheckHSROwner)
local GetFFlagUGCValidateCheckTexturePackOwnerModule = require(Parent.flags.getFFlagUGCValidateCheckTexturePackOwner)
local UGCValidateMakeupDecalUVProperties = game:DefineFastFlag("UGCValidateMakeupDecalUVProperties", false)
local GetFFlagUGCValidateMakeupCategoryParityModule = require(Parent.flags.getFFlagUGCValidateMakeupCategoryParity)
local GetFFlagUGCValidateDisallowAeroMeshDataModule = require(Parent.flags.getFFlagUGCValidateDisallowAeroMeshData)
local GetFFlagUGCValidateWrapLayerDeformationMapsEmptyModule = require(Parent.flags.getFFlagUGCValidateWrapLayerDeformationMapsEmpty)
local EngineHasWrapLayerDeformationMapsModule = require(Parent.util.engineHasWrapLayerDeformationMaps)

local function convertArrayToTable(List) --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	local T = {}
	
	for _, Value in pairs(List) do
		T[Value] = true
	end
	return T
end

local Data = {
	MAX_HAT_TRIANGLES = ValidationRulesUtilModule:getRules().MeshRules.AccessoryMaxTriangles,
	MAX_TEXTURE_SIZE = ValidationRulesUtilModule:getRules().TextureRules.MaxTextureSize
}
Data.MATERIAL_WHITELIST = convertArrayToTable({ Enum.Material.Plastic })
Data.BANNED_CLASS_NAMES = {
	"Script", "LocalScript", "ModuleScript", "ParticleEmitter", "Fire", "Smoke",
	"Sparkles"
}
Data.R6_BODY_PARTS = {
	"Torso",
	"Left Leg",
	"Right Leg",
	"Left Arm",
	"Right Arm"
}
Data.R15_BODY_PARTS = {
	"Head", "UpperTorso", "LowerTorso", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
	"RightUpperLeg", "RightLowerLeg", "RightFoot", "LeftUpperArm", "LeftLowerArm",
	"LeftHand", "RightUpperArm", "RightLowerArm", "RightHand"
}
Data.R15_CAGE_PARTS = {
	"Head_OuterCage", "UpperTorso_OuterCage", "LowerTorso_OuterCage",
	"LeftUpperLeg_OuterCage", "LeftLowerLeg_OuterCage", "LeftFoot_OuterCage",
	"RightUpperLeg_OuterCage", "RightLowerLeg_OuterCage", "RightFoot_OuterCage",
	"LeftUpperArm_OuterCage", "LeftLowerArm_OuterCage", "LeftHand_OuterCage",
	"RightUpperArm_OuterCage", "RightLowerArm_OuterCage", "RightHand_OuterCage"
}
Data.NAMED_R15_BODY_PARTS = {}

for _, R15BodyPart in Data.R15_BODY_PARTS do
	Data.NAMED_R15_BODY_PARTS[R15BodyPart] = R15BodyPart
end
Data.NAMED_R15_BODY_PARTS.Head = "Head"
setmetatable(Data.NAMED_R15_BODY_PARTS, {
	__index = function()
		error("NAMED_R15_BODY_PARTS key does not exist")
		
		return nil
	end
})
Data.R15_STANDARD_JOINT_NAMES = {
	Root = true,
	HumanoidRootNode = true,
	DynamicHead = true,
	Head = true,
	UpperTorso = true,
	LowerTorso = true,
	LeftUpperLeg = true,
	LeftLowerLeg = true,
	LeftFoot = true,
	RightUpperLeg = true,
	RightLowerLeg = true,
	RightFoot = true,
	LeftUpperArm = true,
	LeftLowerArm = true,
	LeftHand = true,
	RightUpperArm = true,
	RightLowerArm = true,
	RightHand = true
}
Data.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES = { RBX_Leader = true, RBX_Follower = true }

for _, R15BodyPart1 in Data.R15_BODY_PARTS do
	Data.R15_STANDARD_JOINT_NAMES[R15BodyPart1] = true
end
Data.UGC_BODY_PARTS = {
	"Head", "UpperTorso", "LowerTorso", "LeftUpperLeg", "LeftLowerLeg", "LeftHand",
	"RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperArm", "LeftLowerArm",
	"LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot", "EyebrowAccessory",
	"EyelashAccessory", "HairAccessory"
}
Data.UGC_BODY_PART_NAMES_TO_ASSET_TYPE = {
	Head = Enum.AssetType.DynamicHead,
	UpperTorso = Enum.AssetType.Torso,
	LowerTorso = Enum.AssetType.Torso,
	LeftUpperArm = Enum.AssetType.LeftArm,
	LeftLowerArm = Enum.AssetType.LeftArm,
	LeftHand = Enum.AssetType.LeftArm,
	RightUpperArm = Enum.AssetType.RightArm,
	RightLowerArm = Enum.AssetType.RightArm,
	RightHand = Enum.AssetType.RightArm,
	LeftUpperLeg = Enum.AssetType.LeftLeg,
	LeftLowerLeg = Enum.AssetType.LeftLeg,
	LeftFoot = Enum.AssetType.LeftLeg,
	RightUpperLeg = Enum.AssetType.RightLeg,
	RightLowerLeg = Enum.AssetType.RightLeg,
	RightFoot = Enum.AssetType.RightLeg,
	EyebrowAccessory = Enum.AssetType.EyebrowAccessory,
	EyelashAccessory = Enum.AssetType.EyelashAccessory,
	HairAccessory = Enum.AssetType.HairAccessory
}
Data.UGC_SHOE_NAMES_TO_ASSET_TYPE = {
	LeftShoeAccessory = Enum.AssetType.LeftShoeAccessory,
	RightShoeAccessory = Enum.AssetType.RightShoeAccessory
}
Data.BUNDLE_TO_ASSET_MAPPING = {
	[Enum.BundleType.BodyParts] = Data.UGC_BODY_PART_NAMES_TO_ASSET_TYPE,
	[Enum.BundleType.BodyParts] = Data.UGC_SHOE_NAMES_TO_ASSET_TYPE
}
Data.ASSET_TYPES_THAT_SKIP_FOLDER = {
	Enum.AssetType.DynamicHead,
	Enum.AssetType.EyebrowAccessory,
	Enum.AssetType.EyelashAccessory,
	Enum.AssetType.HairAccessory
}
Data.FOLDER_NAMES = {
	R6 = "R6",
	R15ArtistIntent = "R15ArtistIntent",
	R15Fixed = "R15Fixed"
}
Data.EXTRA_BANNED_NAMES = { "Head", "HumanoidRootPart", "Humanoid" }

for _, Value in ipairs({
	"Body Colors", "Shirt Graphic", "Shirt", "Pants", "Health", "Animate"
}) do
	table.insert(Data.EXTRA_BANNED_NAMES, Value)
end
Data.BANNED_NAMES = {}

for _, Value1 in {
	Data.R6_BODY_PARTS,
	Data.R15_BODY_PARTS,
	Data.EXTRA_BANNED_NAMES
} do
	for _, Value2 in Value1 do
		Data.BANNED_NAMES[Value2] = true
	end
end
Data.ASSET_STATUS = {
	UNKNOWN = "Unknown",
	REVIEW_PENDING = "ReviewPending",
	MODERATED = "Moderated"
}
Data.MAKEUP_INFO = ValidationRulesUtilModule:getMakeupRules()
Data.ASSET_TYPE_INFO = {}
ValidationRulesUtilModule:getAccessoryRules(Data.ASSET_TYPE_INFO)
Data.FULL_BODY_BOUNDS = ValidationRulesUtilModule:getFullBodyRulesBounds()
Data.AvatarPartScaleTypes = {
	Classic = true,
	ProportionsSlender = true,
	ProportionsNormal = true
}
ValidationRulesUtilModule:getBodyPartRules(Data.ASSET_TYPE_INFO)
Data.BODYPART_TO_PARENT = {
	Head = nil,
	LowerTorso = nil,
	UpperTorso = "LowerTorso",
	LeftUpperArm = nil,
	LeftLowerArm = "LeftUpperArm",
	LeftHand = "LeftLowerArm",
	LeftUpperLeg = nil,
	LeftLowerLeg = "LeftUpperLeg",
	RightUpperArm = nil,
	RightLowerArm = "RightUpperArm",
	RightHand = "RightLowerArm",
	RightUpperLeg = nil,
	RightLowerLeg = "RightUpperLeg"
}
Data.BODYPART_TO_PARENT.RightFoot = "RightLowerLeg"
Data.BODYPART_TO_PARENT.LeftFoot = "LeftLowerLeg"
Data.RenderVsWrapMeshMaxDiff = ValidationRulesUtilModule:getRules().MeshRules.CageMeshMaxDistanceFromRenderMesh
Data.COMPARISON_METHODS = {
	SMALLER = "<",
	SMALLER_EQ = "<=",
	FUZZY_EQ = "=",
	EXACT_EQ = "==",
	GREATER_EQ = ">=",
	GREATER = ">",
	FOUND_IN = "one of the following:"
}
setmetatable(Data.COMPARISON_METHODS, {
	__index = function(_, p1)
		return error("Invalid COMPARISON_METHOD " .. tostring(p1))
	end
})
Data.INCLUSION_METHODS = {
	RUN_ON_ALL = "RUN_ON_ALL",
	INCLUSION_LIST = "INCLUSION_LIST",
	EXCLUSION_LIST = "EXCLUSION_LIST"
}
setmetatable(Data.INCLUSION_METHODS, {
	__index = function(_, p1)
		return error("Invalid INCLUSION_METHOD " .. tostring(p1))
	end
})
local EngineHasWrapLayerDeformationMapsModuleResult = GetFFlagUGCValidateWrapLayerDeformationMapsEmptyModule() and EngineHasWrapLayerDeformationMapsModule()
Data.PROPERTIES = {
	Instance = { Archivable = true },
	Attachment = { Visible = false },
	Decal = {
		Transparency = 0,
		Color3 = Color3.new(1, 1, 1),
		UVOffset = if UGCValidateMakeupDecalUVProperties then Vector2.new(0, 0) else nil,
		UVScale = if UGCValidateMakeupDecalUVProperties then Vector2.new(1, 1) else nil
	},
	SpecialMesh = {
		Offset = Vector3.new(0, 0, 0),
		VertexColor = Vector3.new(1, 1, 1),
		MeshType = Enum.MeshType.FileMesh
	},
	BasePart = {
		Anchored = false,
		CollisionGroupId = 0,
		CustomPhysicalProperties = CryoModule.None,
		Elasticity = 0.5,
		Friction = 0.3,
		LocalTransparencyModifier = 0,
		Massless = false,
		Reflectance = 0,
		RootPriority = 0,
		RotVelocity = Vector3.new(0, 0, 0),
		Velocity = Vector3.new(0, 0, 0),
		BackParamA = -0.5,
		BackParamB = 0.5,
		BackSurfaceInput = Enum.InputType.NoInput,
		BottomParamA = -0.5,
		BottomParamB = 0.5,
		BottomSurfaceInput = Enum.InputType.NoInput,
		FrontParamA = -0.5,
		FrontParamB = 0.5,
		FrontSurfaceInput = Enum.InputType.NoInput,
		LeftParamA = -0.5,
		LeftParamB = 0.5,
		LeftSurfaceInput = Enum.InputType.NoInput,
		RightParamA = -0.5,
		RightParamB = 0.5,
		RightSurfaceInput = Enum.InputType.NoInput,
		TopParamA = -0.5,
		TopParamB = 0.5,
		TopSurfaceInput = Enum.InputType.NoInput,
		BackSurface = Enum.SurfaceType.Smooth,
		BottomSurface = {
			[Data.COMPARISON_METHODS.FOUND_IN] = { Enum.SurfaceType.Smooth, Enum.SurfaceType.Inlet }
		},
		FrontSurface = Enum.SurfaceType.Smooth,
		LeftSurface = Enum.SurfaceType.Smooth,
		RightSurface = Enum.SurfaceType.Smooth,
		TopSurface = {
			[Data.COMPARISON_METHODS.FOUND_IN] = { Enum.SurfaceType.Smooth, Enum.SurfaceType.Studs }
		},
		Transparency = { [Data.COMPARISON_METHODS.EXACT_EQ] = 0 },
		Color = {
			[Data.COMPARISON_METHODS.FUZZY_EQ] = BrickColor.new("Medium stone grey").Color,
			[Data.INCLUSION_METHODS.EXCLUSION_LIST] = {
				Enum.AssetType.DynamicHead, Enum.AssetType.Torso, Enum.AssetType.LeftArm,
				Enum.AssetType.RightArm, Enum.AssetType.LeftLeg, Enum.AssetType.RightLeg
			}
		}
	},
	Part = { Shape = Enum.PartType.Block },
	MeshPart = {
		FluidFidelity = if GetFFlagUGCValidateDisallowAeroMeshDataModule() then Enum.FluidFidelity.Automatic else nil
	},
	SurfaceAppearance = {
		AlphaMode = if GetFFlagUGCValidationEyebrowEyelashSupportModule() then {
			{
				[Data.COMPARISON_METHODS.FOUND_IN] = { Enum.AlphaMode.Overlay, Enum.AlphaMode.Transparency },
				[Data.INCLUSION_METHODS.INCLUSION_LIST] = {
					Enum.AssetType.EyelashAccessory,
					Enum.AssetType.EyebrowAccessory
				}
			},
			{
				[Data.COMPARISON_METHODS.EXACT_EQ] = Enum.AlphaMode.Overlay,
				[Data.INCLUSION_METHODS.EXCLUSION_LIST] = {
					Enum.AssetType.EyelashAccessory,
					Enum.AssetType.EyebrowAccessory
				}
			}
		} else Enum.AlphaMode.Overlay,
		EmissiveStrength = {
			[Data.COMPARISON_METHODS.GREATER_EQ] = 0,
			[Data.COMPARISON_METHODS.SMALLER_EQ] = 40
		}
	},
	WrapLayer = {
		Enabled = true,
		CageOrigin = {
			PositionMagnitude = { [Data.COMPARISON_METHODS.SMALLER_EQ] = 10 },
			Orientation = {
				[Data.COMPARISON_METHODS.EXACT_EQ] = Vector3.new(0, 0, 0)
			}
		},
		ReferenceOrigin = {
			PositionMagnitude = { [Data.COMPARISON_METHODS.SMALLER_EQ] = 10 },
			Orientation = {
				[Data.COMPARISON_METHODS.EXACT_EQ] = Vector3.new(0, 0, 0)
			}
		},
		ImportOrigin = {
			PositionMagnitude = { [Data.COMPARISON_METHODS.SMALLER_EQ] = 8 }
		},
		BindOffset = {
			Position = {
				[Data.COMPARISON_METHODS.EXACT_EQ] = Vector3.new(0, 0, 0)
			},
			Orientation = {
				[Data.COMPARISON_METHODS.EXACT_EQ] = Vector3.new(0, 0, 0)
			}
		},
		RotateScaleDeformationMap = if EngineHasWrapLayerDeformationMapsModuleResult then Content.none else nil,
		ScaleOnlyDeformationMap = if EngineHasWrapLayerDeformationMapsModuleResult then Content.none else nil
	},
	WrapTarget = {
		CageOrigin = {
			PositionMagnitude = { [Data.COMPARISON_METHODS.SMALLER_EQ] = 10 },
			Orientation = {
				[Data.COMPARISON_METHODS.EXACT_EQ] = Vector3.new(0, 0, 0)
			}
		},
		ImportOrigin = {
			PositionMagnitude = { [Data.COMPARISON_METHODS.SMALLER_EQ] = 8 }
		}
	}
}
Data.CONTENT_ID_FIELDS = {
	SpecialMesh = { "MeshId", "TextureId" },
	MeshPart = { "MeshId", "TextureID" },
	SurfaceAppearance = { "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap" },
	Decal = { "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap" },
	WrapLayer = { "CageMeshId", "ReferenceMeshId" },
	WrapTarget = { "CageMeshId" },
	Animation = { "AnimationId" }
}
Data.CONTENT_FIELDS_WITHOUT_CONTENTID = { SurfaceAppearance = { "EmissiveMaskContent" } }

if GetFFlagUGCValidateCheckTexturePackOwnerModule() then
	table.insert(Data.CONTENT_ID_FIELDS.SurfaceAppearance, "TexturePack")
end
if GetFFlagUGCValidateCheckHSROwnerModule() then
	table.insert(Data.CONTENT_ID_FIELDS.WrapLayer, "HSRAssetId")
end
Data.CONTENT_ID_REQUIRED_FIELDS = {
	SpecialMesh = { MeshId = true, TextureId = true },
	MeshPart = { MeshId = true },
	WrapTarget = { CageMeshId = true },
	Animation = { AnimationId = true }
}
Data.CONTENT_ID_EDITABLE_PROPERTY = {
	MeshPart = { MeshId = "MeshContent", TextureID = "TextureContent" },
	WrapTarget = { CageMeshId = "CageMeshContent" },
	WrapLayer = {
		CageMeshId = "CageMeshContent",
		ReferenceMeshId = "ReferenceMeshContent"
	},
	SurfaceAppearance = {
		ColorMap = "ColorMapContent",
		MetalnessMap = "MetalnessMapContent",
		NormalMap = "NormalMapContent",
		RoughnessMap = "RoughnessMapContent"
	}
}
Data.CONTENT_TYPED_PROPERTIES_BY_CLASS = {
	MeshPart = { "MeshContent", "TextureContent" },
	WrapTarget = { "CageMeshContent" },
	WrapLayer = { "CageMeshContent", "ReferenceMeshContent" },
	SurfaceAppearance = {
		"ColorMapContent",
		"MetalnessMapContent",
		"NormalMapContent",
		"RoughnessMapContent",
		"EmissiveMaskContent"
	},
	Decal = {
		"ColorMapContent",
		"MetalnessMapContent",
		"NormalMapContent",
		"RoughnessMapContent"
	},
	WrapTextureTransfer = { "ReferenceCageMeshContent" }
}
Data.MESH_CONTENT_ID_FIELDS = {
	SpecialMesh = { "MeshId" },
	MeshPart = { "MeshId" },
	WrapTarget = { "CageMeshId" },
	WrapLayer = { "CageMeshId", "ReferenceMeshId" }
}
Data.TEXTURE_CONTENT_ID_FIELDS = {
	SpecialMesh = { "TextureId" },
	MeshPart = { "TextureID" },
	SurfaceAppearance = { "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap" },
	Decal = { "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap" }
}
Data.ASSET_RENDER_MESH_MAX_TRIANGLES = {
	DynamicHead = ValidationRulesUtilModule:getBodyPartMaxTrianglesRule(Enum.AssetType.DynamicHead),
	LeftArm = ValidationRulesUtilModule:getBodyPartMaxTrianglesRule(Enum.AssetType.LeftArm),
	RightArm = ValidationRulesUtilModule:getBodyPartMaxTrianglesRule(Enum.AssetType.RightArm),
	Torso = ValidationRulesUtilModule:getBodyPartMaxTrianglesRule(Enum.AssetType.Torso),
	LeftLeg = ValidationRulesUtilModule:getBodyPartMaxTrianglesRule(Enum.AssetType.LeftLeg),
	RightLeg = ValidationRulesUtilModule:getBodyPartMaxTrianglesRule(Enum.AssetType.RightLeg)
}
Data.WRAP_TARGET_CAGE_MESH_UV_COUNTS = {
	Head = 343,
	LeftUpperArm = 77,
	LeftLowerArm = 77,
	LeftHand = 86,
	RightUpperArm = 77,
	RightLowerArm = 77,
	RightHand = 86,
	UpperTorso = 257,
	LowerTorso = 105,
	LeftUpperLeg = 88,
	LeftLowerLeg = 88,
	LeftFoot = 86,
	RightUpperLeg = 88,
	RightLowerLeg = 88,
	RightFoot = 86
}
Data.PACKAGE_CONTENT_ID_FIELDS = CryoModule.Dictionary.join(Data.CONTENT_ID_FIELDS, {
	Sound = { "SoundId" },
	Decal = { "Texture" },
	VideoFrame = { "Video" },
	PackageLink = { "PackageId" },
	CharacterMesh = {
		"baseTextureAssetId",
		"overlayTextureAssetId",
		"meshAssetId"
	},
	Tool = { "TextureId" },
	Sky = {
		"SkyUp", "SkyLf", "SkyRt", "SkyBk", "SkyFt", "SkyDn", "Sun", "Moon"
	},
	Trail = { "texture" },
	Beam = { "texture" },
	ShirtGraphic = { "Graphic" },
	Shirt = { "ShirtTemplate" },
	Pants = { "PantsTemplate" },
	AdGui = { "FallbackImage" }
})
Data.ExperienceAuthHeaderKey = "RBX-ExperienceAuthorization"
Data.ContentType = "Content-Type"
Data.ApplicationJson = "application/json"
Data.GUIDAttributeName = "RBXGUID"
Data.GUIDAttributeMaxLength = 100
Data.EmoteIsUGCAttributeName = "RBXisUGCEmote"
Data.EmoteMaxPartTranslationAttributeName = "RBXmaxPartTranslation"
Data.AlternateMeshIdAttributeName = "RBX_ALT_MESH_ID"
Data.MESH_CONTENT_TYPE = {
	RENDER_MESH = "RenderMesh",
	OUTER_CAGE = "OuterCage",
	INNER_CAGE = "InnerCage"
}
Data.MESH_CONTENT_TYPE_TO_FIELD_NAME = {
	[Data.MESH_CONTENT_TYPE.RENDER_MESH] = "MeshId",
	[Data.MESH_CONTENT_TYPE.OUTER_CAGE] = "CageMeshId",
	[Data.MESH_CONTENT_TYPE.INNER_CAGE] = "ReferenceMeshId"
}
Data.ANIMATION_ASSET_INFO = {
	[Enum.AssetType.ClimbAnimation] = {
		modelName = "ClimbAnimation",
		stringValueNames = { "climb" }
	},
	[Enum.AssetType.FallAnimation] = {
		modelName = "FallAnimation",
		stringValueNames = { "fall" }
	},
	[Enum.AssetType.IdleAnimation] = {
		modelName = "IdleAnimation",
		stringValueNames = { "idle" }
	},
	[Enum.AssetType.JumpAnimation] = {
		modelName = "JumpAnimation",
		stringValueNames = { "jump" }
	},
	[Enum.AssetType.RunAnimation] = { modelName = "RunAnimation", stringValueNames = { "run" } },
	[Enum.AssetType.SwimAnimation] = {
		modelName = "SwimAnimation",
		stringValueNames = { "swim", "swimidle" }
	},
	[Enum.AssetType.WalkAnimation] = {
		modelName = "WalkAnimation",
		stringValueNames = { "walk" }
	}
}
Data.AllAssetUploadCategories = {
	ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
	ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD,
	ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
	ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH,
	ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY,
	ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION
}
table.insert(Data.AllAssetUploadCategories, ValidationEnumsModule.UploadCategory.ANIMATION)
Data.AllAssetUploadCategoriesIncludingMakeup = {}

for _, AllAssetUploadCategory in Data.AllAssetUploadCategories do
	table.insert(Data.AllAssetUploadCategoriesIncludingMakeup, AllAssetUploadCategory)
end
table.insert(Data.AllAssetUploadCategoriesIncludingMakeup, ValidationEnumsModule.UploadCategory.MAKEUP)

if GetFFlagUGCValidateMakeupCategoryParityModule() then
	table.insert(Data.AllAssetUploadCategories, ValidationEnumsModule.UploadCategory.MAKEUP)
end
Data.AllBundleUploadCategories = {
	ValidationEnumsModule.UploadCategory.FULL_BODY,
	ValidationEnumsModule.UploadCategory.BOTH_SHOES
}
table.insert(Data.AllBundleUploadCategories, ValidationEnumsModule.UploadCategory.ANIMATION_PACK)
Data.AllUploadCategories = {}

for _, Value3 in ValidationEnumsModule.UploadCategory do
	table.insert(Data.AllUploadCategories, Value3)
end
Data.AssetUploadsWithFolderStructure = {
	[Enum.AssetType.Torso] = true,
	[Enum.AssetType.LeftArm] = true,
	[Enum.AssetType.RightArm] = true,
	[Enum.AssetType.LeftLeg] = true,
	[Enum.AssetType.RightLeg] = true
}
Data.SkinningTransferRequiredTypes = {
	[Enum.AssetType.EyebrowAccessory] = true,
	[Enum.AssetType.EyelashAccessory] = true
}

return Data