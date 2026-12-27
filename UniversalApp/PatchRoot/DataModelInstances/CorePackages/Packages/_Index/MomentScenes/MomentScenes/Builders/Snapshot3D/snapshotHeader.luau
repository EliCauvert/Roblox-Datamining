local function typeError(p1, p2, PresentationOriginAttribute)
	error(`Snapshot3D: SnapshotHeader.{p1} must be a {p2}, got {typeof(PresentationOriginAttribute)}`)
end

local function _(Value: number): boolean
	return Value == Value and math.abs(Value) ~= 1e999
end

local function isFiniteCFrame(CF): boolean
	for _, value in { CF:GetComponents() } do
		if value ~= value or math.abs(value) == 1e999 then
			return false
		end
	end
	return true
end

local function finiteError(p1, PresentationOriginAttribute)
	error(`Snapshot3D: SnapshotHeader.{p1} must be finite, got {PresentationOriginAttribute}`)
end

return {
	HEADER_NAME = "SnapshotHeader",
	isHeader = function(Configuration)
		return Configuration.Name == "SnapshotHeader" and Configuration:IsA("Configuration")
	end,
	read = function(Object)
		-- upvalues: typeError (copy), finiteError (copy), isFiniteCFrame (copy)
		local PresentationOriginAttribute = Object:GetAttribute("PresentationOrigin")
		
		if typeof(PresentationOriginAttribute) ~= "Vector3" then
			return typeError("PresentationOrigin", "Vector3", PresentationOriginAttribute)
		end
		local X: number = PresentationOriginAttribute.X
		
		if X == X and math.abs(X) ~= 1e999 then
			local Y: number = PresentationOriginAttribute.Y
			
			if Y == Y and math.abs(Y) ~= 1e999 then
				local Z: number = PresentationOriginAttribute.Z
				
				if Z == Z and math.abs(Z) ~= 1e999 then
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
					if SelectionFovDegAttribute < 1 or SelectionFovDegAttribute > 120 then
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