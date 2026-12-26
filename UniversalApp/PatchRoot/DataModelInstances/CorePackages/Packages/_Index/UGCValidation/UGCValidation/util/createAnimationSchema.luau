-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ConstantsModule = require(script.Parent.Parent.Constants)

local function createAnimationEntry(p1, p2)
	local Config = { ClassName = "Animation" }
	
	if p1 then
		Config._optional = true
	end
	if p2 then
		Config._children = {
			{
				Name = "Weight",
				ClassName = "NumberValue",
				_optional = true
			}
		}
	end
	return Config
end

local function createStringValueWithAnimations(Name, A: number, Enabled)
	-- upvalues: createAnimationEntry (copy)
	local List = {}
	table.insert(List, (createAnimationEntry(false, Enabled)))
	
	if A > 1 then
		table.insert(List, (createAnimationEntry(true, Enabled)))
	end
	return { ClassName = "StringValue", Name = Name, _children = List }
end

return function(AssetType)
	-- upvalues: ConstantsModule (copy), createStringValueWithAnimations (copy)
	local AnimationAsset = ConstantsModule.ANIMATION_ASSET_INFO[AssetType]
	assert(AnimationAsset, `No ANIMATION_ASSET_INFO for {AssetType}`)
	local List = {}
	
	if AssetType == Enum.AssetType.IdleAnimation then
		table.insert(List, (createStringValueWithAnimations("idle", 2, true)))
	else
		for _, StringValueName in AnimationAsset.stringValueNames do
			local _children = {}
			table.insert(_children, { ClassName = "Animation" })
			table.insert(List, {
				ClassName = "StringValue",
				Name = StringValueName,
				_children = _children
			})
		end
	end
	return { Name = "R15Anim", ClassName = "Folder", _children = List }
end