local function snapshot(Object)
	local CanvasPositions = {}
	
	for _, ScrollingFrame in Object:GetDescendants() do
		if ScrollingFrame:IsA("ScrollingFrame") then
			CanvasPositions[ScrollingFrame] = ScrollingFrame.CanvasPosition
		end
	end
	return CanvasPositions
end

local function neverSpecial(_): boolean
	return false
end

return function(p1, p2)
	-- upvalues: neverSpecial (copy), snapshot (copy)
	local Callback = p2 or neverSpecial
	local SnapshotResult = snapshot(p1)
	
	return function()
		-- upvalues: snapshot (upval), p1 (copy), SnapshotResult (ref), Callback (copy)
		local SnapshotResult1 = snapshot(p1)
		local Flag = false
		local Flag1 = false
		
		for i, value in SnapshotResult1 do
			local SnapshotResultEntry = SnapshotResult[i]
			
			if SnapshotResultEntry ~= nil and SnapshotResultEntry ~= value then
				Flag = true
				
				if Callback(i) then
					Flag1 = true
				end
			end
		end
		SnapshotResult = SnapshotResult1
		
		return Flag, Flag1
	end
end