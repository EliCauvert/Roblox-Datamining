-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script.Parent.Parent.Parent.Types)
local _ = require(script.Parent.PresetTypes)
local Module = {
	detailFromPreset = function(PresetId, DisplayText, PresetVersion)
		return {
			fallbackText = DisplayText,
			presetId = PresetId,
			presetVersion = PresetVersion,
			displayText = DisplayText
		}
	end
}

function Module.fromPreset(PresetId, DisplayText, PresetVersion)
	-- upvalues: Module (copy)
	return {
		preset = Module.detailFromPreset(PresetId, DisplayText, PresetVersion)
	}
end

function Module.draftFromPreset(PresetId, DisplayText)
	return {
		preset = { presetId = PresetId, displayText = DisplayText }
	}
end

function Module.getDetail(p1)
	return p1.preset
end

function Module.getDraft(p1)
	return p1.preset
end

function Module.fromDraft(p1)
	-- upvalues: Module (copy)
	local Draft = Module.getDraft(p1)
	
	if Draft == nil then
		return nil
	else
		return Module.fromPreset(Draft.presetId, Draft.displayText, nil)
	end
end

return Module