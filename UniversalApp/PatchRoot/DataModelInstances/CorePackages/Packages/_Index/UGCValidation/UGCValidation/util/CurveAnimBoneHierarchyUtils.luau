-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local R15plusUtilsModule = require(script.Parent.Parent.util.R15plusUtils)
local Module = {}
local List = {
	"Head", "UpperTorso", "LeftFoot", "RightFoot", "LeftHand", "RightHand"
}
local v1 = nil
local v2 = nil
local v3 = nil

local function ensureCaches()
	-- upvalues: v3 (ref), List (copy), R15plusUtilsModule (copy), v1 (ref), v2 (ref)
	if v3 then return end
	local T = {}
	local T1 = {}
	local T2 = {}
	
	local function traverse(AvatarBoneSchema, Key, Key1)
		-- upvalues: T (copy), T1 (copy), T2 (copy), traverse (copy)
		for i, Bone in AvatarBoneSchema do
			if Bone.ClassName == "Bone" then
				T[i] = true
				
				if Key == nil then
					if not T1[Key1] then
						T1[Key1] = {}
					end
					table.insert(T1[Key1], i)
				else
					if not T2[Key] then
						T2[Key] = {}
					end
					table.insert(T2[Key], i)
				end
				if Bone._children then
					traverse(Bone._children, i, Key1)
				end
			end
		end
	end
	
	for _, Value in List do
		traverse(R15plusUtilsModule.getAvatarBoneSchema(Value), nil, Value)
	end
	v1 = T1
	v2 = T2
	v3 = T
end

function Module.hasBoneFolders(Object): boolean
	-- upvalues: Module (copy)
	for _, Folder in Object:GetDescendants() do
		if Folder:IsA("Folder") and Module.isBoneFolderName(Folder.Name) then
			return true
		end
	end
	return false
end

function Module.isBoneFolderName(Name): boolean
	-- upvalues: ensureCaches (copy), v3 (ref)
	ensureCaches()
	
	return v3[Name] == true
end

function Module.getRootBoneNamesForBodyPart(p1)
	-- upvalues: ensureCaches (copy), v1 (ref)
	ensureCaches()
	
	return v1[p1] or {}
end

function Module.getChildBoneNames(p1)
	-- upvalues: ensureCaches (copy), v2 (ref)
	ensureCaches()
	
	return v2[p1] or {}
end

return Module