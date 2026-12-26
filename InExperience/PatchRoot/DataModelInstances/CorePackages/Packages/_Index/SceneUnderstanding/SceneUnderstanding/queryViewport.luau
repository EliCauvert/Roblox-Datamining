-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ViewportQueryOptionsModule = require(script:FindFirstAncestor("SceneUnderstanding").options.ViewportQueryOptions)

return function(Camera: Camera, Callback, p1)
	-- upvalues: ViewportQueryOptionsModule (copy)
	local NewViewportQueryOptions = ViewportQueryOptionsModule.new(p1)
	local Total = 0
	local A = 1
	local Total1 = 0
	local B = 0
	local Count = 1
	local Count1 = 0
	local MaxScreenDivisions: number = NewViewportQueryOptions.maxScreenDivisions
	local CeiledMaxScreenDivisionsDelta = math.ceil(MaxScreenDivisions / 2) - 1
	local List = {}
	
	for _ = 1, MaxScreenDivisions * MaxScreenDivisions do
		local _Vector2 = Vector2.new((Total + 0.5 + CeiledMaxScreenDivisionsDelta) * (Camera.ViewportSize.X / MaxScreenDivisions), (Total1 + 0.5 + CeiledMaxScreenDivisionsDelta) * (Camera.ViewportSize.Y / MaxScreenDivisions))
		local v1 = Camera:ScreenPointToRay(_Vector2.X, _Vector2.Y)
		local RaycastResult = workspace:Raycast(v1.Origin, v1.Direction * NewViewportQueryOptions.maxDistance, NewViewportQueryOptions.raycastParams)
		
		if RaycastResult and RaycastResult.Instance and not table.find(List, RaycastResult.Instance) and Callback(RaycastResult.Instance) then
			table.insert(List, RaycastResult.Instance)
			
			if NewViewportQueryOptions.limit <= #List then
				return List
			end
		end
		Total += A
		Total1 += B
		Count1 += 1
		
		if Count1 == Count then
			Count1 = 0
			local C: number = A
			A = -B
			B = C
			
			if B == 0 then
				Count += 1
			end
		end
	end
	return List
end