-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local VirtualEventsState = script:FindFirstAncestor("VirtualEventsState")
local RoduxModule = require(VirtualEventsState.Parent.Rodux)
local CryoModule = require(VirtualEventsState.Parent.Cryo)
local _ = require(VirtualEventsState.types)
local VirtualEventModel = require(VirtualEventsState.network).NetworkingVirtualEvents.VirtualEventModel
local LoggerModule = require(VirtualEventsState.logger)

return function(p1)
	-- upvalues: RoduxModule (copy), VirtualEventModel (copy), LoggerModule (copy), CryoModule (copy)
	return (RoduxModule.createReducer({}, {
		[p1.GetActiveVirtualEvents.Succeeded.name] = function(_, p2)
			-- upvalues: VirtualEventModel (upval), LoggerModule (upval)
			local FromResponseResults = {}
			
			for _, Entry in p2.responseBody.data do
				local FromResponseResult = VirtualEventModel.fromResponse(Entry)
				
				if FromResponseResult then
					if FromResponseResult.eventTime.startTime and FromResponseResult.eventTime.endTime then
						FromResponseResults[Entry.id] = FromResponseResult
					else
						LoggerModule:debug("Discarding VirtualEvent with ID {} (malformed start or end time)", Entry.id)
					end
				end
			end
			return FromResponseResults
		end,
		[p1.GetActiveVirtualEvents.Failed.name] = function(_, _)
			return {}
		end,
		[p1.GetVirtualEvent.Succeeded.name] = function(p3, p4)
			-- upvalues: VirtualEventModel (upval), CryoModule (upval)
			local FromResponseResults = {}
			local FromResponseResult = VirtualEventModel.fromResponse(p4.responseBody)
			
			if FromResponseResult then
				FromResponseResults[FromResponseResult.id] = FromResponseResult
			end
			return CryoModule.Dictionary.join(p3, FromResponseResults)
		end,
		[p1.GetVirtualEvent.Failed.name] = function(p3, _)
			return p3
		end,
		[p1.UpdateMyRsvpStatus.Succeeded.name] = function(p3, p4)
			-- upvalues: CryoModule (upval)
			local Id = p4.ids[1]
			local v1 = p3[Id]
			
			if v1 then
				return CryoModule.Dictionary.join(p3, {
					[Id] = CryoModule.Dictionary.join(v1, { userRsvpStatus = p4.postBody.rsvpStatus })
				})
			else
				return p3
			end
		end
	}))
end