-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local _ = require(script.Parent.Types)

local function readValue(Object)
	-- upvalues: readValue (copy)
	if Object:IsA("StringValue") then
		return Object.Value
	end
	if Object:IsA("IntValue") or Object:IsA("NumberValue") then
		return Object.Value
	end
	if Object:IsA("BoolValue") then
		return Object.Value
	end
	if Object:IsA("Color3Value") then
		return Object.Value
	end
	if Object:IsA("Vector3Value") then
		return Object.Value
	end
	if Object:IsA("CFrameValue") then
		return Object.Value
	end
	if Object:IsA("ObjectValue") then
		return Object.Value
	end
	if not Object:IsA("Folder") then
		return nil
	end
	local Children = Object:GetChildren()
	local List = {}
	local Flag = #Children > 0
	
	for _, Child in Children do
		local Number: number? = tonumber(Child.Name)
		
		if Number == nil or Number < 1 or Number % 1 ~= 0 then
			Flag = false
			break
		else
			table.insert(List, { index = Number, child = Child })
		end
	end
	if Flag then
		table.sort(List, function(A, B): boolean
			return A.index < B.index
		end)
		local T = {}
		
		for i, Value in List do
			local Value1 = readValue(Value.child)
			T[i] = Value1
			
			if Value1 == nil then
				warn(`parseSceneAsset: {Value.child:GetFullName()} is a {Value.child.ClassName}, which holds no value this parser reads. Slot {i} is empty.`)
			end
		end
		return T
	else
		local T1 = {}
		
		for _, Child in Children do
			T1[Child.Name] = readValue(Child)
		end
		return T1
	end
end

local function findSceneFolder(Object)
	local MomentScene = Object:FindFirstChild("MomentScene")
	
	if MomentScene ~= nil then
		return MomentScene
	end
	if Object:FindFirstChild("Type") ~= nil then
		return Object
	end
	if Object:FindFirstChild("Args") ~= nil then
		return Object
	end
	for _, Child in Object:GetChildren() do
		if Child:FindFirstChild("Type") ~= nil or Child:FindFirstChild("Args") ~= nil then
			return Child
		end
	end
	return Object
end

return function(p1)
	-- upvalues: findSceneFolder (copy), readValue (copy)
	local SceneFolder = findSceneFolder(p1)
	local v1 = nil
	local Type = if SceneFolder then SceneFolder:FindFirstChild("Type") else nil
	
	if Type ~= nil and Type:IsA("StringValue") then
		v1 = Type.Value
	end
	local Args = {}
	local Args1 = if SceneFolder then SceneFolder:FindFirstChild("Args") else nil
	
	if Args1 ~= nil then
		for _, Child in Args1:GetChildren() do
			Args[Child.Name] = readValue(Child)
		end
	end
	return { type = v1, args = Args }
end