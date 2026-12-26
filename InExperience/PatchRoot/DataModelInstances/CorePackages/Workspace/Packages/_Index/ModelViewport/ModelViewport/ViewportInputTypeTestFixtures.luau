-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local function makeInput(UserInputType, p1)
	return {
		UserInputType = UserInputType,
		Position = p1 or Vector3.new(0, 0, 0)
	}
end

return {
	mouseMovement = function(p1)
		return {
			UserInputType = Enum.UserInputType.MouseMovement,
			Position = p1 or Vector3.new(0, 0, 0)
		}
	end,
	mouseButton1 = function(p1)
		return {
			UserInputType = Enum.UserInputType.MouseButton1,
			Position = p1 or Vector3.new(0, 0, 0)
		}
	end,
	mouseButton2 = function(p1)
		return {
			UserInputType = Enum.UserInputType.MouseButton2,
			Position = p1 or Vector3.new(0, 0, 0)
		}
	end,
	mouseButton3 = function(p1)
		return {
			UserInputType = Enum.UserInputType.MouseButton3,
			Position = p1 or Vector3.new(0, 0, 0)
		}
	end,
	mouseWheel = function(Z)
		return {
			UserInputType = Enum.UserInputType.MouseWheel,
			Position = Vector3.new(0, 0, Z) or Vector3.new(0, 0, 0)
		}
	end,
	touch = function(p1)
		return {
			UserInputType = Enum.UserInputType.Touch,
			Position = p1 or Vector3.new(0, 0, 0)
		}
	end
}