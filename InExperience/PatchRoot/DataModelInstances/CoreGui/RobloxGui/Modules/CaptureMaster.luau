-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CoreGui = game:GetService("CoreGui")
local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local CaptureNotificationModule = require(RobloxGui.Modules.CaptureNotification)
local ShouldSaveScreenshotToAlbumModule = require(RobloxGui.Modules.shouldSaveScreenshotToAlbum)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), ShouldSaveScreenshotToAlbumModule (copy), RoactModule (copy), CaptureNotificationModule (copy)
	local T = {}
	setmetatable(T, Module)
	T.init = false
	T.captureEvent = Instance.new("BindableEvent")
	T.permissionEvent = Instance.new("BindableEvent")
	
	if ShouldSaveScreenshotToAlbumModule() then
		T.captureNotification = RoactModule.createElement(CaptureNotificationModule, { permissionEvent = T.permissionEvent })
	end
	return T
end

function Module:Start()
	-- upvalues: ShouldSaveScreenshotToAlbumModule (copy), RoactModule (copy), CoreGui (copy)
	if self.init then return end
	self.init = true
	
	if ShouldSaveScreenshotToAlbumModule() then
		self.captureNotificationInstance = RoactModule.mount(self.captureNotification, CoreGui, "RobloxCaptureNotificationGui")
	end
end

local NewModule = Module.new()

function Module:DismissNotification()
	-- upvalues: NewModule (copy), ShouldSaveScreenshotToAlbumModule (copy), RoactModule (copy), CaptureNotificationModule (copy)
	if not self.init then
		NewModule:Start()
		
		return
	end
	if ShouldSaveScreenshotToAlbumModule() then
		RoactModule.update(self.captureNotificationInstance, RoactModule.createElement(CaptureNotificationModule, {
			permissionEvent = self.permissionEvent,
			forceDismissToast = {
				onDismissed = function()
					-- upvalues: RoactModule (upval), self (copy), CaptureNotificationModule (upval)
					RoactModule.update(self.captureNotificationInstance, RoactModule.createElement(CaptureNotificationModule, {
						forceDismissToast = nil,
						permissionEvent = self.permissionEvent
					}))
				end
			}
		}))
	end
end

function Module:ShowPermissionToast()
	-- upvalues: NewModule (copy)
	if not self.init then
		NewModule:Start()
	end
	self.permissionEvent:Fire()
end

function Module:Capture()
	self:DismissNotification()
	self.captureEvent:Fire()
end

return NewModule