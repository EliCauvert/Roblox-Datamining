-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions

local function createCurrentEmotes(Emotes, EquippedEmotes)
	local Names = {}
	
	for _, EquippedEmote in ipairs(EquippedEmotes) do
		local Slot = EquippedEmote.Slot
		local Name = EquippedEmote.Name
		
		if Slot and Name and Emotes[Name] then
			Names[Slot] = Name
		end
	end
	return Names
end

return RoduxModule.createReducer({
	numberEmotesLoaded = -1,
	emotesInfo = {},
	equippedEmotes = {},
	currentEmotes = {}
}, {
	[require(Actions.EmotesChanged).name] = function(p1, p2)
		-- upvalues: CryoModule (copy), createCurrentEmotes (copy)
		return CryoModule.Dictionary.join(p1, {
			emotesInfo = p2.emotes,
			currentEmotes = createCurrentEmotes(p2.emotes, p1.equippedEmotes)
		})
	end,
	[require(Actions.EquippedEmotesChanged).name] = function(p1, p2)
		-- upvalues: CryoModule (copy), createCurrentEmotes (copy)
		return CryoModule.Dictionary.join(p1, {
			equippedEmotes = p2.equippedEmotes,
			currentEmotes = createCurrentEmotes(p1.emotesInfo, p2.equippedEmotes)
		})
	end,
	[require(Actions.NumberEmotesLoadedChanged).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { numberEmotesLoaded = p2.numberEmotesLoaded })
	end
})