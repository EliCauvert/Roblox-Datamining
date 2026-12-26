-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local UserInputService = game:GetService("UserInputService")
local Default = require(Parent1.PermissionsProtocol).PermissionsProtocol.default
local SaveCaptureToExternalStorageModule = require(Parent.Thunks.SaveCaptureToExternalStorage)
local SaveCapturesToExternalStorageModule = require(Parent.Thunks.SaveCapturesToExternalStorage)
local _ = require(Parent.Types)

return function(p1, Callback, Callback1)
	-- upvalues: Default (copy), UserInputService (copy), SaveCapturesToExternalStorageModule (copy), SaveCaptureToExternalStorageModule (copy)
	Default:hasPermissions({ Default.Permissions.WRITE_MEDIA_STORAGE }):andThen(function(Result)
		-- upvalues: Default (upval), UserInputService (upval), Callback (copy), p1 (copy), Callback1 (copy), SaveCapturesToExternalStorageModule (upval), SaveCaptureToExternalStorageModule (upval)
		local IsStatusMatch: boolean = Result.status == Default.Status.AUTHORIZED or UserInputService:GetPlatform() == Enum.Platform.OSX
		
		if UserInputService:GetPlatform() == Enum.Platform.Android and not IsStatusMatch then
			if Callback then
				assert(Callback ~= nil, "openPermissionModal is not nil")
				Callback()
				
				return
			end
		elseif not IsStatusMatch then
			Default:requestPermissions({ Default.Permissions.WRITE_MEDIA_STORAGE }):andThen(function(Result)
				-- upvalues: Default (upval), p1 (upval), Callback1 (upval), SaveCapturesToExternalStorageModule (upval), SaveCaptureToExternalStorageModule (upval)
				if Result.status == Default.Status.AUTHORIZED or Result.status == Default.Status.UNSUPPORTED then
					if #p1 > 0 then
						Callback1(SaveCapturesToExternalStorageModule(p1))
						
						return
					end
					Callback1(SaveCaptureToExternalStorageModule(p1))
				end
			end):catch(function() end)
		else
			if #p1 > 0 then
				Callback1(SaveCapturesToExternalStorageModule(p1))
			else
				Callback1(SaveCaptureToExternalStorageModule(p1))
			end
		end
	end):catch(function()
		-- upvalues: UserInputService (upval), Callback (copy)
		if UserInputService:GetPlatform() ~= Enum.Platform.Android then return end
		if Callback then
			assert(Callback ~= nil, "openPermissionModal is not nil")
			Callback()
		end
	end)
	
	return nil
end