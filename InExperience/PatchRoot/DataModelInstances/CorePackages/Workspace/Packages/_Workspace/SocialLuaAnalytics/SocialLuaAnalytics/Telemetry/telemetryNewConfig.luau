-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local CryoModule = require(SocialLuaAnalytics.Parent.Cryo)
local _ = require(SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends)
local FormatEventStreamFieldsModule = require(SocialLuaAnalytics.Telemetry.formatEventStreamFields)
local _ = require(SocialLuaAnalytics.Analytics.Enums.Contexts)

return function(p1)
	-- upvalues: CryoModule (copy), FormatEventStreamFieldsModule (copy)
	return {
		name = p1.name,
		description = p1.description,
		eventStreamCtx = p1.eventStreamCtx,
		lastUpdated = p1.lastUpdated,
		backendsList = CryoModule.List.map(p1.backendsList, function(p2)
			-- upvalues: FormatEventStreamFieldsModule (upval), CryoModule (upval)
			if p2.type == "EventIngest" then
				return CryoModule.Dictionary.join(p2, {
					format = function(...)
						-- upvalues: p2 (copy), FormatEventStreamFieldsModule (upval)
						return FormatEventStreamFieldsModule((p2.format(...)))
					end
				})
			else
				return p2
			end
		end),
		throttlingThousandths = p1.throttlingThousandths
	}
end