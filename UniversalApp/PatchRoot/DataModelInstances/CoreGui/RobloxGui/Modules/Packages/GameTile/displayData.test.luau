local Parent = script:FindFirstAncestor("GameTile").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function reportedErrors(p1)
	local List = {}
	
	for _, call in p1.calls do
		if call.hostInterface == "analytics" and call.method == "reportError" then
			table.insert(List, call)
		end
	end
	return List
end

DescribeFunction("getTileBadgeByPositionConfigFromEntry", function()
	-- upvalues: ItFunction (copy), Parent (copy), ExpectFunction (copy)
	ItFunction("SHOULD describe one badge at its position, and nothing when a field is missing", function()
		-- upvalues: Parent (upval), ExpectFunction (upval)
		local GetTileBadgeByPositionConfigFromEntryModule = require(Parent.GameTile.getTileBadgeByPositionConfigFromEntry)
		ExpectFunction((GetTileBadgeByPositionConfigFromEntryModule({
			badgePosition = "ImageTopLeft",
			badgeAnalyticsId = "id",
			badgeType = "Text",
			badgeText = "New"
		}))).toEqual({
			ImageTopLeft = {
				{ analyticsId = "id", tileBadgeType = "Text", text = "New" }
			}
		})
		ExpectFunction(GetTileBadgeByPositionConfigFromEntryModule({
			badgePosition = "ImageTopLeft",
			badgeAnalyticsId = "id",
			badgeType = "Text"
		})).toBeNil()
	end)
end)
DescribeFunction("getValidTileBadges", function()
	-- upvalues: ItFunction (copy), Parent (copy), Callback (copy), ExpectFunction (copy), reportedErrors (copy)
	ItFunction("SHOULD keep the first valid badge of a supported position and report the rest", function()
		-- upvalues: Parent (upval), Callback (upval), ExpectFunction (upval)
		local GetValidTileBadgesModule = require(Parent.GameTile.getValidTileBadges)
		local CallbackResult = Callback()
		local config = { analyticsId = "a", tileBadgeType = "Text", text = "1" }
		ExpectFunction((GetValidTileBadgesModule({
			ImageTopLeft = {
				config,
				{ analyticsId = "b", tileBadgeType = "Text", text = "2" }
			},
			ImageTopRight = { { text = "no type or id" } },
			Elsewhere = { config }
		}))).toEqual({ ImageTopLeft = { config } })
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(2)
	end)
	ItFunction("SHOULD report an unsupported position as a keyed muted error and an invalid badge as an unkeyed one", function()
		-- upvalues: Parent (upval), Callback (upval), reportedErrors (upval), ExpectFunction (upval)
		local GetValidTileBadgesModule: (any) -> () = require(Parent.GameTile.getValidTileBadges)
		local CallbackResult = Callback()
		GetValidTileBadgesModule({
			Elsewhere = { { analyticsId = "a", tileBadgeType = "Text" } },
			ImageTopRight = { { text = "no type or id" } }
		})
		local Arguments = {}
		
		for _, value in reportedErrors(CallbackResult) do
			Arguments[value.arguments[1]] = value.arguments[2]
		end
		ExpectFunction(Arguments).toEqual({
			["Unsupported game tile badge position: Elsewhere"] = {
				source = "GameTileOverlayBadgeInvalidPositionError",
				muted = true
			},
			["Invalid tile badge metadata."] = { muted = true }
		})
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(2)
	end)
end)