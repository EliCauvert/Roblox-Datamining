local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)
local SignalsModule = require(Parent.Signals)
local CreateExperienceInviteModule = require(Squads.createExperienceInvite)
local FormatInviteModule = require(Squads.formatInvite)

return {
	api = function(p1, Host)
		-- upvalues: FormatInviteModule (copy), DelayWhileActiveModule (copy), SignalsModule (copy), Squads (copy), CreateExperienceInviteModule (copy)
		local Callback: (() -> ())? = nil
		
		local function _()
			-- upvalues: Callback (ref)
			if Callback then
				Callback()
				Callback = nil
			end
		end
		
		local function receiveInvite(Notification)
			-- upvalues: p1 (copy)
			local CurrentInvite = p1.getCurrentInvite(false)
			
			if CurrentInvite == nil or CurrentInvite.notification == nil or CurrentInvite.notification.experienceInviteId ~= Notification.experienceInviteId then
				p1.setCurrentInvite({ notification = Notification })
			end
		end
		
		local function updateInvite(p2)
			-- upvalues: FormatInviteModule (upval), p1 (copy)
			local FormatInviteModuleResult = FormatInviteModule(p2)
			local CurrentInvite = p1.getCurrentInvite(false)
			
			if FormatInviteModuleResult == nil or CurrentInvite == nil or CurrentInvite.notification == nil then return end
			if CurrentInvite.notification.experienceInviteId ~= FormatInviteModuleResult.experienceInviteId then return end
			local Model = CurrentInvite.model
			
			if Model == nil or Model.versionId < FormatInviteModuleResult.versionId then
				p1.setCurrentInvite({
					notification = CurrentInvite.notification,
					model = FormatInviteModuleResult
				})
			end
		end
		
		local function dismissInvite(NotificationId)
			-- upvalues: p1 (copy)
			local CurrentInvite = p1.getCurrentInvite(false)
			
			if CurrentInvite ~= nil and CurrentInvite.notification ~= nil and CurrentInvite.notification.notificationId == NotificationId then
				p1.setCurrentInvite(nil)
			end
		end
		
		local function unblock(BlockedPartyId)
			-- upvalues: p1 (copy), Callback (ref)
			if BlockedPartyId ~= nil and p1.getBlockedPartyId(false) ~= BlockedPartyId then return end
			if Callback then
				Callback()
				Callback = nil
			end
			p1.setBlockedPartyId(nil)
		end
		
		local function block(p2, p3: number)
			-- upvalues: Callback (ref), p1 (copy), DelayWhileActiveModule (upval)
			if Callback then
				Callback()
				Callback = nil
			end
			if p3 <= 0 then
				p1.setBlockedPartyId(nil)
				
				return
			else
				p1.setBlockedPartyId(p2)
				local IdentityCheckResult = p1.identityCheck()
				Callback = DelayWhileActiveModule(p3, function()
					-- upvalues: Callback (upval), IdentityCheckResult (copy), p1 (upval)
					Callback = nil
					
					if IdentityCheckResult() then
						p1.setBlockedPartyId(nil)
					end
				end)
			end
		end
		
		local Computed = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.getCurrentInvite(p2) ~= nil
		end)
		local GetResult = require(Squads.Generated.StateStores.PartyStateStore).get()
		local Computed1 = SignalsModule.createComputed(function(p2)
			-- upvalues: GetResult (copy), p1 (copy), Computed (copy)
			local PartyId = GetResult.getPartyId(p2)
			
			return PartyId ~= nil and (p1.getIsInvitePending(p2) or (Computed(p2) or p1.getBlockedPartyId(p2) == PartyId))
		end)
		local ExperienceInviteModule = CreateExperienceInviteModule({
			host = Host,
			party = GetResult,
			invite = {
				setIsInvitePending = p1.setIsInvitePending,
				block = block
			}
		})
		
		return {
			receiveInvite = receiveInvite,
			updateInvite = updateInvite,
			dismissInvite = dismissInvite,
			block = block,
			unblock = unblock,
			getHasCurrentInvite = Computed,
			getIsPending = Computed1,
			createExperienceInvite = function(p2)
				-- upvalues: ExperienceInviteModule (copy)
				return ExperienceInviteModule(p2)
			end
		}
	end
}