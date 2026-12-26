-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local CollectionService = game:GetService("CollectionService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local _ = require(Parent.AppCommonLib)
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local UnifiedEventLogConstantsModule = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventPageStoreModule = require(script.Parent.Store.UnifiedEventPageStore)
local Set = {
	[RobloxAppEnumsModule.AppPage.AvatarExperienceWrapper] = true,
	[RobloxAppEnumsModule.AppPage.AvatarExperienceWrapperTransparent] = true,
	[RobloxAppEnumsModule.SwitchTab.AvatarExperienceTab] = true
}

for _, Value in AvatarScreen do
	Set[Value] = true
end
local function isAppOnOtherPage(): boolean
	-- upvalues: UnifiedEventPageStoreModule (copy), Set (copy)
	local NavigationPage = UnifiedEventPageStoreModule.getPageFields().navigationPage
	
	return NavigationPage ~= UnifiedEventPageStoreModule.UNKNOWN and not Set[NavigationPage]
end

return function(p1, p2)
	-- upvalues: ReactModule (copy), CollectionService (copy), UnifiedEventLogConstantsModule (copy), UnifiedEventPageStoreModule (copy), Set (copy)
	ReactModule.useEffect(function()
		-- upvalues: CollectionService (upval), UnifiedEventLogConstantsModule (upval), p1 (copy), UnifiedEventPageStoreModule (upval), Set (upval), p2 (copy)
		local DelayedThread = nil
		local Connection = CollectionService:GetInstanceAddedSignal(UnifiedEventLogConstantsModule.TAG_NAME):Connect(function(Tagged)
			-- upvalues: p1 (upval), DelayedThread (ref), UnifiedEventPageStoreModule (upval), Set (upval), p2 (upval)
			local Current = p1.current
			
			if not DelayedThread and Current and Tagged:IsDescendantOf(Current) then
				DelayedThread = task.delay(0, function()
					-- upvalues: DelayedThread (upval), UnifiedEventPageStoreModule (upval), Set (upval), p2 (upval)
					DelayedThread = nil
					local NavigationPage = UnifiedEventPageStoreModule.getPageFields().navigationPage
					
					if NavigationPage == UnifiedEventPageStoreModule.UNKNOWN or Set[NavigationPage] then
						p2:fire()
					end
				end)
			end
		end)
		
		return function()
			-- upvalues: Connection (copy), DelayedThread (ref)
			Connection:Disconnect()
			
			if DelayedThread then
				task.cancel(DelayedThread)
			end
		end
	end, { p1, p2 })
end