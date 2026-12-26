-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local AdService = game:GetService("AdService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local PromiseModule = require(script.Parent.Parent.Promise)
local AdsRewardServiceApiModule = require(script.Parent.AdsRewardServiceApi)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Config = { adShowsByPlayer = {} }
	setmetatable(Config, Module)
	
	return Config
end

function Module:abandonAdShow(p1, Message, p2)
	self.adShowsByPlayer[p1] = nil
	
	if p2 then
		error(Message, 0)
	end
	return Enum.ShowAdResult.InternalError, Message
end

function Module:onShowRewardedVideoAd(p1, ProductId, p2)
	-- upvalues: AdsRewardServiceApiModule (copy), Players (copy), AdService (copy), PromiseModule (copy)
	if self.adShowsByPlayer[p1] then
		return Enum.ShowAdResult.AdAlreadyShowing
	end
	local Data = { resolvePlayback = nil, productId = ProductId }
	self.adShowsByPlayer[p1] = Data
	local ValidateRewardAndPlacementResult, ValidateRewardAndPlacementResult2 = AdsRewardServiceApiModule.validateRewardAndPlacement(ProductId, p2)
	
	if not ValidateRewardAndPlacementResult then
		return self:abandonAdShow(p1, `Reward validation failed - {ValidateRewardAndPlacementResult2}`, false)
	elseif not ValidateRewardAndPlacementResult.isValidReward then
		return self:abandonAdShow(p1, `Reward is invalid for product id {ProductId}`, true)
	elseif p1.Parent ~= Players then
		return self:abandonAdShow(p1, "Player instance is null in validation callback", false)
	elseif p2 ~= nil and not ValidateRewardAndPlacementResult.isValidPlacement then
		return self:abandonAdShow(p1, `AdService:ShowRewardedVideoAdAsync - Invalid placementId '{p7}'`, true)
	else
		local Success, Result = pcall(function()
			-- upvalues: AdService (upval), p1 (copy), ProductId (copy), ValidateRewardAndPlacementResult (copy), p2 (copy)
			AdService:PlayRewardedVideoAdOnClient(p1, {
				productId = ProductId,
				productName = ValidateRewardAndPlacementResult.productName,
				imageAssetIdString = ValidateRewardAndPlacementResult.imageAssetIdString
			}, p2 or ValidateRewardAndPlacementResult.defaultPlacementId)
		end)
		
		if Success then
			return PromiseModule.new(function(ResolvePlayback)
				-- upvalues: Data (copy)
				Data.resolvePlayback = ResolvePlayback
			end):expect()
		else
			return self:abandonAdShow(p1, `Failed to start playback - {Result}`, false)
		end
	end
end

function Module:onRewardedVideoAdResult(Player: Player, ShowAdResult, p3, p4)
	-- upvalues: RunService (copy), AdsRewardServiceApiModule (copy), AdService (copy)
	local AdShowsByPlayerEntry = self.adShowsByPlayer[Player]
	
	if not AdShowsByPlayerEntry or not AdShowsByPlayerEntry.resolvePlayback then return end
	self.adShowsByPlayer[Player] = nil
	AdShowsByPlayerEntry.resolvePlayback(ShowAdResult)
	
	if ShowAdResult == Enum.ShowAdResult.ShowCompleted then
		task.spawn(function()
			-- upvalues: RunService (upval), AdsRewardServiceApiModule (upval), Player (copy), AdShowsByPlayerEntry (copy), p3 (copy), p4 (copy), AdService (upval)
			if not RunService:IsStudio() then
				local GrantAdRewardResult, GrantAdRewardResult2 = AdsRewardServiceApiModule.grantAdReward(Player.UserId, AdShowsByPlayerEntry.productId, p3, p4)
				
				if not GrantAdRewardResult then
					warn(`Failed to grant ad reward: {GrantAdRewardResult2}`)
					
					return
				end
			end
			AdService:CompleteRewardedVideoGrant(Player.UserId, AdShowsByPlayerEntry.productId)
		end)
	end
end

function Module:onPlayerRemoving(p3)
	local AdShowsByPlayerEntry = self.adShowsByPlayer[p3]
	self.adShowsByPlayer[p3] = nil
	
	if AdShowsByPlayerEntry and AdShowsByPlayerEntry.resolvePlayback then
		AdShowsByPlayerEntry.resolvePlayback(Enum.ShowAdResult.ShowInterrupted)
	end
end

return Module