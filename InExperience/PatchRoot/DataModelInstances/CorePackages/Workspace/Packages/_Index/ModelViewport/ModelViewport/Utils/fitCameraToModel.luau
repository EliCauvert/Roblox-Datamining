-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CameraMathModule = require(script:FindFirstAncestor("ModelViewport").CameraMath)

return function(Model: Model, p1)
	-- upvalues: CameraMathModule (copy)
	local BoundingCFrame, BoundingSize = Model:GetBoundingBox()
	
	return CameraMathModule.fitCameraToBounds(BoundingCFrame, BoundingSize, p1)
end