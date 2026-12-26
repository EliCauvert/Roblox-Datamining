-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.SduiSharedUtilities)
local _ = require(Parent.Signals)
local _ = require(Groups.Common.getGroupSduiPageConfig)
local SidebarChangeCountsModule = require(Groups.Common.sidebarChangeCounts)
local _ = require(Groups.Common.Types)

return function(p1, p2, p3, p4, p5)
	-- upvalues: SidebarChangeCountsModule (copy), PromiseModule (copy)
	local function read()
		-- upvalues: p3 (copy), SidebarChangeCountsModule (upval), p1 (copy), p4 (copy), p5 (copy)
		if p3 then
			return SidebarChangeCountsModule.fetchCounted(p1, p3, true, p4, p5)
		else
			return SidebarChangeCountsModule.fetchRefresh(p1, p5)
		end
	end
	local Counted = nil
	local Counted2 = nil
	
	if p3 then
		Counted, Counted2 = SidebarChangeCountsModule.fetchCounted(p1, p3, true, p4, p5)
	else
		Counted, Counted2 = SidebarChangeCountsModule.fetchRefresh(p1, p5)
	end
	if Counted2 then
		local function readAgainIfOutdated()
			-- upvalues: PromiseModule (upval), p2 (copy), SidebarChangeCountsModule (upval), p1 (copy), p3 (copy), p4 (copy), p5 (copy)
			return PromiseModule.defer(function(Callback: (any) -> ())
				-- upvalues: p2 (upval), SidebarChangeCountsModule (upval), p1 (upval), p3 (upval), p4 (upval), p5 (upval)
				Callback(if p2 or SidebarChangeCountsModule.isOutdated(p1.configKey) then if p3 then SidebarChangeCountsModule.fetchCounted(p1, p3, true, p4, p5) else SidebarChangeCountsModule.fetchRefresh(p1, p5) else nil)
			end)
		end
		
		Counted = Counted:andThen(readAgainIfOutdated, readAgainIfOutdated)
	end
	return Counted:catch(function() end)
end