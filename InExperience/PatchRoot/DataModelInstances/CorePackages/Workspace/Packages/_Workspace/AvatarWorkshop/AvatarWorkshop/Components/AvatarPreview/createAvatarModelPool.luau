-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarViewportModule = require(AvatarWorkshop.Parent.AvatarViewport)
local AvatarModelBuilderModule = require(script.Parent.AvatarModelBuilder)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local AvatarPreviewUtilsModule = require(script.Parent.AvatarPreviewUtils)
local RunAndWaitForClusterCompositionModule = require(script.Parent.runAndWaitForClusterComposition)

local function finishModelSetup(Model) --[[ Line: 21 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: AvatarViewportModule (copy)
	local Humanoid = AvatarViewportModule.ModelSources.finishModelSetup(Model).humanoid
	
	if Humanoid then
		Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	end
end

return function(p1)
	-- upvalues: AvatarModelBuilderModule (copy), AvatarViewportModule (copy), AvatarPreviewUtilsModule (copy), RunAndWaitForClusterCompositionModule (copy), finishModelSetup (copy)
	local p2 = p1 or AvatarModelBuilderModule
	local Models = {}
	local ApplyDefaultClothingResults = {}
	local Flag = false
	
	local function acquireModel(p3, Key)
		-- upvalues: Models (copy), p2 (copy), Flag (ref), AvatarViewportModule (upval), finishModelSetup (upval)
		local Model = Models[Key]
		
		if Model then
			return Model, true
		end
		local Model1 = p2.createModel(p3, Key)
		
		if Flag then
			Model1:Destroy()
			
			return nil, false
		end
		local Model11 = Models[Key]
		
		if Model11 then
			Model1:Destroy()
			
			return Model11, true
		end
		finishModelSetup(Model1)
		Models[Key] = Model1
		
		return Model1, false
	end
	
	return {
		build = function(p3, Parent, Callback)
			-- upvalues: p2 (copy), Flag (ref), Models (copy), AvatarViewportModule (upval), AvatarPreviewUtilsModule (upval), ApplyDefaultClothingResults (copy), RunAndWaitForClusterCompositionModule (upval), finishModelSetup (upval)
			local ApplyDefaultClothingResult = p2.applyDefaultClothing(p3.humanoidDescription)
			
			if Flag then
				return nil
			end
			local RigType = p3.rigType
			local Model = Models[RigType]
			local Object = nil
			local Flag1 = nil
			
			if Model then
				Object = Model
				Flag1 = true
			else
				local Model1 = p2.createModel(ApplyDefaultClothingResult, RigType)
				
				if Flag then
					Model1:Destroy()
					Object = nil
					Flag1 = false
				else
					local Model11 = Models[RigType]
					
					if Model11 then
						Model1:Destroy()
						Object = Model11
						Flag1 = true
					else
						finishModelSetup(Model1)
						Models[RigType] = Model1
						Object = Model1
						Flag1 = false
					end
				end
			end
			if not Object then
				return nil
			end
			local List = {}
			
			for i, Model2 in Models do
				if i ~= RigType and Model2.Parent ~= nil then
					Model2.Parent = nil
					table.insert(List, Model2)
				end
			end
			local IsParentMatch = Object.Parent == Parent
			local Humanoid = Object:FindFirstChildOfClass("Humanoid")
			
			local function present() --[[ Line: 87 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Object (copy), Parent (copy), Flag1 (copy), Humanoid (copy), p2 (upval), ApplyDefaultClothingResult (copy)
				Object.Parent = Parent
				
				if Flag1 and Humanoid then
					p2.applyDescription(Humanoid, ApplyDefaultClothingResult)
				end
			end
			
			local Data = {
				humanoidDescription = ApplyDefaultClothingResult,
				rigType = RigType,
				gearId = p3.gearId
			}
			local Success, Result = pcall(function()
				-- upvalues: Humanoid (copy), AvatarPreviewUtilsModule (upval), Data (copy), ApplyDefaultClothingResults (upval), RigType (copy), Callback (copy), RunAndWaitForClusterCompositionModule (upval), present (copy), Object (copy), Parent (copy), Flag1 (copy), p2 (upval), ApplyDefaultClothingResult (copy)
				if Humanoid and AvatarPreviewUtilsModule.needsClusterComposition(Data, ApplyDefaultClothingResults[RigType]) then
					if Callback then
						Callback()
					end
					RunAndWaitForClusterCompositionModule(Humanoid.ClusterCompositionFinished, present, nil, function(): boolean
						-- upvalues: Object (upval)
						return Object:FindFirstChildWhichIsA("WrapLayer", true) ~= nil
					end)
				else
					present()
				end
			end)
			
			if not Success then
				if not IsParentMatch and not Flag then
					Object.Parent = nil
					
					for _, Value in List do
						Value.Parent = Parent
					end
				end
				error(Result, 0)
			end
			ApplyDefaultClothingResults[RigType] = ApplyDefaultClothingResult
			
			return if Flag then nil else Object
		end,
		destroy = function()
			-- upvalues: Flag (ref), Models (copy), ApplyDefaultClothingResults (copy)
			Flag = true
			
			for _, Model in Models do
				Model:Destroy()
			end
			table.clear(Models)
			table.clear(ApplyDefaultClothingResults)
		end
	}
end