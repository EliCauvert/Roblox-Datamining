return table.freeze({
	create = function()
		local Object = nil
		
		return {
			get = function(ChildName, SoundId)
				-- upvalues: Object (ref)
				local Folder = Object
				
				if Folder == nil then
					local SoundManager_Sounds = Instance.new("Folder")
					SoundManager_Sounds.Name = "SoundManager_Sounds"
					SoundManager_Sounds.Parent = game:GetService("CoreGui")
					Object = SoundManager_Sounds
					Folder = SoundManager_Sounds
				end
				local ChildName1 = Folder:FindFirstChild(ChildName)
				
				if ChildName1 == nil then
					local Sound = Instance.new("Sound")
					Sound.Name = ChildName
					Sound.SoundId = SoundId
					Sound.Parent = Folder
					
					return Sound
				else
					return ChildName1
				end
			end,
			destroy = function()
				-- upvalues: Object (ref)
				if Object ~= nil then
					Object:Destroy()
					Object = nil
				end
			end
		}
	end
})