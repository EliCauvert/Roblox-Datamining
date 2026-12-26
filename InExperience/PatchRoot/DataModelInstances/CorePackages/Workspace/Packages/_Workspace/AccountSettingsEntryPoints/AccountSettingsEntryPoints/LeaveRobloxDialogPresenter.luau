-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local ReactRobloxModule = require(Parent1.ReactRoblox)
local FoundationModule = require(Parent1.Foundation)
local FocusNavigationUtilsModule = require(Parent1.FocusNavigationUtils)
local ReactFocusNavigationModule = require(Parent1.ReactFocusNavigation)
local LeaveRobloxDialogModule = require(Parent.LeaveRobloxDialog)
local Provider = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.Provider
local v1 = nil

local function unmount(p1): boolean --[[ Line: 27 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: v1 (ref)
	if v1 == p1 then
		v1 = nil
		p1.dispose()
		
		return true
	else
		return false
	end
end

return {
	show = function(p1, Callback)
		-- upvalues: v1 (ref), CoreGui (copy), ReactRobloxModule (copy), ReactFocusNavigationModule (copy), ReactModule (copy), FoundationModule (copy), Provider (copy), LeaveRobloxDialogModule (copy), unmount (copy)
		local v2 = v1
		
		if v2 then
			local UnmountResult: boolean = unmount(v2)
			if UnmountResult then
				v2.onCancel()
			end
		end
		local AccountSettingsLeaveRoblox = Instance.new("Folder")
		AccountSettingsLeaveRoblox.Name = "AccountSettingsLeaveRoblox"
		AccountSettingsLeaveRoblox.Parent = CoreGui
		local Root = ReactRobloxModule.createRoot(AccountSettingsLeaveRoblox)
		local NewResult = ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
		local Data = {
			dispose = function()
				-- upvalues: Root (copy), NewResult (copy), AccountSettingsLeaveRoblox (copy)
				Root:unmount()
				NewResult:teardown()
				AccountSettingsLeaveRoblox:Destroy()
			end,
			onCancel = Callback
		}
		v1 = Data
		
		local function answer(p2)
			-- upvalues: Data (copy), v1 (upval), unmount (upval)
			task.defer(function()
				-- upvalues: Data (upval), v1 (upval), p2 (copy), unmount (upval)
				local Enabled: boolean = unmount(Data)
				if Enabled then
					p2()
				end
			end)
		end
		
		Root:render(ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
			FocusNavigationProvider = ReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = NewResult }, {
				FocusNavigationRegistryProvider = ReactModule.createElement(Provider, nil, {
					LeaveRobloxDialog = ReactModule.createElement(LeaveRobloxDialogModule, {
						onContinue = function()
							-- upvalues: p1 (copy), Data (copy), v1 (upval)
							task.defer(function()
								-- upvalues: Data (upval), v1 (upval), p1 (copy)
								local Enabled: boolean = unmount(Data)
								if Enabled then
									p1()
								end
							end)
						end,
						onCancel = function()
							-- upvalues: Callback (copy), Data (copy), v1 (upval)
							task.defer(function()
								-- upvalues: Data (upval), v1 (upval), Callback (copy)
								local Enabled: boolean = unmount(Data)
								if Enabled then
									Callback()
								end
							end)
						end
					})
				})
			})
		}))
	end,
	hide = function()
		-- upvalues: v1 (ref), unmount (copy)
		local v2 = v1
		
		if v2 then
			local UnmountResult: boolean = unmount(v2)
			if UnmountResult then
				v2.onCancel()
			end
		end
	end
}