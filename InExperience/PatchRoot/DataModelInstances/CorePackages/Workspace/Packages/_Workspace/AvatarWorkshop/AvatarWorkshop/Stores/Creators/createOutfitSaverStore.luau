-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local _ = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local CreateSignalFunction = require(Parent.Signals).createSignal
local SaveOutfitFailureEnumModule = require(AvatarWorkshop.Enums.SaveOutfitFailureEnum)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local CreateOutfitRequestFromAvatarStateModule = require(AvatarWorkshop.Utils.createOutfitRequestFromAvatarState)
local PostCreateOutfitModule = require(AvatarWorkshop.WebApi.postCreateOutfit)

local function failed(Failure)
	return table.freeze({ success = false, failure = Failure })
end

local function toFailure(p1) --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SaveOutfitFailureEnumModule (copy)
	local StatusCode = if p1.response then p1.response.statusCode else nil
	
	return if StatusCode == 403 and p1.responseCode == 1 then SaveOutfitFailureEnumModule.OutfitLimitReached elseif StatusCode == 400 and p1.responseCode == 4 then SaveOutfitFailureEnumModule.InvalidName elseif StatusCode == 401 then SaveOutfitFailureEnumModule.PermissionDenied else SaveOutfitFailureEnumModule.Other
end

return function(p1)
	-- upvalues: CreateSignalFunction (copy), PromiseModule (copy), CreateOutfitRequestFromAvatarStateModule (copy), PostCreateOutfitModule (copy), failed (copy), SaveOutfitFailureEnumModule (copy), toFailure (copy)
	local p2 = p1 or {}
	local Signal, Signal2 = CreateSignalFunction(false)
	local Promise = nil
	local Data = nil
	local v1 = nil
	
	local function isInFlightRequest(p3, p4): boolean
		-- upvalues: Data (ref), v1 (ref)
		local Data1 = Data
		
		return Data1 ~= nil and (p4 == v1 and (p3.humanoidDescription == Data1.humanoidDescription and p3.rigType == Data1.rigType) and p3.gearId == Data1.gearId)
	end
	
	local function createOutfit(p3, p4)
		-- upvalues: PromiseModule (upval), CreateOutfitRequestFromAvatarStateModule (upval), PostCreateOutfitModule (upval), p2 (copy), failed (upval), SaveOutfitFailureEnumModule (upval), toFailure (upval)
		local Scale = nil
		
		return PromiseModule.try(function()
			-- upvalues: CreateOutfitRequestFromAvatarStateModule (upval), p3 (copy), p4 (copy), Scale (ref), PostCreateOutfitModule (upval), p2 (upval)
			local OutfitRequestFromAvatarStateModule = CreateOutfitRequestFromAvatarStateModule(p3, p4)
			Scale = OutfitRequestFromAvatarStateModule.outfitDefinition.updateOutfitModel.scale
			
			return PostCreateOutfitModule(OutfitRequestFromAvatarStateModule, p2.network)
		end):andThen(function(Result)
			return table.freeze({ success = true, outfitId = Result })
		end):catch(function(Err)
			-- upvalues: failed (upval), SaveOutfitFailureEnumModule (upval), Scale (ref), toFailure (upval)
			if typeof(Err) ~= "table" then
				warn("AvatarWorkshop: couldn't save the avatar as an outfit:", Err)
				
				return failed(SaveOutfitFailureEnumModule.Other)
			end
			local Failure = toFailure(Err)
			
			if Failure == SaveOutfitFailureEnumModule.Other then
				if (if Err.response then Err.response.statusCode else nil) == 400 and Err.responseCode == 13 and Scale then
					warn("AvatarWorkshop: couldn't save the avatar as an outfit:", Err.errorMessage or tostring(Err), "scale sent:", game:GetService("HttpService"):JSONEncode(Scale))
				else
					warn("AvatarWorkshop: couldn't save the avatar as an outfit:", Err.errorMessage or tostring(Err))
				end
			end
			return failed(Failure)
		end)
	end
	
	local function handleFor(Promise)
		return Promise:andThen(function(Result)
			return Result
		end)
	end
	
	return {
		getIsSaving = Signal,
		saveAvatarAsOutfit = function(p3, p4)
			-- upvalues: Promise (ref), Data (ref), v1 (ref), handleFor (copy), PromiseModule (upval), failed (upval), SaveOutfitFailureEnumModule (upval), Signal2 (copy), createOutfit (copy), p2 (copy)
			if Promise then
				local Data1 = Data
				
				if Data1 ~= nil and (p4 == v1 and (p3.humanoidDescription == Data1.humanoidDescription and (p3.rigType == Data1.rigType and p3.gearId == Data1.gearId))) then
					return handleFor(Promise)
				else
					return PromiseModule.resolve(failed(SaveOutfitFailureEnumModule.SaveInProgress))
				end
			else
				Signal2(true)
				local Flag = false
				
				local function finish() --[[ Line: 149 | Recovered 1 call inlined by the compiler ]]
					-- upvalues: Flag (ref), Promise (upval), Data (upval), v1 (upval), Signal2 (upval)
					if not Flag then
						Flag = true
						Promise = nil
						Data = nil
						v1 = nil
						Signal2(false)
					end
				end
				
				local Promise1 = createOutfit(p3, p4):andThen(function(Result)
					-- upvalues: Flag (ref), Promise (upval), Data (upval), v1 (upval), Signal2 (upval), p2 (upval), finish (copy)
					finish()
					if Result.success and p2.onOutfitCreated then
						xpcall(p2.onOutfitCreated, function(Err)
							warn("AvatarWorkshop: saved the avatar as an outfit, but onOutfitCreated failed:", Err)
						end, Result.outfitId)
					end
					return Result
				end)
				
				if not Flag then
					Promise = Promise1
					Data = {
						humanoidDescription = p3.humanoidDescription,
						rigType = p3.rigType,
						gearId = p3.gearId
					}
					v1 = p4
				end
				Promise1:finally(finish)
				
				return handleFor(Promise1)
			end
		end
	}
end