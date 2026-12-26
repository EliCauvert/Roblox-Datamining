-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local SignalsModule = require(MomentsCreation.Parent.Signals)
local CreationFlowStateModule = require(MomentsCreation.Enums.CreationFlowState)
local FFlagMomentsReframeToolModule = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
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
local Map = {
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

if FFlagMomentsReframeToolModule then
	Map[Preview][Reframe] = true
	Map[Reframe] = { [Preview] = true }
end
return function(p1)
	-- upvalues: CreateSignalFunction (copy), Gallery (copy), Map (copy)
	local Signal, Signal2 = CreateSignalFunction(p1 or Gallery)
	
	return {
		getStep = Signal,
		canNavigate = function(p2): boolean
			-- upvalues: Signal (copy), Map (upval)
			local SignalResult = Signal(false)
			
			if SignalResult == p2 then
				return true
			else
				local Entry = Map[SignalResult]
				
				return Entry ~= nil and Entry[p2] == true
			end
		end,
		navigate = function(p2): boolean
			-- upvalues: Signal (copy), Map (upval), Signal2 (copy)
			local SignalResult = Signal(false)
			local Enabled = nil
			
			if SignalResult == p2 then
				Enabled = true
			else
				local Entry = Map[SignalResult]
				Enabled = Entry ~= nil and Entry[p2] == true
			end
			if Enabled then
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