-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Players = game:GetService("Players")
local ConstantsModule = require(script.Parent.Parent.Constants)

local function getLocalPlayerCharacter() --[[ Line: 9 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	return if LocalPlayer then LocalPlayer.Character else nil
end

return function(Object)
	-- upvalues: Players (copy), ConstantsModule (copy), getLocalPlayerCharacter (copy)
	local List = {}
	local T = {}
	
	if not Object then
		Object = getLocalPlayerCharacter()
	end
	if not Object then
		return List
	end
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	
	if not Humanoid then
		return List
	end
	local HumanoidDescription = Humanoid:FindFirstChildOfClass("HumanoidDescription")
	
	if not HumanoidDescription then
		return List
	end
	for i, Value in ConstantsModule.AssetTypeIdStringToHumanoidDescriptionProp do
		if ConstantsModule.AssetTypeIdToAccessoryTypeEnum[i] == nil then
			for _, Value1 in string.split(HumanoidDescription[Value] or "") do
				local Number: number? = tonumber(Value1)
				
				if Number and Number ~= 0 and not T[Number] then
					T[Number] = true
					table.insert(List, Number)
				end
			end
		end
	end
	for _, Accessory in HumanoidDescription:GetAccessories(true) do
		if Accessory.AssetId and Accessory.AssetId ~= 0 and not T[Accessory.AssetId] then
			T[Accessory.AssetId] = true
			table.insert(List, Accessory.AssetId)
		end
	end
	return List
end