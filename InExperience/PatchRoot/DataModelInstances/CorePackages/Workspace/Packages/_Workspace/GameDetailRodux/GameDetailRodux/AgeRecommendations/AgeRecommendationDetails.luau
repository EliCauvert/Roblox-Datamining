-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("GameDetailRodux").Parent
local DashModule = require(Parent.Dash)
local TModule = require(Parent.t)
local ResultModule = require(Parent.Result)
local Module = {
	new = function()
		return {}
	end,
	validateModel = TModule.interface({
		summary = TModule.interface({
			ageRecommendation = TModule.optional(TModule.interface({
				displayName = TModule.optional(TModule.string),
				displayNameWithHeaderShort = TModule.optional(TModule.string),
				minimumAge = TModule.number,
				minimumAgeDisplay = TModule.optional(TModule.string),
				contentMaturity = TModule.optional(TModule.string),
				igrsRating = TModule.optional(TModule.string),
				igrsRatingDisplayMessage = TModule.optional(TModule.string)
			}))
		}),
		descriptorUsages = TModule.optional(TModule.array(TModule.interface({
			name = TModule.optional(TModule.string),
			followsComplianceApi = TModule.optional(TModule.boolean),
			descriptor = TModule.interface({
				name = TModule.string,
				displayName = TModule.string,
				complianceApiSupported = TModule.boolean,
				iconUrl = TModule.optional(TModule.string),
				localeCode = TModule.optional(TModule.string)
			}),
			descriptorDimensionUsages = TModule.optional(TModule.array(TModule.interface({
				dimensionName = TModule.optional(TModule.string),
				dimensionValue = TModule.optional(TModule.string)
			})))
		})))
	})
}

function Module.mock(p1)
	-- upvalues: Module (copy), DashModule (copy)
	local p2 = p1 or {}
	local NewModule = Module.new()
	NewModule.summary = {
		ageRecommendation = { displayName = "13+", minimumAge = 13 }
	}
	NewModule.descriptorUsages = {
		[1] = {
			name = "blood",
			descriptor = {
				complianceApiSupported = false,
				displayName = "Blood",
				iconUrl = "https://images.rbxcdn.com/blood-icon.svg",
				name = "blood"
			},
			descriptorDimensionUsages = {
				[1] = {
					dimensionName = "realism",
					dimensionValue = "unrealistic"
				},
				[2] = { dimensionName = "blood-level", dimensionValue = "heavy" }
			}
		},
		[2] = {
			name = "violence",
			descriptor = {
				complianceApiSupported = false,
				displayName = "Violence",
				iconUrl = "https://images.rbxcdn.com/violence-icon.svg",
				name = "violence"
			},
			descriptorDimensionUsages = {
				[1] = { dimensionName = "intensity", dimensionValue = "mild" },
				[2] = {
					dimensionName = "frequency",
					dimensionValue = "infrequent"
				}
			}
		}
	}
	local JoinDeepResult = DashModule.joinDeep(NewModule, p2)
	
	if Module.validateModel(JoinDeepResult) then
		return JoinDeepResult
	else
		return error("AgeRecommendationDetails mockData is invalid")
	end
end

function Module.fromJsonData(p1)
	-- upvalues: Module (copy), ResultModule (copy), DashModule (copy)
	if Module.validateModel(p1) then
		return ResultModule.success((DashModule.joinDeep(Module.new(), p1)))
	else
		return ResultModule.error("AgeRecommendationDetails.fromJsonData expects a valid moderation JSON response")
	end
end

return Module