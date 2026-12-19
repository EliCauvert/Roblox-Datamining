local Parent = script:FindFirstAncestor("GamePlayButtonDev").Parent.Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)

return table.freeze({
	Launcher = function(p1, p2)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.GamePlayButton.Generated.StateStores.LauncherStateStore).create(CreateFakeHostModule())
		local P0 = p1 or {}
		for Text, value in P0 do
			if Text ~= "lastLaunchAt" and Text ~= "preparingPurchase" then
				CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
			end
		end
		if p1 ~= nil and p1.lastLaunchAt ~= nil then
			local LastLaunchAt = p1.lastLaunchAt
			CreateResult.lastLaunchAtMap.update(function(p3)
				-- upvalues: LastLaunchAt (copy)
				for i, value in LastLaunchAt do
					p3[i] = value
				end
			end)
		end
		if p1 ~= nil and p1.preparingPurchase ~= nil then
			local PreparingPurchase = p1.preparingPurchase
			CreateResult.preparingPurchaseMap.update(function(p3)
				-- upvalues: PreparingPurchase (copy)
				for i, value in PreparingPurchase do
					p3[i] = value
				end
			end)
		end
		local Copy = table.clone(CreateResult)
		local P1 = p2 or {}
		for i, value1 in P1 do
			Copy[i] = value1
		end
		return Copy
	end,
	PopForcePicker = function(p3, p4)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.GamePlayButton.Generated.StateStores.PopForcePickerStateStore).create(CreateFakeHostModule())
		local P4 = p3 or {}
		for Text, value in P4 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P5 = p4 or {}
		for i, value1 in P5 do
			Copy[i] = value1
		end
		return Copy
	end
})