-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local GetLocalUserIdModule = require(Moments.Utils.getLocalUserId)
local GetPostStatusCardStoreModule = require(Moments.Stores.GetPostStatusCardStore)
local UseMomentsTabIsVisibleModule = require(Moments.Hooks.useMomentsTabIsVisible)
local SendrPostStatusToastModule = require(script.Parent.sendrPostStatusToast)
local MomentsUpload = if SharedFlagsModule.FFlagMomentsPostFeedback then require(Parent.Loggers).Logger:new("Moments.Upload") else nil

local function shouldHidePostStatusToast()
	-- upvalues: GetPostStatusCardStoreModule (copy), GetLocalUserIdModule (copy), MomentsGetMomentsUserStoreModule (copy)
	local PostStatusCardStoreModule = GetPostStatusCardStoreModule(false)
	local Flag = false
	local Flag1 = false
	local T = {}
	
	local function noteLiveCardPost(Id) --[[ Line: 43 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), PostStatusCardStoreModule (copy), Flag1 (ref), T (copy)
		Flag = true
		
		if PostStatusCardStoreModule.hadToastHidden(Id) then return end
		if PostStatusCardStoreModule.hadToastProbablySpent(Id) then
			Flag1 = true
		else
			T[Id] = true
		end
	end
	
	for _, Value in PostStatusCardStoreModule.getCards(false) do
		if Value.cardType == "Live" then
			local Id = Value.id
			noteLiveCardPost(Id)
		end
	end
	local LocalUserIdModule = GetLocalUserIdModule()
	local PendingUserMoment = if LocalUserIdModule == nil then nil else MomentsGetMomentsUserStoreModule(false).getPendingUserMoments(false)[LocalUserIdModule]
	local MomentIds = {}
	
	if PendingUserMoment ~= nil then
		for _, Value in PendingUserMoment do
			local MomentId = Value.moment.momentId
			
			if PostStatusCardStoreModule.hasHadLiveCard(MomentId) then
				noteLiveCardPost(MomentId)
			elseif Value.status ~= "Moderated" and not PostStatusCardStoreModule.hadToastHidden(MomentId) and not PostStatusCardStoreModule.isUploading(MomentId) then
				if PostStatusCardStoreModule.hadToastProbablySpent(MomentId) then
					Flag1 = true
				elseif Value.publishedMoment ~= nil or not PostStatusCardStoreModule.isAwaitingLiveCard(MomentId) then
					return false, nil, false
				else
					table.insert(MomentIds, MomentId)
					continue
				end
			end
		end
	end
	local v1 = nil
	local Count = 0
	
	for i in T do
		v1 = i
		Count += 1
	end
	if #MomentIds > 0 then
		if Count > 0 then
			return false, nil, false
		elseif #MomentIds == 1 then
			return true, MomentIds[1], Flag1
		else
			return true, MomentIds[#MomentIds], true
		end
	elseif not Flag then
		return false, nil, false
	elseif Count == 1 then
		return true, v1, true
	else
		return true, nil, false
	end
end

return function()
	-- upvalues: UseMomentsTabIsVisibleModule (copy), ReactModule (copy), SendrPostStatusToastModule (copy), MomentsUpload (copy), shouldHidePostStatusToast (copy), GetPostStatusCardStoreModule (copy)
	local UseMomentsTabIsVisibleModuleResult = UseMomentsTabIsVisibleModule()
	ReactModule.useEffect(function()
		-- upvalues: UseMomentsTabIsVisibleModuleResult (copy), SendrPostStatusToastModule (upval), MomentsUpload (upval), shouldHidePostStatusToast (upval), GetPostStatusCardStoreModule (upval)
		if UseMomentsTabIsVisibleModuleResult then
			return SendrPostStatusToastModule.listen(function(p1)
				-- upvalues: SendrPostStatusToastModule (upval), MomentsUpload (upval), shouldHidePostStatusToast (upval), GetPostStatusCardStoreModule (upval)
				if not SendrPostStatusToastModule.isFailure(p1) then
					local ShouldHidePostStatusToast, ShouldHidePostStatusToast2, ShouldHidePostStatusToast3 = shouldHidePostStatusToast()
					
					if MomentsUpload ~= nil then
						MomentsUpload:debug("event=post_status_toast decision={} creditedMomentId={} guess={}", if ShouldHidePostStatusToast then "hidden" else "shown", ShouldHidePostStatusToast2 or "nil", (tostring(ShouldHidePostStatusToast3)))
					end
					if ShouldHidePostStatusToast then
						SendrPostStatusToastModule.dismiss(p1)
						
						if ShouldHidePostStatusToast2 ~= nil then
							if ShouldHidePostStatusToast3 then
								GetPostStatusCardStoreModule(false).markToastProbablySpentFor(ShouldHidePostStatusToast2)
								
								return
							end
							GetPostStatusCardStoreModule(false).markToastHiddenFor(ShouldHidePostStatusToast2)
						end
					end
				elseif MomentsUpload ~= nil then
					MomentsUpload:debug("event=post_status_toast decision=shown reason=failure")
				end
			end)
		else
			return nil
		end
	end, { UseMomentsTabIsVisibleModuleResult })
end