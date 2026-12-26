-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local PromiseModule = require(game:GetService("CorePackages").Packages.Promise)
local HumanoidDescription = nil
local v1 = nil

local function removeDefaultClothing(Object, Callback1: (any) -> (), Callback: (any) -> ())
	-- upvalues: AvatarEditorService (copy)
	local AvatarRulesAsync = AvatarEditorService:GetAvatarRulesAsync()
	
	if not AvatarRulesAsync.DefaultClothingAssetLists then
		Callback("No default clothing in avatar rules")
		
		return
	end
	local DefaultShirtAssetIds = AvatarRulesAsync.DefaultClothingAssetLists.DefaultShirtAssetIds
	local DefaultPantAssetIds = AvatarRulesAsync.DefaultClothingAssetLists.DefaultPantAssetIds
	
	if not DefaultShirtAssetIds or not DefaultPantAssetIds then
		Callback("No default clothing ids in avatar rules")
		
		return
	end
	local v2 = nil
	
	for _, DefaultShirtAssetId in ipairs(DefaultShirtAssetIds) do
		if DefaultShirtAssetId == Object.Shirt then
			v2 = v2 or Object:Clone()
			v2.Shirt = 0
		end
	end
	for _, DefaultPantAssetId in ipairs(DefaultPantAssetIds) do
		if DefaultPantAssetId == Object.Pants then
			v2 = v2 or Object:Clone()
			v2.Pants = 0
		end
	end
	Callback1(v2 or Object)
end

return function(HumanoidDescription1, p1)
	-- upvalues: HumanoidDescription (ref), PromiseModule (copy), v1 (ref), removeDefaultClothing (copy), AvatarEditorService (copy)
	if HumanoidDescription1 ~= HumanoidDescription then
		return PromiseModule.new(function(Callback1, Callback)
			-- upvalues: AvatarEditorService (upval), HumanoidDescription1 (copy), HumanoidDescription (upval), v1 (upval), p1 (copy), removeDefaultClothing (upval)
			coroutine.wrap(function()
				-- upvalues: AvatarEditorService (upval), HumanoidDescription1 (upval), HumanoidDescription (upval), v1 (upval), p1 (upval), Callback1 (copy), removeDefaultClothing (upval), Callback (copy)
				local Success, Result = pcall(function()
					-- upvalues: AvatarEditorService (upval), HumanoidDescription1 (upval)
					return AvatarEditorService:ConformToAvatarRulesAsync(HumanoidDescription1)
				end)
				
				if not Success then
					Callback(Result)
					
					return
				end
				HumanoidDescription = HumanoidDescription1
				v1 = Result
				
				if p1 then
					Callback1(Result)
				else
					removeDefaultClothing(Result, Callback1, Callback)
				end
			end)()
		end)
	elseif p1 then
		return PromiseModule.resolve(v1)
	else
		return PromiseModule.new(function(p2, p3)
			-- upvalues: removeDefaultClothing (upval), v1 (upval)
			removeDefaultClothing(v1, p2, p3)
		end)
	end
end