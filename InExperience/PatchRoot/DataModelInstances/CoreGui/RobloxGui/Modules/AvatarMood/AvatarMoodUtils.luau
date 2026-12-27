return {
	isAnimation = function(Animation)
		return Animation ~= nil and Animation:IsA("Animation")
	end,
	connectHumanoidAdded = function(p1, Callback)
		return p1.ChildAdded:Connect(function(Child: Humanoid)
			-- upvalues: Callback (copy)
			if Child:IsA("Humanoid") then
				Callback(Child)
			end
		end)
	end
}