local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local CreationFlowStateModule = require(MomentsCreation.Enums.CreationFlowState)
local FFlagMomentsReframeTool = SharedFlagsModule.FFlagMomentsReframeTool
local CreateSignalFunction = SignalsModule.createSignal
local Gallery = CreationFlowStateModule.Gallery
local Preview = CreationFlowStateModule.Preview
local Music = CreationFlowStateModule.Music
local TextOverlay = CreationFlowStateModule.TextOverlay
local Trimming = CreationFlowStateModule.Trimming
local Description = CreationFlowStateModule.Description
local StickerOverlay = CreationFlowStateModule.StickerOverlay
local Voice = CreationFlowStateModule.Voice
local Reframe = CreationFlowStateModule.Reframe
local config = {
	[Gallery] = { [Preview] = true },
	[Preview] = {
		[Gallery] = true,
		[Trimming] = true,
		[Music] = true,
		[TextOverlay] = true,
		[Voice] = true,
		[Description] = true,
		[StickerOverlay] = true
	},
	[Trimming] = { [Preview] = true },
	[Music] = { [Preview] = true },
	[TextOverlay] = { [Preview] = true },
	[Voice] = { [Preview] = true },
	[Description] = { [Preview] = true },
	[StickerOverlay] = { [Preview] = true }
}

if FFlagMomentsReframeTool then
	config[Preview][Reframe] = true
	config[Reframe] = { [Preview] = true }
end
return function(p1)
	-- upvalues: CreateSignalFunction (copy), Gallery (copy), config (copy)
	local Signal, Signal2 = CreateSignalFunction(p1 or Gallery)
	
	return {
		getStep = Signal,
		canNavigate = function(p2): boolean
			-- upvalues: Signal (copy), config (upval)
			local SignalResult = Signal(false)
			
			if SignalResult == p2 then
				return true
			else
				local Entry = config[SignalResult]
				
				return Entry ~= nil and Entry[p2] == true
			end
		end,
		navigate = function(p2): boolean
			-- upvalues: Signal (copy), config (upval), Signal2 (copy)
			local SignalResult = Signal(false)
			local v1 = nil
			
			if SignalResult == p2 then
				v1 = true
			else
				local Entry = config[SignalResult]
				v1 = Entry ~= nil and Entry[p2] == true
			end
			if v1 then
				Signal2(p2)
				
				return true
			else
				return false
			end
		end,
		reset = function(p2)
			-- upvalues: Signal2 (copy)
			Signal2(p2)
		end
	}
end