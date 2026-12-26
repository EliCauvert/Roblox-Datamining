-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {
	Vector3FromXYRotPlusDistance = function(Degrees: number, Degrees1: number, Number)
		return CFrame.fromEulerAnglesXYZ(math.rad(Degrees), math.rad(Degrees1), 0).LookVector * Number
	end
}

function Module.Vector3FromJson(Text: string)
	-- upvalues: Module (copy)
	local Unpacked, Unpacked2, Unpacked3 = unpack(Text:split("/"))
	local Number: number? = tonumber(Unpacked)
	local Number1: number? = tonumber(Unpacked2)
	local Number2: number? = tonumber(Unpacked3)
	
	if Number and Number1 and Number2 then
		return Module.Vector3FromXYRotPlusDistance(Number, Number1, Number2)
	else
		return Vector3.new(0, 0, 0)
	end
end

return Module