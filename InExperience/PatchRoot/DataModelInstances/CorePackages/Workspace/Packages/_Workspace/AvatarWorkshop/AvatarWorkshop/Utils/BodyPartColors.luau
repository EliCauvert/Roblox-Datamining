-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Frozen = table.freeze({
	Enum.BodyPart.Head, Enum.BodyPart.Torso, Enum.BodyPart.LeftArm,
	Enum.BodyPart.RightArm, Enum.BodyPart.LeftLeg, Enum.BodyPart.RightLeg
})

local function getColor(p1, BodyPart)
	return if BodyPart == Enum.BodyPart.Head then p1.HeadColor elseif BodyPart == Enum.BodyPart.Torso then p1.TorsoColor elseif BodyPart == Enum.BodyPart.LeftArm then p1.LeftArmColor elseif BodyPart == Enum.BodyPart.RightArm then p1.RightArmColor elseif BodyPart == Enum.BodyPart.LeftLeg then p1.LeftLegColor else p1.RightLegColor
end

return {
	BODY_PARTS = Frozen,
	getColor = getColor,
	getColors = function(p1)
		-- upvalues: Frozen (copy), getColor (copy)
		local Buffer = table.create(#Frozen)
		
		for _, Value in Frozen do
			table.insert(Buffer, (getColor(p1, Value)))
		end
		return Buffer
	end,
	setColor = function(p2, BodyPart, HeadColor): boolean
		-- upvalues: getColor (copy)
		if getColor(p2, BodyPart) == HeadColor then
			return false
		end
		if BodyPart == Enum.BodyPart.Head then
			p2.HeadColor = HeadColor
		elseif BodyPart == Enum.BodyPart.Torso then
			p2.TorsoColor = HeadColor
		elseif BodyPart == Enum.BodyPart.LeftArm then
			p2.LeftArmColor = HeadColor
		elseif BodyPart == Enum.BodyPart.RightArm then
			p2.RightArmColor = HeadColor
		elseif BodyPart == Enum.BodyPart.LeftLeg then
			p2.LeftLegColor = HeadColor
		else
			p2.RightLegColor = HeadColor
		end
		return true
	end
}