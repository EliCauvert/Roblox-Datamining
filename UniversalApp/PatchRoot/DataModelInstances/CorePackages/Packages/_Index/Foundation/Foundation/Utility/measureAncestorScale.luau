return function(Parent): number
	local ScaledScale = 1
	local Parent1 = Parent
	while Parent1 ~= nil do
		local UIScale = Parent1:FindFirstChildOfClass("UIScale")
		
		if UIScale ~= nil and UIScale:IsA("UIScale") then
			ScaledScale *= UIScale.Scale
		end
		Parent1 = Parent1.Parent
	end
	return if ScaledScale > 0 then ScaledScale else 1
end