local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local IsPluginSecurityModule = require(Foundation.Utility.isPluginSecurity)
local MotionModule = require(Parent.Motion)
local UseMotionFunction = MotionModule.useMotion
local UsePresenceFunction = MotionModule.usePresence
local UseSpinnerMotionStatesModule = require(script.Parent.useSpinnerMotionStates)
local FlagsModule = require(Foundation.Utility.Flags)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseRotationModule = require(Foundation.Utility.useRotation)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)

local function IconSpinner(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), IconSpinner (copy), UseRotationModule (copy), ImageModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(6, IconSpinner)
	local UseRotationModuleResult = UseRotationModule(2)
	local _ = CgResult[5]
	local CgResultEntry = CgResult[6]
	
	if CgResult[1] ~= p1.scale or CgResult[2] ~= p1.style or CgResult[3] ~= p1.testId or CgResult[4] ~= UseRotationModuleResult then
		local UIScale = ReactCompilerRuntimeModule.el("UIScale", { Scale = p1.scale }, nil, ReactCompilerRuntimeModule.PK)
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ImageModule, {
			Image = "icons/status/loading_large",
			tag = "position-center-center anchor-center-center size-full-full",
			imageStyle = p1.style,
			Rotation = UseRotationModuleResult,
			testId = p1.testId
		}, { UIScale = UIScale })
		local Style = p1.style
		local TestId = p1.testId
		CgResult[1] = p1.scale
		CgResult[2] = Style
		CgResult[3] = TestId
		CgResult[4] = UseRotationModuleResult
		CgResult[5] = UIScale
		CgResult[6] = CgResultEntry
	end
	return CgResultEntry
end

local list = {
	Path2DControlPoint.new(UDim2.fromScale(1, 0.5), UDim2.fromScale(0, 0.25), UDim2.fromScale(0, -0.25)),
	Path2DControlPoint.new(UDim2.fromScale(0.5, 0), UDim2.fromScale(0.25, 0), UDim2.fromScale(-0.25, 0)),
	Path2DControlPoint.new(UDim2.fromScale(0, 0.5), UDim2.fromScale(0, -0.33), UDim2.fromScale(0, 0.33)),
	Path2DControlPoint.new(UDim2.fromScale(0.5, 1), UDim2.fromScale(-0.25, 0), UDim2.fromScale(0.25, 0))
}
local list1 = {
	function(p1)
		return p1.Color3
	end,
	function(p1)
		return p1.Transparency
	end
}

local function Path2DSpinner(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), UseRotationModule (copy), list (copy), list1 (copy), IsPluginSecurityModule (copy), ViewModule (copy)
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(15)
	UseRefResult = ReactModule.useRef(nil)
	local UseRotationModuleResult = UseRotationModule(2)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (ref), list (upval)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current:SetControlPoints(list)
		end
	end, {})
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1.style then
		CResultEntry = p1.style.map(p1.style, list1[1])
		CResult[1] = p1.style
		CResult[2] = CResultEntry
	end
	local Transparency = nil
	if IsPluginSecurityModule() then
		local CResultEntry1 = CResult[4]
		
		if CResult[3] ~= p1.style then
			CResultEntry1 = p1.style.map(p1.style, list1[2])
			CResult[3] = p1.style
			CResult[4] = CResultEntry1
		end
		Transparency = CResultEntry1
	else
		Transparency = nil
	end
	local CResultEntry2 = CResult[8]
	
	if CResult[5] ~= p1.Thickness or CResult[6] ~= CResultEntry or CResult[7] ~= Transparency then
		CResultEntry2 = ReactCompilerRuntimeModule.jsx("Path2D", {
			Closed = false,
			ref = UseRefResult,
			Color3 = CResultEntry,
			Transparency = Transparency,
			Thickness = p1.Thickness
		})
		CResult[5] = p1.Thickness
		CResult[6] = CResultEntry
		CResult[7] = Transparency
		CResult[8] = CResultEntry2
	end
	local CResultEntry3 = CResult[10]
	
	if CResult[9] ~= p1.scale then
		CResultEntry3 = ReactCompilerRuntimeModule.el("UIScale", { Scale = p1.scale }, nil, ReactCompilerRuntimeModule.PK)
		CResult[9] = p1.scale
		CResult[10] = CResultEntry3
	end
	local CResultEntry31 = CResult[15]
	
	if CResult[11] ~= p1.testId or CResult[12] ~= UseRotationModuleResult or CResult[13] ~= CResultEntry2 or CResult[14] ~= CResultEntry3 then
		CResultEntry31 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "position-center-center anchor-center-center size-full",
			Rotation = UseRotationModuleResult,
			testId = p1.testId
		}, { Circle = CResultEntry2, UIScale = CResultEntry3 })
		CResult[11] = p1.testId
		CResult[12] = UseRotationModuleResult
		CResult[13] = CResultEntry2
		CResult[14] = CResultEntry3
		CResult[15] = CResultEntry31
	end
	return CResultEntry31
end

local config = { style = {} }
local list2 = {
	function(p1)
		return {
			Color3 = p1.style.Color3,
			Transparency = p1.style.Transparency + p1.transparency / 2
		}
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseSpinnerMotionStatesModule (copy), UseMotionFunction (copy), UsePresenceFunction (copy), ReactModule (copy), FlagsModule (copy), Path2DSpinner (copy), IconSpinner (copy), list2 (copy), ViewModule (copy)
	local UseSpinnerMotionStatesModuleResult = nil
	local Callback = nil
	local UsePresenceResult = nil
	local Transparency = nil
	local CResult = ReactCompilerRuntimeModule.c(15)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1 then
		CResultEntry = WithDefaultsModule(p1, config)
		CResult[1] = p1
		CResult[2] = CResultEntry
	end
	UseSpinnerMotionStatesModuleResult = UseSpinnerMotionStatesModule()
	local UseMotionResult, UseMotionResult2 = UseMotionFunction(UseSpinnerMotionStatesModuleResult.Default)
	Callback = UseMotionResult2
	UsePresenceResult = UsePresenceFunction()
	ReactModule.useEffect(function()
		-- upvalues: UsePresenceResult (ref), Callback (ref), UseSpinnerMotionStatesModuleResult (ref)
		if UsePresenceResult.isPresent then
			Callback(UseSpinnerMotionStatesModuleResult.Loading)
			
			return
		else
			Callback(UseSpinnerMotionStatesModuleResult.Default, { onAnimationComplete = UsePresenceResult.onExitComplete })
		end
	end, { UsePresenceResult.isPresent })
	local Size = CResultEntry.Size
	local Path2DSpinner1 = if FlagsModule.FoundationUsePath2DSpinner then Path2DSpinner else IconSpinner
	local Scale = UseMotionResult.scale
	local Style = CResultEntry.style
	local Transparency1 = UseMotionResult.transparency
	local CResultEntry1 = CResult[5]
	
	if CResult[3] ~= Style or CResult[4] ~= Transparency1 then
		Transparency = UseMotionResult.transparency
		local JoinBindingsResult = ReactModule.joinBindings({ style = CResultEntry.style, transparency = Transparency })
		CResultEntry1 = JoinBindingsResult.map(JoinBindingsResult, list2[1])
		CResult[3] = Style
		CResult[4] = Transparency1
		CResult[5] = CResultEntry1
	end
	local Offset = CResultEntry.Size.X.Offset
	local CResultEntry2 = CResult[7]
	
	if CResult[6] ~= Offset then
		Transparency = CResultEntry.Size
		CResultEntry2 = math.max(math.floor(Transparency.X.Offset / 8), 1)
		CResult[6] = Offset
		CResult[7] = CResultEntry2
	end
	local TestId = CResultEntry.testId
	local _ = CResult[14]
	local CResultEntry3 = CResult[15]
	
	if CResult[8] ~= Ref or CResult[9] ~= Transparency or CResult[10] ~= TestId or CResult[11] ~= Scale or CResult[12] ~= CResultEntry1 or CResult[13] ~= CResultEntry2 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(Path2DSpinner1, {
			scale = Scale,
			style = CResultEntry1,
			Thickness = CResultEntry2,
			testId = TestId
		})
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "position-center-center anchor-center-center",
			Size = Size,
			ref = Ref
		}, { Spinner = JsxResult })
		CResult[8] = Ref
		CResult[9] = Transparency
		CResult[10] = TestId
		CResult[11] = Scale
		CResult[12] = CResultEntry1
		CResult[13] = CResultEntry2
		CResult[14] = JsxResult
		CResult[15] = CResultEntry3
	end
	return CResultEntry3
end))