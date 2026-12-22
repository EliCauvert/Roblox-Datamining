local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local SquadsConstantsModule = require(Squads.SquadsConstants)
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local SignalsModule = require(Parent.Signals)
local MergePartyModule = require(Squads.mergeParty)
local SquadsErrorsModule = require(Squads.Generated.SquadsErrors)

return {
	api = function(p1, p2)
		-- upvalues: CreatePersistedValueModule (copy), SquadsConstantsModule (copy), SquadsErrorsModule (copy), EncodeJsonModule (copy), MergePartyModule (copy), TryJsonDecodeFunction (copy), SignalsModule (copy)
		local PersistedValueModule = CreatePersistedValueModule(p2, {
			memory = true,
			format = "text",
			key = SquadsConstantsModule.PARTY_MEM_STORAGE_KEY,
			onError = function(p3, p4)
				-- upvalues: SquadsErrorsModule (upval)
				if p3 == "write" then
					SquadsErrorsModule.report("storage", p4, { source = "Squads.partyCopy" })
				end
			end
		})
		
		local function _(p3)
			-- upvalues: PersistedValueModule (copy), EncodeJsonModule (upval)
			PersistedValueModule.write(if p3 then EncodeJsonModule(p3) else "")
		end
		
		local Computed = SignalsModule.createComputed(function(p3)
			-- upvalues: p1 (copy)
			local Party = p1.getParty(p3)
			
			return if Party then Party.squadId else nil
		end)
		local Computed1 = SignalsModule.createComputed(function(p3)
			-- upvalues: p1 (copy)
			local Party = p1.getParty(p3)
			
			return if Party then Party.members else nil
		end)
		
		return {
			applyParty = function(p3)
				-- upvalues: p1 (copy), MergePartyModule (upval), PersistedValueModule (copy), EncodeJsonModule (upval)
				if p1.getIsFrozen(false) then return end
				local Party = p1.getParty(false)
				local MergePartyModuleResult = MergePartyModule(Party, p3)
				
				if MergePartyModuleResult ~= Party then
					PersistedValueModule.write(if MergePartyModuleResult then EncodeJsonModule(MergePartyModuleResult) else "")
					p1.setParty(MergePartyModuleResult)
				end
			end,
			clearParty = function()
				-- upvalues: p1 (copy), PersistedValueModule (copy)
				if p1.getIsFrozen(false) then return end
				if p1.getParty(false) ~= nil then
					p1.setParty(nil)
					PersistedValueModule.write("")
				end
			end,
			adoptStored = function()
				-- upvalues: PersistedValueModule (copy), TryJsonDecodeFunction (upval), p1 (copy)
				local ReadResult = PersistedValueModule.read()
				p1.setParty(if type(ReadResult) == "string" then TryJsonDecodeFunction(ReadResult) else nil)
			end,
			getPartyId = Computed,
			getParentChannelId = SignalsModule.createComputed(function(p3)
				-- upvalues: p1 (copy)
				local Party = p1.getParty(p3)
				
				return if Party then Party.parentChannelId else nil
			end),
			getMembers = Computed1,
			getPartySize = SignalsModule.createComputed(function(p3): number
				-- upvalues: Computed1 (copy)
				local ComputedResult = Computed1(p3)
				
				return if ComputedResult then #ComputedResult else 0
			end),
			getSelfPermissions = SignalsModule.createComputed(function(p3)
				-- upvalues: p1 (copy)
				local Party = p1.getParty(p3)
				
				return if Party then Party.selfPermissions else nil
			end),
			getIsInParty = SignalsModule.createComputed(function(p3): boolean
				-- upvalues: Computed (copy)
				return Computed(p3) ~= nil
			end)
		}
	end
}