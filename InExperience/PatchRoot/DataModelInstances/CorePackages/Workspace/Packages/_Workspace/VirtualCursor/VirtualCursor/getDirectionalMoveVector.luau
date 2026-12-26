-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local function getDirectionForKeycode(KeyCode, Y)
	if KeyCode == Enum.KeyCode.ButtonUp then
		return Vector2.new(0, -Y)
	elseif KeyCode == Enum.KeyCode.ButtonDown then
		return Vector2.new(0, Y)
	elseif KeyCode == Enum.KeyCode.ButtonLeft then
		return Vector2.new(-Y, 0)
	elseif KeyCode == Enum.KeyCode.ButtonRight then
		return Vector2.new(Y, 0)
	else
		return Vector2.zero
	end
end

return function(List)
	-- upvalues: getDirectionForKeycode (copy)
	local ZeroVector = Vector2.zero
	
	for i, Value in List do
		ZeroVector += getDirectionForKeycode(i, Value)
	end
	if ZeroVector.Magnitude > 1 then
		ZeroVector = ZeroVector.Unit
	end
	return ZeroVector
end