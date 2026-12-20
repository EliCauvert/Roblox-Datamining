return {
	Instance = {
		Properties = { "Archivable", "ClassName", "Name", "Parent" }
	},
	Accoutrement = {
		Superclass = "Instance",
		Properties = {
			"AttachmentForward",
			"AttachmentPoint",
			"AttachmentPos",
			"AttachmentRight",
			"AttachmentUp"
		}
	},
	Accessory = {
		Superclass = "Accoutrement",
		Properties = { "AccessoryType" }
	},
	Hat = { Superclass = "Accoutrement", Properties = {} },
	AdvancedDragger = { Superclass = "Instance", Properties = {} },
	Animation = { Superclass = "Instance", Properties = { "AnimationId" } },
	AnimationClip = {
		Superclass = "Instance",
		Properties = { "Loop", "Priority" }
	},
	CurveAnimation = { Superclass = "AnimationClip", Properties = {} },
	KeyframeSequence = { Superclass = "AnimationClip", Properties = {} },
	AnimationController = { Superclass = "Instance", Properties = {} },
	AnimationRigData = { Superclass = "Instance", Properties = {} },
	AnimationTrack = {
		Superclass = "Instance",
		Properties = {
			"Animation", "IsPlaying", "Length", "Looped", "Priority", "Speed",
			"TimePosition", "WeightCurrent", "WeightTarget"
		}
	},
	Animator = { Superclass = "Instance", Properties = {} },
	Atmosphere = {
		Superclass = "Instance",
		Properties = {
			"Color", "Decay", "Density", "Glare", "Haze", "Offset"
		}
	},
	Attachment = {
		Superclass = "Instance",
		Properties = {
			"Axis", "CFrame", "Orientation", "Position", "SecondaryAxis", "Visible",
			"WorldAxis", "WorldCFrame", "WorldOrientation", "WorldPosition",
			"WorldSecondaryAxis"
		}
	},
	Bone = {
		Superclass = "Attachment",
		Properties = {
			"Transform",
			"TransformedCFrame",
			"TransformedWorldCFrame"
		}
	},
	Backpack = { Superclass = "Instance", Properties = {} },
	BackpackItem = { Superclass = "Instance", Properties = { "TextureId" } },
	HopperBin = {
		Superclass = "BackpackItem",
		Properties = { "Active", "BinType" }
	},
	Tool = {
		Superclass = "BackpackItem",
		Properties = {
			"CanBeDropped", "Enabled", "Grip", "GripForward", "GripPos", "GripRight",
			"GripUp", "ManualActivationOnly", "RequiresHandle", "ToolTip"
		}
	},
	Flag = { Superclass = "Tool", Properties = { "TeamColor" } },
	BasePlayerGui = { Superclass = "Instance", Properties = {} },
	PlayerGui = {
		Superclass = "BasePlayerGui",
		Properties = {
			"CurrentScreenOrientation",
			"ScreenOrientation",
			"SelectionImageObject"
		}
	},
	BaseWrap = {
		Superclass = "Instance",
		Properties = {
			"CageMeshId",
			"CageOrigin",
			"CageOriginWorld",
			"ImportOrigin",
			"ImportOriginWorld"
		}
	},
	WrapLayer = {
		Superclass = "BaseWrap",
		Properties = {
			"BindOffset", "Enabled", "Order", "Puffiness", "ReferenceMeshId",
			"ReferenceOrigin", "ReferenceOriginWorld", "ShrinkFactor"
		}
	},
	WrapTarget = { Superclass = "BaseWrap", Properties = { "Stiffness" } },
	Beam = {
		Superclass = "Instance",
		Properties = {
			"Attachment0", "Attachment1", "Brightness", "Color", "CurveSize0",
			"CurveSize1", "Enabled", "FaceCamera", "LightEmission", "LightInfluence",
			"Segments", "Texture", "TextureLength", "TextureMode", "TextureSpeed",
			"Transparency", "Width0", "Width1", "ZOffset"
		}
	},
	BindableEvent = { Superclass = "Instance", Properties = {} },
	BindableFunction = { Superclass = "Instance", Properties = {} },
	BodyMover = { Superclass = "Instance", Properties = {} },
	BodyAngularVelocity = {
		Superclass = "BodyMover",
		Properties = { "AngularVelocity", "MaxTorque", "P" }
	},
	BodyForce = { Superclass = "BodyMover", Properties = { "Force" } },
	BodyGyro = {
		Superclass = "BodyMover",
		Properties = { "CFrame", "D", "MaxTorque", "P" }
	},
	BodyPosition = {
		Superclass = "BodyMover",
		Properties = { "D", "MaxForce", "P", "Position" }
	},
	BodyThrust = {
		Superclass = "BodyMover",
		Properties = { "Force", "Location" }
	},
	BodyVelocity = {
		Superclass = "BodyMover",
		Properties = { "MaxForce", "P", "Velocity" }
	},
	RocketPropulsion = {
		Superclass = "BodyMover",
		Properties = {
			"CartoonFactor", "MaxSpeed", "MaxThrust", "MaxTorque", "Target",
			"TargetOffset", "TargetRadius", "ThrustD", "ThrustP", "TurnD", "TurnP"
		}
	},
	Breakpoint = { Superclass = "Instance", Properties = {} },
	Camera = {
		Superclass = "Instance",
		Properties = {
			"CFrame", "CameraSubject", "CameraType", "DiagonalFieldOfView", "FieldOfView",
			"FieldOfViewMode", "Focus", "HeadLocked", "HeadScale", "MaxAxisFieldOfView",
			"NearPlaneZ", "ViewportSize"
		}
	},
	CharacterAppearance = { Superclass = "Instance", Properties = {} },
	BodyColors = {
		Superclass = "CharacterAppearance",
		Properties = {
			"HeadColor", "HeadColor3", "LeftArmColor", "LeftArmColor3", "LeftLegColor",
			"LeftLegColor3", "RightArmColor", "RightArmColor3", "RightLegColor",
			"RightLegColor3", "TorsoColor", "TorsoColor3"
		}
	},
	CharacterMesh = {
		Superclass = "CharacterAppearance",
		Properties = {
			"BaseTextureId",
			"BodyPart",
			"MeshId",
			"OverlayTextureId"
		}
	},
	Clothing = {
		Superclass = "CharacterAppearance",
		Properties = { "Color3" }
	},
	Pants = {
		Superclass = "Clothing",
		Properties = { "PantsTemplate" }
	},
	Shirt = {
		Superclass = "Clothing",
		Properties = { "ShirtTemplate" }
	},
	ShirtGraphic = {
		Superclass = "CharacterAppearance",
		Properties = { "Color3", "Graphic" }
	},
	Skin = {
		Superclass = "CharacterAppearance",
		Properties = { "SkinColor" }
	},
	ClickDetector = {
		Superclass = "Instance",
		Properties = { "CursorIcon", "MaxActivationDistance" }
	},
	Clouds = {
		Superclass = "Instance",
		Properties = { "Color", "Cover", "Density", "Enabled" }
	},
	CommandInstance = {
		Superclass = "Instance",
		Properties = {
			"AllowGUIAccessPoints", "Checked", "DefaultShortcut", "DisplayName", "Enabled",
			"Icon", "Name", "Permission", "StatusTip"
		}
	},
	Configuration = { Superclass = "Instance", Properties = {} },
	Constraint = {
		Superclass = "Instance",
		Properties = {
			"Active", "Attachment0", "Attachment1", "Color", "Enabled", "Visible"
		}
	},
	AlignOrientation = {
		Superclass = "Constraint",
		Properties = {
			"AlignType", "CFrame", "MaxAngularVelocity", "MaxTorque", "Mode",
			"PrimaryAxis", "PrimaryAxisOnly", "ReactionTorqueEnabled", "Responsiveness",
			"RigidityEnabled", "SecondaryAxis"
		}
	},
	AlignPosition = {
		Superclass = "Constraint",
		Properties = {
			"ApplyAtCenterOfMass", "MaxForce", "MaxVelocity", "Mode", "Position",
			"ReactionForceEnabled", "Responsiveness", "RigidityEnabled"
		}
	},
	AngularVelocity = {
		Superclass = "Constraint",
		Properties = {
			"AngularVelocity",
			"MaxTorque",
			"ReactionTorqueEnabled",
			"RelativeTo"
		}
	},
	BallSocketConstraint = {
		Superclass = "Constraint",
		Properties = {
			"LimitsEnabled", "MaxFrictionTorque", "Radius", "Restitution",
			"TwistLimitsEnabled", "TwistLowerAngle", "TwistUpperAngle", "UpperAngle"
		}
	},
	HingeConstraint = {
		Superclass = "Constraint",
		Properties = {
			"ActuatorType", "AngularResponsiveness", "AngularSpeed", "AngularVelocity",
			"CurrentAngle", "LimitsEnabled", "LowerAngle", "MotorMaxAcceleration",
			"MotorMaxTorque", "Radius", "Restitution", "ServoMaxTorque", "TargetAngle",
			"UpperAngle"
		}
	},
	LineForce = {
		Superclass = "Constraint",
		Properties = {
			"ApplyAtCenterOfMass",
			"InverseSquareLaw",
			"Magnitude",
			"MaxForce",
			"ReactionForceEnabled"
		}
	},
	LinearVelocity = {
		Superclass = "Constraint",
		Properties = {
			"LineDirection", "LineVelocity", "MaxForce", "PlaneVelocity",
			"PrimaryTangentAxis", "RelativeTo", "SecondaryTangentAxis", "VectorVelocity",
			"VelocityConstraintMode"
		}
	},
	Plane = { Superclass = "Constraint", Properties = {} },
	RodConstraint = {
		Superclass = "Constraint",
		Properties = {
			"CurrentDistance", "Length", "LimitAngle0", "LimitAngle1", "LimitsEnabled",
			"Thickness"
		}
	},
	RopeConstraint = {
		Superclass = "Constraint",
		Properties = {
			"CurrentDistance", "Length", "Restitution", "Thickness", "WinchEnabled",
			"WinchForce", "WinchResponsiveness", "WinchSpeed", "WinchTarget"
		}
	},
	SlidingBallConstraint = {
		Superclass = "Constraint",
		Properties = {
			"ActuatorType", "CurrentPosition", "LimitsEnabled", "LinearResponsiveness",
			"LowerLimit", "MotorMaxAcceleration", "MotorMaxForce", "Restitution",
			"ServoMaxForce", "Size", "Speed", "TargetPosition", "UpperLimit", "Velocity"
		}
	},
	CylindricalConstraint = {
		Superclass = "SlidingBallConstraint",
		Properties = {
			"AngularActuatorType", "AngularLimitsEnabled", "AngularResponsiveness",
			"AngularRestitution", "AngularSpeed", "AngularVelocity", "CurrentAngle",
			"InclinationAngle", "LowerAngle", "MotorMaxAngularAcceleration",
			"MotorMaxTorque", "RotationAxisVisible", "ServoMaxTorque", "TargetAngle",
			"UpperAngle", "WorldRotationAxis"
		}
	},
	PrismaticConstraint = { Superclass = "SlidingBallConstraint", Properties = {} },
	SpringConstraint = {
		Superclass = "Constraint",
		Properties = {
			"Coils", "CurrentLength", "Damping", "FreeLength", "LimitsEnabled", "MaxForce",
			"MaxLength", "MinLength", "Radius", "Stiffness", "Thickness"
		}
	},
	Torque = {
		Superclass = "Constraint",
		Properties = { "RelativeTo", "Torque" }
	},
	TorsionSpringConstraint = {
		Superclass = "Constraint",
		Properties = {
			"Coils", "CurrentAngle", "Damping", "LimitsEnabled", "MaxAngle", "MaxTorque",
			"Radius", "Restitution", "Stiffness"
		}
	},
	UniversalConstraint = {
		Superclass = "Constraint",
		Properties = { "LimitsEnabled", "MaxAngle", "Radius", "Restitution" }
	},
	VectorForce = {
		Superclass = "Constraint",
		Properties = { "ApplyAtCenterOfMass", "Force", "RelativeTo" }
	},
	Controller = { Superclass = "Instance", Properties = {} },
	HumanoidController = { Superclass = "Controller", Properties = {} },
	SkateboardController = {
		Superclass = "Controller",
		Properties = { "Steer", "Throttle" }
	},
	VehicleController = { Superclass = "Controller", Properties = {} },
	CustomEvent = { Superclass = "Instance", Properties = {} },
	CustomEventReceiver = { Superclass = "Instance", Properties = {} },
	DataModelMesh = {
		Superclass = "Instance",
		Properties = { "Offset", "Scale", "VertexColor" }
	},
	BevelMesh = { Superclass = "DataModelMesh", Properties = {} },
	BlockMesh = { Superclass = "BevelMesh", Properties = {} },
	CylinderMesh = { Superclass = "BevelMesh", Properties = {} },
	FileMesh = {
		Superclass = "DataModelMesh",
		Properties = { "MeshId", "TextureId" }
	},
	SpecialMesh = { Superclass = "FileMesh", Properties = { "MeshType" } },
	DataModelSession = { Superclass = "Instance", Properties = {} },
	DataStoreIncrementOptions = { Superclass = "Instance", Properties = {} },
	DataStoreInfo = {
		Superclass = "Instance",
		Properties = { "CreatedTime", "DataStoreName", "UpdatedTime" }
	},
	DataStoreKey = { Superclass = "Instance", Properties = { "KeyName" } },
	DataStoreKeyInfo = {
		Superclass = "Instance",
		Properties = { "CreatedTime", "UpdatedTime", "Version" }
	},
	DataStoreObjectVersionInfo = {
		Superclass = "Instance",
		Properties = { "CreatedTime", "IsDeleted", "Version" }
	},
	DataStoreOptions = { Superclass = "Instance", Properties = { "AllScopes" } },
	DataStoreSetOptions = { Superclass = "Instance", Properties = {} },
	DebugSettings = {
		Superclass = "Instance",
		Properties = {
			"DataModel", "InstanceCount", "IsScriptStackTracingEnabled", "JobCount",
			"PlayerCount", "ReportSoundWarnings", "RobloxVersion",
			"TickCountPreciseOverride"
		}
	},
	DebuggerBreakpoint = {
		Superclass = "Instance",
		Properties = {
			"Condition", "ContinueExecution", "IsEnabled", "Line", "LogExpression",
			"isContextDependentBreakpoint"
		}
	},
	DebuggerConnection = { Superclass = "Instance", Properties = {} },
	DebuggerLuaResponse = { Superclass = "Instance", Properties = {} },
	DebuggerVariable = { Superclass = "Instance", Properties = {} },
	DebuggerWatch = { Superclass = "Instance", Properties = { "Expression" } },
	Dialog = {
		Superclass = "Instance",
		Properties = {
			"BehaviorType", "ConversationDistance", "GoodbyeChoiceActive", "GoodbyeDialog",
			"InUse", "InitialPrompt", "Purpose", "Tone", "TriggerDistance", "TriggerOffset"
		}
	},
	DialogChoice = {
		Superclass = "Instance",
		Properties = {
			"GoodbyeChoiceActive",
			"GoodbyeDialog",
			"ResponseDialog",
			"UserDialog"
		}
	},
	Dragger = { Superclass = "Instance", Properties = {} },
	EulerRotationCurve = {
		Superclass = "Instance",
		Properties = { "RotationOrder" }
	},
	Explosion = {
		Superclass = "Instance",
		Properties = {
			"BlastPressure", "BlastRadius", "DestroyJointRadiusPercent", "ExplosionType",
			"Position", "Visible"
		}
	},
	FaceControls = {
		Superclass = "Instance",
		Properties = {
			"ChinRaiser", "ChinRaiserUpperLip", "Corrugator", "EyesLookDown",
			"EyesLookLeft", "EyesLookRight", "EyesLookUp", "FlatPucker", "Funneler",
			"JawDrop", "JawLeft", "JawRight", "LeftBrowLowerer", "LeftCheekPuff",
			"LeftCheekRaiser", "LeftDimpler", "LeftEyeClosed", "LeftEyeUpperLidRaiser",
			"LeftInnerBrowRaiser", "LeftLipCornerDown", "LeftLipCornerPuller",
			"LeftLipStretcher", "LeftLowerLipDepressor", "LeftNoseWrinkler",
			"LeftOuterBrowRaiser", "LeftUpperLipRaiser", "LipPresser", "LipsTogether",
			"LowerLipSuck", "MouthLeft", "MouthRight", "Pucker", "RightBrowLowerer",
			"RightCheekPuff", "RightCheekRaiser", "RightDimpler", "RightEyeClosed",
			"RightEyeUpperLidRaiser", "RightInnerBrowRaiser", "RightLipCornerDown",
			"RightLipCornerPuller", "RightLipStretcher", "RightLowerLipDepressor",
			"RightNoseWrinkler", "RightOuterBrowRaiser", "RightUpperLipRaiser",
			"TongueDown", "TongueOut", "TongueUp", "UpperLipSuck"
		}
	},
	FaceInstance = { Superclass = "Instance", Properties = { "Face" } },
	Decal = {
		Superclass = "FaceInstance",
		Properties = { "Color3", "Texture", "Transparency", "ZIndex" }
	},
	Texture = {
		Superclass = "Decal",
		Properties = {
			"OffsetStudsU",
			"OffsetStudsV",
			"StudsPerTileU",
			"StudsPerTileV"
		}
	},
	Feature = {
		Superclass = "Instance",
		Properties = { "FaceId", "InOut", "LeftRight", "TopBottom" }
	},
	Hole = { Superclass = "Feature", Properties = {} },
	MotorFeature = { Superclass = "Feature", Properties = {} },
	File = { Superclass = "Instance", Properties = {} },
	Fire = {
		Superclass = "Instance",
		Properties = {
			"Color",
			"Enabled",
			"Heat",
			"SecondaryColor",
			"Size"
		}
	},
	FloatCurve = { Superclass = "Instance", Properties = { "Length" } },
	Folder = { Superclass = "Instance", Properties = {} },
	ForceField = { Superclass = "Instance", Properties = { "Visible" } },
	FunctionalTest = { Superclass = "Instance", Properties = { "Description" } },
	GameSettings = {
		Superclass = "Instance",
		Properties = {
			"AdditionalCoreIncludeDirs",
			"OverrideStarterScript",
			"VideoCaptureEnabled",
			"VideoRecording"
		}
	},
	GlobalDataStore = { Superclass = "Instance", Properties = {} },
	DataStore = { Superclass = "GlobalDataStore", Properties = {} },
	OrderedDataStore = { Superclass = "GlobalDataStore", Properties = {} },
	GuiBase = { Superclass = "Instance", Properties = {} },
	GuiBase2d = {
		Superclass = "GuiBase",
		Properties = {
			"AbsolutePosition",
			"AbsoluteRotation",
			"AbsoluteSize",
			"AutoLocalize",
			"RootLocalizationTable"
		}
	},
	GuiObject = {
		Superclass = "GuiBase2d",
		Properties = {
			"Active", "AnchorPoint", "AutomaticSize", "BackgroundColor3",
			"BackgroundTransparency", "BorderColor3", "BorderMode", "BorderSizePixel",
			"ClipsDescendants", "LayoutOrder", "NextSelectionDown", "NextSelectionLeft",
			"NextSelectionRight", "NextSelectionUp", "Position", "Rotation", "Selectable",
			"SelectionImageObject", "Size", "SizeConstraint", "Visible", "ZIndex"
		}
	},
	CanvasGroup = {
		Superclass = "GuiObject",
		Properties = { "GroupColor", "Transparency" }
	},
	Frame = { Superclass = "GuiObject", Properties = { "Style" } },
	GuiButton = {
		Superclass = "GuiObject",
		Properties = { "AutoButtonColor", "Modal", "Selected", "Style" }
	},
	ImageButton = {
		Superclass = "GuiButton",
		Properties = {
			"HoverImage", "Image", "ImageColor3", "ImageRectOffset", "ImageRectSize",
			"ImageTransparency", "IsLoaded", "PressedImage", "ResampleMode", "ScaleType",
			"SliceCenter", "SliceScale", "TileSize"
		}
	},
	TextButton = {
		Superclass = "GuiButton",
		Properties = {
			"ContentText", "Font", "LineHeight", "MaxVisibleGraphemes", "RichText", "Text",
			"TextBounds", "TextColor3", "TextFits", "TextScaled", "TextSize",
			"TextStrokeColor3", "TextStrokeTransparency", "TextTransparency",
			"TextTruncate", "TextWrapped", "TextXAlignment", "TextYAlignment"
		}
	},
	GuiLabel = { Superclass = "GuiObject", Properties = {} },
	ImageLabel = {
		Superclass = "GuiLabel",
		Properties = {
			"Image", "ImageColor3", "ImageRectOffset", "ImageRectSize",
			"ImageTransparency", "IsLoaded", "ResampleMode", "ScaleType", "SliceCenter",
			"SliceScale", "TileSize"
		}
	},
	TextLabel = {
		Superclass = "GuiLabel",
		Properties = {
			"ContentText", "Font", "LineHeight", "MaxVisibleGraphemes", "RichText", "Text",
			"TextBounds", "TextColor3", "TextFits", "TextScaled", "TextSize",
			"TextStrokeColor3", "TextStrokeTransparency", "TextTransparency",
			"TextTruncate", "TextWrapped", "TextXAlignment", "TextYAlignment"
		}
	},
	ScrollingFrame = {
		Superclass = "GuiObject",
		Properties = {
			"AbsoluteCanvasSize", "AbsoluteWindowSize", "AutomaticCanvasSize",
			"BottomImage", "CanvasPosition", "CanvasSize", "ElasticBehavior",
			"HorizontalScrollBarInset", "MidImage", "ScrollBarImageColor3",
			"ScrollBarImageTransparency", "ScrollBarThickness", "ScrollingDirection",
			"ScrollingEnabled", "TopImage", "VerticalScrollBarInset",
			"VerticalScrollBarPosition"
		}
	},
	TextBox = {
		Superclass = "GuiObject",
		Properties = {
			"ClearTextOnFocus", "ContentText", "CursorPosition", "Font", "LineHeight",
			"MaxVisibleGraphemes", "MultiLine", "PlaceholderColor3", "PlaceholderText",
			"RichText", "SelectionStart", "ShowNativeInput", "Text", "TextBounds",
			"TextColor3", "TextEditable", "TextFits", "TextScaled", "TextSize",
			"TextStrokeColor3", "TextStrokeTransparency", "TextTransparency",
			"TextTruncate", "TextWrapped", "TextXAlignment", "TextYAlignment"
		}
	},
	VideoFrame = {
		Superclass = "GuiObject",
		Properties = {
			"IsLoaded", "Looped", "Playing", "Resolution", "TimeLength", "TimePosition",
			"Video", "Volume"
		}
	},
	ViewportFrame = {
		Superclass = "GuiObject",
		Properties = {
			"Ambient", "CurrentCamera", "ImageColor3", "ImageTransparency", "LightColor",
			"LightDirection"
		}
	},
	LayerCollector = {
		Superclass = "GuiBase2d",
		Properties = { "Enabled", "ResetOnSpawn", "ZIndexBehavior" }
	},
	BillboardGui = {
		Superclass = "LayerCollector",
		Properties = {
			"Active", "Adornee", "AlwaysOnTop", "Brightness", "ClipsDescendants",
			"CurrentDistance", "DistanceLowerLimit", "DistanceStep", "DistanceUpperLimit",
			"ExtentsOffset", "ExtentsOffsetWorldSpace", "LightInfluence", "MaxDistance",
			"PlayerToHideFrom", "Size", "SizeOffset", "StudsOffset",
			"StudsOffsetWorldSpace"
		}
	},
	PluginGui = { Superclass = "LayerCollector", Properties = { "Title" } },
	DockWidgetPluginGui = {
		Superclass = "PluginGui",
		Properties = { "HostWidgetWasRestored" }
	},
	QWidgetPluginGui = { Superclass = "PluginGui", Properties = {} },
	ScreenGui = {
		Superclass = "LayerCollector",
		Properties = { "DisplayOrder", "IgnoreGuiInset" }
	},
	GuiMain = { Superclass = "ScreenGui", Properties = {} },
	SurfaceGui = {
		Superclass = "LayerCollector",
		Properties = {
			"Active", "Adornee", "AlwaysOnTop", "Brightness", "CanvasSize",
			"ClipsDescendants", "Face", "LightInfluence", "PixelsPerStud", "SizingMode",
			"ToolPunchThroughDistance", "ZOffset"
		}
	},
	GuiBase3d = {
		Superclass = "GuiBase",
		Properties = { "Color3", "Transparency", "Visible" }
	},
	FloorWire = {
		Superclass = "GuiBase3d",
		Properties = {
			"CycleOffset", "From", "StudsBetweenTextures", "Texture", "TextureSize", "To",
			"Velocity", "WireRadius"
		}
	},
	InstanceAdornment = { Superclass = "GuiBase3d", Properties = { "Adornee" } },
	SelectionBox = {
		Superclass = "InstanceAdornment",
		Properties = { "LineThickness", "SurfaceColor3", "SurfaceTransparency" }
	},
	PVAdornment = { Superclass = "GuiBase3d", Properties = { "Adornee" } },
	HandleAdornment = {
		Superclass = "PVAdornment",
		Properties = {
			"AdornCullingMode",
			"AlwaysOnTop",
			"CFrame",
			"SizeRelativeOffset",
			"ZIndex"
		}
	},
	BoxHandleAdornment = { Superclass = "HandleAdornment", Properties = { "Size" } },
	ConeHandleAdornment = {
		Superclass = "HandleAdornment",
		Properties = { "Height", "Radius" }
	},
	CylinderHandleAdornment = {
		Superclass = "HandleAdornment",
		Properties = { "Angle", "Height", "InnerRadius", "Radius" }
	},
	ImageHandleAdornment = {
		Superclass = "HandleAdornment",
		Properties = { "Image", "Size" }
	},
	LineHandleAdornment = {
		Superclass = "HandleAdornment",
		Properties = { "Length", "Thickness" }
	},
	SphereHandleAdornment = {
		Superclass = "HandleAdornment",
		Properties = { "Radius" }
	},
	ParabolaAdornment = { Superclass = "PVAdornment", Properties = {} },
	SelectionSphere = {
		Superclass = "PVAdornment",
		Properties = { "SurfaceColor3", "SurfaceTransparency" }
	},
	PartAdornment = { Superclass = "GuiBase3d", Properties = { "Adornee" } },
	HandlesBase = { Superclass = "PartAdornment", Properties = {} },
	ArcHandles = { Superclass = "HandlesBase", Properties = { "Axes" } },
	Handles = {
		Superclass = "HandlesBase",
		Properties = { "Faces", "Style" }
	},
	SurfaceSelection = {
		Superclass = "PartAdornment",
		Properties = { "TargetSurface" }
	},
	SelectionLasso = { Superclass = "GuiBase3d", Properties = { "Humanoid" } },
	SelectionPartLasso = { Superclass = "SelectionLasso", Properties = { "Part" } },
	SelectionPointLasso = { Superclass = "SelectionLasso", Properties = { "Point" } },
	Highlight = {
		Superclass = "Instance",
		Properties = {
			"DepthMode", "Enabled", "FillColor", "FillTransparency", "OutlineColor",
			"OutlineTransparency"
		}
	},
	HttpRequest = { Superclass = "Instance", Properties = {} },
	Humanoid = {
		Superclass = "Instance",
		Properties = {
			"AutoJumpEnabled", "AutoRotate", "AutomaticScalingEnabled",
			"BreakJointsOnDeath", "CameraOffset", "DisplayDistanceType", "DisplayName",
			"FloorMaterial", "Health", "HealthDisplayDistance", "HealthDisplayType",
			"HipHeight", "Jump", "JumpHeight", "JumpPower", "MaxHealth", "MaxSlopeAngle",
			"MoveDirection", "NameDisplayDistance", "NameOcclusion", "PlatformStand",
			"RequiresNeck", "RigType", "RootPart", "SeatPart", "Sit", "TargetPoint",
			"UseJumpPower", "WalkSpeed", "WalkToPart", "WalkToPoint"
		}
	},
	HumanoidDescription = {
		Superclass = "Instance",
		Properties = {
			"BackAccessory", "BodyTypeScale", "ClimbAnimation", "DepthScale", "Face",
			"FaceAccessory", "FallAnimation", "FrontAccessory", "GraphicTShirt",
			"HairAccessory", "HatAccessory", "Head", "HeadColor", "HeadScale",
			"HeightScale", "IdleAnimation", "JumpAnimation", "LeftArm", "LeftArmColor",
			"LeftLeg", "LeftLegColor", "NeckAccessory", "Pants", "ProportionScale",
			"RightArm", "RightArmColor", "RightLeg", "RightLegColor", "RunAnimation",
			"Shirt", "ShouldersAccessory", "SwimAnimation", "Torso", "TorsoColor",
			"WaistAccessory", "WalkAnimation", "WidthScale"
		}
	},
	ImporterBaseSettings = {
		Superclass = "Instance",
		Properties = { "Id", "ImportName", "ShouldImport" }
	},
	ImporterGroupSettings = {
		Superclass = "ImporterBaseSettings",
		Properties = { "Anchored", "ImportAsModelAsset", "InsertInWorkspace" }
	},
	ImporterJointSettings = { Superclass = "ImporterBaseSettings", Properties = {} },
	ImporterMeshSettings = {
		Superclass = "ImporterBaseSettings",
		Properties = {
			"Anchored",
			"Dimensions",
			"DoubleSided",
			"IgnoreVertexColors",
			"PolygonCount"
		}
	},
	ImporterRootSettings = {
		Superclass = "ImporterBaseSettings",
		Properties = {
			"Anchored", "FileDimensions", "ImportAsModelAsset", "InsertInWorkspace",
			"InvertNegativeFaces", "MergeMeshes", "PolygonCount", "RigType", "ScaleUnit",
			"WorldForward", "WorldUp"
		}
	},
	ImporterTextureSettings = {
		Superclass = "ImporterBaseSettings",
		Properties = { "FilePath" }
	},
	InputObject = {
		Superclass = "Instance",
		Properties = {
			"Delta",
			"KeyCode",
			"Position",
			"UserInputState",
			"UserInputType"
		}
	},
	JointInstance = {
		Superclass = "Instance",
		Properties = {
			"Active", "C0", "C1", "Enabled", "Part0", "Part1"
		}
	},
	DynamicRotate = {
		Superclass = "JointInstance",
		Properties = { "BaseAngle" }
	},
	RotateP = { Superclass = "DynamicRotate", Properties = {} },
	RotateV = { Superclass = "DynamicRotate", Properties = {} },
	Glue = {
		Superclass = "JointInstance",
		Properties = { "F0", "F1", "F2", "F3" }
	},
	ManualSurfaceJointInstance = { Superclass = "JointInstance", Properties = {} },
	ManualGlue = {
		Superclass = "ManualSurfaceJointInstance",
		Properties = {}
	},
	ManualWeld = {
		Superclass = "ManualSurfaceJointInstance",
		Properties = {}
	},
	Motor = {
		Superclass = "JointInstance",
		Properties = { "CurrentAngle", "DesiredAngle", "MaxVelocity" }
	},
	Motor6D = { Superclass = "Motor", Properties = {} },
	Rotate = { Superclass = "JointInstance", Properties = {} },
	Snap = { Superclass = "JointInstance", Properties = {} },
	VelocityMotor = {
		Superclass = "JointInstance",
		Properties = { "CurrentAngle", "DesiredAngle", "Hole", "MaxVelocity" }
	},
	Weld = { Superclass = "JointInstance", Properties = {} },
	Keyframe = { Superclass = "Instance", Properties = { "Time" } },
	KeyframeMarker = { Superclass = "Instance", Properties = { "Value" } },
	Light = {
		Superclass = "Instance",
		Properties = { "Brightness", "Color", "Enabled", "Shadows" }
	},
	PointLight = { Superclass = "Light", Properties = { "Range" } },
	SpotLight = {
		Superclass = "Light",
		Properties = { "Angle", "Face", "Range" }
	},
	SurfaceLight = {
		Superclass = "Light",
		Properties = { "Angle", "Face", "Range" }
	},
	LocalizationTable = {
		Superclass = "Instance",
		Properties = { "SourceLocaleId" }
	},
	LodDataEntity = { Superclass = "Instance", Properties = {} },
	LuaSettings = { Superclass = "Instance", Properties = {} },
	LuaSourceContainer = { Superclass = "Instance", Properties = {} },
	BaseScript = {
		Superclass = "LuaSourceContainer",
		Properties = { "Disabled" }
	},
	CoreScript = { Superclass = "BaseScript", Properties = {} },
	Script = { Superclass = "BaseScript", Properties = {} },
	LocalScript = { Superclass = "Script", Properties = {} },
	ModuleScript = { Superclass = "LuaSourceContainer", Properties = {} },
	MaterialVariant = {
		Superclass = "Instance",
		Properties = {
			"BaseMaterial", "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap",
			"StudsPerTile"
		}
	},
	MemStorageConnection = { Superclass = "Instance", Properties = {} },
	MemoryStoreQueue = { Superclass = "Instance", Properties = {} },
	MemoryStoreSortedMap = { Superclass = "Instance", Properties = {} },
	Message = { Superclass = "Instance", Properties = { "Text" } },
	Hint = { Superclass = "Message", Properties = {} },
	MessageBusConnection = { Superclass = "Instance", Properties = {} },
	MetaBreakpoint = { Superclass = "Instance", Properties = {} },
	MetaBreakpointContext = { Superclass = "Instance", Properties = {} },
	Mouse = {
		Superclass = "Instance",
		Properties = {
			"Hit", "Icon", "Origin", "Target", "TargetFilter", "TargetSurface", "UnitRay",
			"ViewSizeX", "ViewSizeY", "X", "Y"
		}
	},
	PlayerMouse = { Superclass = "Mouse", Properties = {} },
	PluginMouse = { Superclass = "Mouse", Properties = {} },
	MultipleDocumentInterfaceInstance = { Superclass = "Instance", Properties = {} },
	NetworkMarker = { Superclass = "Instance", Properties = {} },
	NetworkPeer = { Superclass = "Instance", Properties = {} },
	NetworkReplicator = { Superclass = "Instance", Properties = {} },
	ClientReplicator = { Superclass = "NetworkReplicator", Properties = {} },
	ServerReplicator = { Superclass = "NetworkReplicator", Properties = {} },
	NoCollisionConstraint = {
		Superclass = "Instance",
		Properties = { "Enabled", "Part0", "Part1" }
	},
	PVInstance = { Superclass = "Instance", Properties = {} },
	BasePart = {
		Superclass = "PVInstance",
		Properties = {
			"Anchored", "AssemblyAngularVelocity", "AssemblyCenterOfMass",
			"AssemblyLinearVelocity", "AssemblyMass", "AssemblyRootPart", "BackSurface",
			"BottomSurface", "BrickColor", "CFrame", "CanCollide", "CanQuery", "CanTouch",
			"CastShadow", "CenterOfMass", "CollisionGroupId", "Color",
			"CustomPhysicalProperties", "FrontSurface", "LeftSurface", "Locked", "Mass",
			"Massless", "Material", "Orientation", "PivotOffset", "Position",
			"Reflectance", "ResizeIncrement", "ResizeableFaces", "RightSurface",
			"RootPriority", "Rotation", "Size", "TopSurface", "Transparency"
		}
	},
	CornerWedgePart = { Superclass = "BasePart", Properties = {} },
	FormFactorPart = { Superclass = "BasePart", Properties = {} },
	Part = { Superclass = "FormFactorPart", Properties = { "Shape" } },
	FlagStand = { Superclass = "Part", Properties = { "TeamColor" } },
	Platform = { Superclass = "Part", Properties = {} },
	Seat = {
		Superclass = "Part",
		Properties = { "Disabled", "Occupant" }
	},
	SkateboardPlatform = {
		Superclass = "Part",
		Properties = {
			"Controller",
			"ControllingHumanoid",
			"Steer",
			"StickyWheels",
			"Throttle"
		}
	},
	SpawnLocation = {
		Superclass = "Part",
		Properties = {
			"AllowTeamChangeOnTouch",
			"Duration",
			"Enabled",
			"Neutral",
			"TeamColor"
		}
	},
	WedgePart = { Superclass = "FormFactorPart", Properties = {} },
	Terrain = {
		Superclass = "BasePart",
		Properties = {
			"MaxExtents", "WaterColor", "WaterReflectance", "WaterTransparency",
			"WaterWaveSize", "WaterWaveSpeed"
		}
	},
	TriangleMeshPart = {
		Superclass = "BasePart",
		Properties = { "CollisionFidelity" }
	},
	MeshPart = {
		Superclass = "TriangleMeshPart",
		Properties = {
			"DoubleSided",
			"MeshId",
			"MeshSize",
			"RenderFidelity",
			"TextureID"
		}
	},
	PartOperation = {
		Superclass = "TriangleMeshPart",
		Properties = {
			"RenderFidelity",
			"SmoothingAngle",
			"TriangleCount",
			"UsePartColor"
		}
	},
	NegateOperation = { Superclass = "PartOperation", Properties = {} },
	UnionOperation = { Superclass = "PartOperation", Properties = {} },
	TrussPart = { Superclass = "BasePart", Properties = { "Style" } },
	VehicleSeat = {
		Superclass = "BasePart",
		Properties = {
			"AreHingesDetected", "Disabled", "HeadsUpDisplay", "MaxSpeed", "Occupant",
			"Steer", "SteerFloat", "Throttle", "ThrottleFloat", "Torque", "TurnSpeed"
		}
	},
	Model = {
		Superclass = "PVInstance",
		Properties = { "LevelOfDetail", "PrimaryPart", "WorldPivot" }
	},
	Actor = { Superclass = "Model", Properties = {} },
	Status = { Superclass = "Model", Properties = {} },
	WorldRoot = { Superclass = "Model", Properties = {} },
	WorldModel = { Superclass = "WorldRoot", Properties = {} },
	PackageLink = {
		Superclass = "Instance",
		Properties = { "PackageId", "Status", "VersionNumber" }
	},
	Pages = { Superclass = "Instance", Properties = { "IsFinished" } },
	CatalogPages = { Superclass = "Pages", Properties = {} },
	DataStoreKeyPages = { Superclass = "Pages", Properties = {} },
	DataStoreListingPages = { Superclass = "Pages", Properties = {} },
	DataStorePages = { Superclass = "Pages", Properties = {} },
	DataStoreVersionPages = { Superclass = "Pages", Properties = {} },
	FriendPages = { Superclass = "Pages", Properties = {} },
	InventoryPages = { Superclass = "Pages", Properties = {} },
	EmotesPages = { Superclass = "InventoryPages", Properties = {} },
	OutfitPages = { Superclass = "Pages", Properties = {} },
	StandardPages = { Superclass = "Pages", Properties = {} },
	PartOperationAsset = { Superclass = "Instance", Properties = {} },
	ParticleEmitter = {
		Superclass = "Instance",
		Properties = {
			"Acceleration", "Brightness", "Color", "Drag", "EmissionDirection", "Enabled",
			"Lifetime", "LightEmission", "LightInfluence", "LockedToPart", "Orientation",
			"Rate", "RotSpeed", "Rotation", "Shape", "ShapeInOut", "ShapePartial",
			"ShapeStyle", "Size", "Speed", "SpreadAngle", "Squash", "Texture", "TimeScale",
			"Transparency", "VelocityInheritance", "ZOffset"
		}
	},
	Path = { Superclass = "Instance", Properties = { "Status" } },
	PathfindingLink = {
		Superclass = "Instance",
		Properties = { "Attachment0", "Attachment1", "IsBidirectional" }
	},
	PathfindingModifier = {
		Superclass = "Instance",
		Properties = { "ModifierId", "PassThrough" }
	},
	PausedState = { Superclass = "Instance", Properties = {} },
	PausedStateBreakpoint = { Superclass = "PausedState", Properties = {} },
	PausedStateException = { Superclass = "PausedState", Properties = {} },
	PhysicsSettings = {
		Superclass = "Instance",
		Properties = {
			"AllowSleep", "AreAnchorsShown", "AreAssembliesShown",
			"AreAwakePartsHighlighted", "AreBodyTypesShown", "AreContactIslandsShown",
			"AreContactPointsShown", "AreJointCoordinatesShown", "AreMechanismsShown",
			"AreModelCoordsShown", "AreOwnersShown", "ArePartCoordsShown",
			"AreRegionsShown", "AreTerrainReplicationRegionsShown", "AreTimestepsShown",
			"AreUnalignedPartsShown", "AreWorldCoordsShown", "DisableCSGv2",
			"IsInterpolationThrottleShown", "IsReceiveAgeShown", "IsTreeShown",
			"PhysicsEnvironmentalThrottle", "ShowDecompositionGeometry",
			"ThrottleAdjustTime", "UseCSGv2"
		}
	},
	Player = {
		Superclass = "Instance",
		Properties = {
			"AccountAge", "AutoJumpEnabled", "CameraMaxZoomDistance",
			"CameraMinZoomDistance", "CameraMode", "CanLoadCharacterAppearance",
			"Character", "CharacterAppearanceId", "DevCameraOcclusionMode",
			"DevComputerCameraMode", "DevComputerMovementMode", "DevEnableMouseLock",
			"DevTouchCameraMode", "DevTouchMovementMode", "DisplayName", "FollowUserId",
			"GameplayPaused", "HealthDisplayDistance", "MembershipType",
			"NameDisplayDistance", "Neutral", "ReplicationFocus", "RespawnLocation",
			"Team", "TeamColor", "UserId"
		}
	},
	PlayerScripts = { Superclass = "Instance", Properties = {} },
	Plugin = {
		Superclass = "Instance",
		Properties = { "CollisionEnabled", "GridSize" }
	},
	PluginAction = {
		Superclass = "Instance",
		Properties = { "ActionId", "AllowBinding", "StatusTip", "Text" }
	},
	PluginDragEvent = {
		Superclass = "Instance",
		Properties = { "Data", "MimeType", "Position", "Sender" }
	},
	PluginManager = { Superclass = "Instance", Properties = {} },
	PluginManagerInterface = { Superclass = "Instance", Properties = {} },
	PluginMenu = {
		Superclass = "Instance",
		Properties = { "Icon", "Title" }
	},
	PluginToolbar = { Superclass = "Instance", Properties = {} },
	PluginToolbarButton = {
		Superclass = "Instance",
		Properties = { "ClickableWhenViewportHidden", "Enabled", "Icon" }
	},
	PoseBase = {
		Superclass = "Instance",
		Properties = { "EasingDirection", "EasingStyle", "Weight" }
	},
	NumberPose = { Superclass = "PoseBase", Properties = { "Value" } },
	Pose = { Superclass = "PoseBase", Properties = { "CFrame" } },
	PostEffect = { Superclass = "Instance", Properties = { "Enabled" } },
	BloomEffect = {
		Superclass = "PostEffect",
		Properties = { "Intensity", "Size", "Threshold" }
	},
	BlurEffect = { Superclass = "PostEffect", Properties = { "Size" } },
	ColorCorrectionEffect = {
		Superclass = "PostEffect",
		Properties = { "Brightness", "Contrast", "Saturation", "TintColor" }
	},
	DepthOfFieldEffect = {
		Superclass = "PostEffect",
		Properties = {
			"FarIntensity",
			"FocusDistance",
			"InFocusRadius",
			"NearIntensity"
		}
	},
	SunRaysEffect = {
		Superclass = "PostEffect",
		Properties = { "Intensity", "Spread" }
	},
	ProximityPrompt = {
		Superclass = "Instance",
		Properties = {
			"ActionText", "AutoLocalize", "ClickablePrompt", "Enabled", "Exclusivity",
			"GamepadKeyCode", "HoldDuration", "KeyboardKeyCode", "MaxActivationDistance",
			"ObjectText", "RequiresLineOfSight", "RootLocalizationTable", "Style",
			"UIOffset"
		}
	},
	ReflectionMetadata = { Superclass = "Instance", Properties = {} },
	ReflectionMetadataCallbacks = { Superclass = "Instance", Properties = {} },
	ReflectionMetadataClasses = { Superclass = "Instance", Properties = {} },
	ReflectionMetadataEnums = { Superclass = "Instance", Properties = {} },
	ReflectionMetadataEvents = { Superclass = "Instance", Properties = {} },
	ReflectionMetadataFunctions = { Superclass = "Instance", Properties = {} },
	ReflectionMetadataItem = {
		Superclass = "Instance",
		Properties = {
			"Browsable", "ClassCategory", "ClientOnly", "Constraint", "Deprecated",
			"EditingDisabled", "EditorType", "FFlag", "IsBackend", "PropertyOrder",
			"ScriptContext", "ServerOnly", "UIMaximum", "UIMinimum", "UINumTicks"
		}
	},
	ReflectionMetadataClass = {
		Superclass = "ReflectionMetadataItem",
		Properties = {
			"ExplorerImageIndex",
			"ExplorerOrder",
			"Insertable",
			"PreferredParent"
		}
	},
	ReflectionMetadataEnum = { Superclass = "ReflectionMetadataItem", Properties = {} },
	ReflectionMetadataEnumItem = { Superclass = "ReflectionMetadataItem", Properties = {} },
	ReflectionMetadataMember = { Superclass = "ReflectionMetadataItem", Properties = {} },
	ReflectionMetadataProperties = { Superclass = "Instance", Properties = {} },
	ReflectionMetadataYieldFunctions = { Superclass = "Instance", Properties = {} },
	RemoteEvent = { Superclass = "Instance", Properties = {} },
	RemoteFunction = { Superclass = "Instance", Properties = {} },
	RenderingTest = {
		Superclass = "Instance",
		Properties = {
			"CFrame", "ComparisonDiffThreshold", "ComparisonMethod",
			"ComparisonPsnrThreshold", "Description", "FieldOfView", "Orientation",
			"Position", "QualityLevel", "ShouldSkip", "Ticket"
		}
	},
	RotationCurve = { Superclass = "Instance", Properties = { "Length" } },
	ScriptDebugger = {
		Superclass = "Instance",
		Properties = { "CurrentLine", "IsDebugging", "IsPaused", "Script" }
	},
	ServiceProvider = { Superclass = "Instance", Properties = {} },
	DataModel = {
		Superclass = "ServiceProvider",
		Properties = {
			"CreatorId", "CreatorType", "GameId", "Genre", "JobId", "PlaceId",
			"PlaceVersion", "PrivateServerId", "PrivateServerOwnerId", "Workspace"
		}
	},
	GenericSettings = { Superclass = "ServiceProvider", Properties = {} },
	AnalysticsSettings = { Superclass = "GenericSettings", Properties = {} },
	GlobalSettings = { Superclass = "GenericSettings", Properties = {} },
	UserSettings = { Superclass = "GenericSettings", Properties = {} },
	Sky = {
		Superclass = "Instance",
		Properties = {
			"CelestialBodiesShown", "MoonAngularSize", "MoonTextureId", "SkyboxBk",
			"SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp", "StarCount",
			"SunAngularSize", "SunTextureId"
		}
	},
	Smoke = {
		Superclass = "Instance",
		Properties = {
			"Color",
			"Enabled",
			"Opacity",
			"RiseVelocity",
			"Size"
		}
	},
	Sound = {
		Superclass = "Instance",
		Properties = {
			"ChannelCount", "IsLoaded", "IsPaused", "IsPlaying", "Looped", "PlayOnRemove",
			"PlaybackLoudness", "PlaybackSpeed", "Playing", "RollOffMaxDistance",
			"RollOffMinDistance", "RollOffMode", "SoundGroup", "SoundId", "TimeLength",
			"TimePosition", "Volume"
		}
	},
	SoundEffect = {
		Superclass = "Instance",
		Properties = { "Enabled", "Priority" }
	},
	ChorusSoundEffect = {
		Superclass = "SoundEffect",
		Properties = { "Depth", "Mix", "Rate" }
	},
	CompressorSoundEffect = {
		Superclass = "SoundEffect",
		Properties = {
			"Attack", "GainMakeup", "Ratio", "Release", "SideChain", "Threshold"
		}
	},
	CustomDspSoundEffect = { Superclass = "SoundEffect", Properties = {} },
	ChannelSelectorSoundEffect = {
		Superclass = "CustomDspSoundEffect",
		Properties = { "Channel" }
	},
	DistortionSoundEffect = { Superclass = "SoundEffect", Properties = { "Level" } },
	EchoSoundEffect = {
		Superclass = "SoundEffect",
		Properties = { "Delay", "DryLevel", "Feedback", "WetLevel" }
	},
	EqualizerSoundEffect = {
		Superclass = "SoundEffect",
		Properties = { "HighGain", "LowGain", "MidGain" }
	},
	FlangeSoundEffect = {
		Superclass = "SoundEffect",
		Properties = { "Depth", "Mix", "Rate" }
	},
	PitchShiftSoundEffect = { Superclass = "SoundEffect", Properties = { "Octave" } },
	ReverbSoundEffect = {
		Superclass = "SoundEffect",
		Properties = {
			"DecayTime",
			"Density",
			"Diffusion",
			"DryLevel",
			"WetLevel"
		}
	},
	TremoloSoundEffect = {
		Superclass = "SoundEffect",
		Properties = { "Depth", "Duty", "Frequency" }
	},
	SoundGroup = { Superclass = "Instance", Properties = { "Volume" } },
	Sparkles = {
		Superclass = "Instance",
		Properties = { "Enabled", "SparkleColor" }
	},
	Speaker = {
		Superclass = "Instance",
		Properties = {
			"ChannelCount", "PlaybackLoudness", "RollOffMaxDistance", "RollOffMinDistance",
			"RollOffMode", "SoundGroup", "Volume"
		}
	},
	StackFrame = { Superclass = "Instance", Properties = {} },
	StandalonePluginScripts = { Superclass = "Instance", Properties = {} },
	StarterGear = { Superclass = "Instance", Properties = {} },
	StarterPlayerScripts = { Superclass = "Instance", Properties = {} },
	StarterCharacterScripts = { Superclass = "StarterPlayerScripts", Properties = {} },
	StatsItem = { Superclass = "Instance", Properties = {} },
	RunningAverageItemDouble = { Superclass = "StatsItem", Properties = {} },
	RunningAverageItemInt = { Superclass = "StatsItem", Properties = {} },
	RunningAverageTimeIntervalItem = { Superclass = "StatsItem", Properties = {} },
	TotalCountTimeIntervalItem = { Superclass = "StatsItem", Properties = {} },
	StudioTheme = { Superclass = "Instance", Properties = {} },
	SurfaceAppearance = {
		Superclass = "Instance",
		Properties = {
			"AlphaMode",
			"ColorMap",
			"MetalnessMap",
			"NormalMap",
			"RoughnessMap"
		}
	},
	Team = {
		Superclass = "Instance",
		Properties = { "AutoAssignable", "TeamColor" }
	},
	TeleportAsyncResult = {
		Superclass = "Instance",
		Properties = { "PrivateServerId", "ReservedServerAccessCode" }
	},
	TeleportOptions = {
		Superclass = "Instance",
		Properties = {
			"ReservedServerAccessCode",
			"ServerInstanceId",
			"ShouldReserveServer"
		}
	},
	TerrainRegion = { Superclass = "Instance", Properties = { "SizeInCells" } },
	TextChannel = { Superclass = "Instance", Properties = {} },
	TextFilterResult = { Superclass = "Instance", Properties = {} },
	TextSource = {
		Superclass = "Instance",
		Properties = { "CanSend", "UserId" }
	},
	ThreadState = { Superclass = "Instance", Properties = {} },
	TouchTransmitter = { Superclass = "Instance", Properties = {} },
	Trail = {
		Superclass = "Instance",
		Properties = {
			"Attachment0", "Attachment1", "Brightness", "Color", "Enabled", "FaceCamera",
			"Lifetime", "LightEmission", "LightInfluence", "MaxLength", "MinLength",
			"Texture", "TextureLength", "TextureMode", "Transparency", "WidthScale"
		}
	},
	Translator = { Superclass = "Instance", Properties = { "LocaleId" } },
	TweenBase = {
		Superclass = "Instance",
		Properties = { "PlaybackState" }
	},
	Tween = {
		Superclass = "TweenBase",
		Properties = { "Instance", "TweenInfo" }
	},
	UIBase = { Superclass = "Instance", Properties = {} },
	UIComponent = { Superclass = "UIBase", Properties = {} },
	UIConstraint = { Superclass = "UIComponent", Properties = {} },
	UIAspectRatioConstraint = {
		Superclass = "UIConstraint",
		Properties = { "AspectRatio", "AspectType", "DominantAxis" }
	},
	UISizeConstraint = {
		Superclass = "UIConstraint",
		Properties = { "MaxSize", "MinSize" }
	},
	UITextSizeConstraint = {
		Superclass = "UIConstraint",
		Properties = { "MaxTextSize", "MinTextSize" }
	},
	UICorner = {
		Superclass = "UIComponent",
		Properties = { "CornerRadius" }
	},
	UIGradient = {
		Superclass = "UIComponent",
		Properties = {
			"Color",
			"Enabled",
			"Offset",
			"Rotation",
			"Transparency"
		}
	},
	UILayout = { Superclass = "UIComponent", Properties = {} },
	UIGridStyleLayout = {
		Superclass = "UILayout",
		Properties = {
			"AbsoluteContentSize",
			"FillDirection",
			"HorizontalAlignment",
			"SortOrder",
			"VerticalAlignment"
		}
	},
	UIGridLayout = {
		Superclass = "UIGridStyleLayout",
		Properties = {
			"AbsoluteCellCount", "AbsoluteCellSize", "CellPadding", "CellSize",
			"FillDirectionMaxCells", "StartCorner"
		}
	},
	UIListLayout = {
		Superclass = "UIGridStyleLayout",
		Properties = { "Padding" }
	},
	UIPageLayout = {
		Superclass = "UIGridStyleLayout",
		Properties = {
			"Animated", "Circular", "CurrentPage", "EasingDirection", "EasingStyle",
			"GamepadInputEnabled", "Padding", "ScrollWheelInputEnabled",
			"TouchInputEnabled", "TweenTime"
		}
	},
	UITableLayout = {
		Superclass = "UIGridStyleLayout",
		Properties = {
			"FillEmptySpaceColumns",
			"FillEmptySpaceRows",
			"MajorAxis",
			"Padding"
		}
	},
	UIPadding = {
		Superclass = "UIComponent",
		Properties = {
			"PaddingBottom",
			"PaddingLeft",
			"PaddingRight",
			"PaddingTop"
		}
	},
	UIScale = { Superclass = "UIComponent", Properties = { "Scale" } },
	UIStroke = {
		Superclass = "UIComponent",
		Properties = {
			"ApplyStrokeMode", "Color", "Enabled", "LineJoinMode", "Thickness",
			"Transparency"
		}
	},
	UserGameSettings = {
		Superclass = "Instance",
		Properties = {
			"AllTutorialsDisabled", "CameraMode", "ChatVisible",
			"ComputerCameraMovementMode", "ComputerMovementMode", "ControlMode",
			"Fullscreen", "GamepadCameraSensitivity", "GraphicsQualityLevel",
			"HasEverUsedVR", "MasterVolume", "MouseSensitivity", "OnboardingsCompleted",
			"RCCProfilerRecordFrameRate", "RCCProfilerRecordTimeFrame", "RotationType",
			"SavedQualityLevel", "TouchCameraMovementMode", "TouchMovementMode",
			"UsedCoreGuiIsVisibleToggle", "UsedCustomGuiIsVisibleToggle",
			"UsedHideHudShortcut", "VREnabled", "VRRotationIntensity"
		}
	},
	ValueBase = { Superclass = "Instance", Properties = {} },
	BinaryStringValue = { Superclass = "ValueBase", Properties = {} },
	BoolValue = { Superclass = "ValueBase", Properties = { "Value" } },
	BrickColorValue = { Superclass = "ValueBase", Properties = { "Value" } },
	CFrameValue = { Superclass = "ValueBase", Properties = { "Value" } },
	Color3Value = { Superclass = "ValueBase", Properties = { "Value" } },
	DoubleConstrainedValue = {
		Superclass = "ValueBase",
		Properties = { "MaxValue", "MinValue", "Value" }
	},
	IntConstrainedValue = {
		Superclass = "ValueBase",
		Properties = { "MaxValue", "MinValue", "Value" }
	},
	IntValue = { Superclass = "ValueBase", Properties = { "Value" } },
	NumberValue = { Superclass = "ValueBase", Properties = { "Value" } },
	ObjectValue = { Superclass = "ValueBase", Properties = { "Value" } },
	RayValue = { Superclass = "ValueBase", Properties = { "Value" } },
	StringValue = { Superclass = "ValueBase", Properties = { "Value" } },
	Vector3Value = { Superclass = "ValueBase", Properties = { "Value" } },
	Vector3Curve = { Superclass = "Instance", Properties = {} },
	VoiceChannel = { Superclass = "Instance", Properties = {} },
	VoiceSource = { Superclass = "Instance", Properties = { "UserId" } },
	WeldConstraint = {
		Superclass = "Instance",
		Properties = { "Active", "Enabled", "Part0", "Part1" }
	}
}