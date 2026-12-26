-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local function typeError(Str, Str1, PresentationOriginAttribute)
	error(`Snapshot3D: SnapshotHeader.{Str} must be a {Str1}, got {typeof(PresentationOriginAttribute)}`)
end

local function isFinite(Value: number): boolean --[[ Line: 42 | Recovered 3 calls inlined by the compiler ]]
	return Value == Value and math.abs(Value) ~= math.huge
end

local function isFiniteCFrame(CF): boolean
	for _, Value in { CF:GetComponents() } do
		if Value ~= Value or math.abs(Value) == math.huge then
			return false
		end
	end
	return true
end

local function finiteError(Str, PresentationOriginAttribute)
	error(`Snapshot3D: SnapshotHeader.{Str} must be finite, got {PresentationOriginAttribute}`)
end

return {
	HEADER_NAME = "SnapshotHeader",
	isHeader = function(Configuration)
		return Configuration.Name == "SnapshotHeader" and Configuration:IsA("Configuration")
	end,
	read = function(Object)
		-- upvalues: typeError (copy), finiteError (copy), isFiniteCFrame (copy), isFinite (copy)
		local PresentationOriginAttribute = Object:GetAttribute("PresentationOrigin")
		
		if typeof(PresentationOriginAttribute) ~= "Vector3" then
			return typeError("PresentationOrigin", "Vector3", PresentationOriginAttribute)
		end
		local X: number = PresentationOriginAttribute.X
		
		if isFinite(X) then
			local Y: number = PresentationOriginAttribute.Y
			
			if isFinite(Y) then
				local Z: number = PresentationOriginAttribute.Z
				
				if isFinite(Z) then
					local SelectionCameraCFrameAttribute = Object:GetAttribute("SelectionCameraCFrame")
					
					if typeof(SelectionCameraCFrameAttribute) ~= "CFrame" then
						return typeError("SelectionCameraCFrame", "CFrame", SelectionCameraCFrameAttribute)
					end
					if not isFiniteCFrame(SelectionCameraCFrameAttribute) then
						return finiteError("SelectionCameraCFrame", SelectionCameraCFrameAttribute)
					end
					local SelectionFovDegAttribute: number = Object:GetAttribute("SelectionFovDeg")
					
					if typeof(SelectionFovDegAttribute) ~= "number" then
						return typeError("SelectionFovDeg", "number", SelectionFovDegAttribute)
					end
					if not (SelectionFovDegAttribute >= 1 and SelectionFovDegAttribute <= 120) then
						error(`Snapshot3D: SnapshotHeader.SelectionFovDeg must be between {1} and {120}, got {SelectionFovDegAttribute}`)
					end
					return {
						presentationOrigin = PresentationOriginAttribute,
						cameraCFrame = SelectionCameraCFrameAttribute,
						fieldOfView = SelectionFovDegAttribute
					}
				end
			end
		end
		return finiteError("PresentationOrigin", PresentationOriginAttribute)
	end
}