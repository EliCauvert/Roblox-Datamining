-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local ReactModule = require(Parent.React)
local AvatarModelPrefetchModule = require(EditProfileBackground.Common.AvatarModelPrefetch)
local AvatarSceneModule = require(EditProfileBackground.Common.AvatarScene)
local StandInAvatarModule = require(EditProfileBackground.Common.StandInAvatar)
local UseStandInSwapModule = require(script.Parent.useStandInSwap)
local FFlagProfileAvatarStandInBodyShape = require(Parent.SharedFlags).FFlagProfileAvatarStandInBodyShape

local function getStandInClone(p1)
	-- upvalues: FFlagProfileAvatarStandInBodyShape (copy), StandInAvatarModule (copy), AvatarModelPrefetchModule (copy)
	if FFlagProfileAvatarStandInBodyShape and p1 ~= nil then
		return AvatarModelPrefetchModule.getBodyShapeStandIn(p1):andThen(function(Result)
			return if Result then Result:Clone() else nil
		end)
	else
		return StandInAvatarModule.get()
	end
end

local function StandInScene(p1)
	-- upvalues: ReactModule (copy), FFlagProfileAvatarStandInBodyShape (copy), StandInAvatarModule (copy), AvatarModelPrefetchModule (copy), AvatarSceneModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseRefResult2 (copy), p1 (copy), FFlagProfileAvatarStandInBodyShape (upval), StandInAvatarModule (upval), AvatarModelPrefetchModule (upval), UseRefResult1 (copy), AvatarSceneModule (upval)
		if UseRefResult.current and UseRefResult2.current then
			UseRefResult.current.CurrentCamera = UseRefResult2.current
		end
		local Flag = false
		local Object = nil
		local BodyShapeUserId = p1.bodyShapeUserId;
		(if FFlagProfileAvatarStandInBodyShape and BodyShapeUserId ~= nil then AvatarModelPrefetchModule.getBodyShapeStandIn(BodyShapeUserId):andThen(function(Result)
			return if Result then Result:Clone() else nil
		end) else StandInAvatarModule.get()):andThen(function(Result)
			-- upvalues: p1 (upval), Flag (ref), UseRefResult1 (upval), Object (ref), AvatarSceneModule (upval), UseRefResult2 (upval)
			if Result ~= nil then
				if Flag or UseRefResult1.current == nil then
					Result:Destroy()
					
					return
				end
				Object = Result
				Result.Parent = UseRefResult1.current
				AvatarSceneModule.place(Result, UseRefResult2.current, p1.cameraDistanceScale)
				
				if p1.shouldAnimate then
					AvatarSceneModule.playIdle(Result)
				end
				if p1.onPlaced then
					p1.onPlaced()
				end
			elseif p1.onMissing then
				p1.onMissing()
			end
		end):catch(function()
			-- upvalues: p1 (upval)
			if p1.onMissing then
				p1.onMissing()
			end
		end)
		
		return function()
			-- upvalues: Flag (ref), Object (ref)
			Flag = true
			
			if Object then
				Object:Destroy()
			end
		end
	end, {
		p1.bodyShapeUserId,
		p1.cameraDistanceScale,
		p1.shouldAnimate
	})
	
	return ReactModule.createElement("ViewportFrame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ref = UseRefResult,
		ImageTransparency = p1.transparency,
		Ambient = p1.ambient,
		LightColor = p1.lightColor
	}, {
		WorldModel = ReactModule.createElement("WorldModel", { ref = UseRefResult1 }),
		Camera = ReactModule.createElement("Camera", {
			CameraType = Enum.CameraType.Scriptable,
			CFrame = p1.cameraCFrame,
			ref = UseRefResult2
		})
	})
end

return function(p1)
	-- upvalues: FFlagProfileAvatarStandInBodyShape (copy), UseStandInSwapModule (copy), ReactModule (copy), StandInScene (copy)
	local UserId = if FFlagProfileAvatarStandInBodyShape then p1.userId else nil
	local UseStandInSwapModuleResult = if FFlagProfileAvatarStandInBodyShape then UseStandInSwapModule({
		userId = UserId,
		transparency = p1.transparency,
		isReducedMotion = p1.isReducedMotion,
		runService = p1.runService
	}) else nil
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Generic = ReactModule.createElement(StandInScene, {
			transparency = if FFlagProfileAvatarStandInBodyShape then UseStandInSwapModuleResult.genericTransparency else p1.transparency,
			cameraCFrame = p1.cameraCFrame,
			ambient = p1.ambient,
			lightColor = p1.lightColor,
			cameraDistanceScale = p1.cameraDistanceScale,
			shouldAnimate = p1.shouldAnimate
		}),
		BodyShape = if FFlagProfileAvatarStandInBodyShape and UserId then ReactModule.createElement(StandInScene, {
			transparency = UseStandInSwapModuleResult.bodyShapeTransparency,
			cameraCFrame = p1.cameraCFrame,
			ambient = p1.ambient,
			lightColor = p1.lightColor,
			cameraDistanceScale = p1.cameraDistanceScale,
			shouldAnimate = p1.shouldAnimate,
			bodyShapeUserId = UserId,
			onPlaced = UseStandInSwapModuleResult.onBodyShapePlaced,
			onMissing = UseStandInSwapModuleResult.onBodyShapeMissing
		}) else nil
	})
end