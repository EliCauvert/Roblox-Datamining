-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

return {
	translationExceedsThreshold = function(Object, p1)
		local Position = Object:FindFirstChild("Position")
		
		if not Position or not Position:IsA("Vector3Curve") then
			return false, 0
		end
		local _Vector3 = Vector3.new(unpack(Position:GetValueAtTime(0)))
		local Times = {}
		
		for _, ChildName in { "X", "Y", "Z" } do
			local Child = Position:FindFirstChild(ChildName)
			
			if Child and Child:IsA("FloatCurve") then
				for _, Key in Child:GetKeys() do
					table.insert(Times, Key.Time)
				end
			end
		end
		local A = 0
		
		for _, Time in Times do
			local Distance = (Vector3.new(unpack(Position:GetValueAtTime(Time))) - _Vector3).Magnitude
			
			if A < Distance then
				A = Distance
			end
		end
		return p1 < A, A
	end
}