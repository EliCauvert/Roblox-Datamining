-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local DefaultModule = require(script.Default)
local EnumsModule = require(script.enums)
local _ = require(script.types)

return {
	ColorMode = EnumsModule.ColorMode,
	Theme = EnumsModule.Theme,
	themes = {
		Christmas2026 = function()
			return require(script.Christmas2026)
		end,
		CircuitRush = function()
			return require(script.CircuitRush)
		end,
		Classic = function()
			return require(script.Classic)
		end,
		CosmicDust = function()
			return require(script.CosmicDust)
		end,
		Default = function()
			-- upvalues: DefaultModule (copy)
			return DefaultModule
		end,
		ElectricLime = function()
			return require(script.ElectricLime)
		end,
		Halloween2026 = function()
			return require(script.Halloween2026)
		end,
		HyperPlum = function()
			return require(script.HyperPlum)
		end,
		InfernoBlast = function()
			return require(script.InfernoBlast)
		end,
		Kids = function()
			return require(script.Kids)
		end,
		KineticEnergy = function()
			return require(script.KineticEnergy)
		end,
		LavaGlow = function()
			return require(script.LavaGlow)
		end,
		NebulaDrift = function()
			return require(script.NebulaDrift)
		end,
		NitroFrost = function()
			return require(script.NitroFrost)
		end,
		PixelPop = function()
			return require(script.PixelPop)
		end,
		PolarFreeze = function()
			return require(script.PolarFreeze)
		end,
		QuantumPulse = function()
			return require(script.QuantumPulse)
		end,
		StarBurst = function()
			return require(script.StarBurst)
		end,
		SuperCharge = function()
			return require(script.SuperCharge)
		end
	}
}