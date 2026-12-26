-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CoreGui = game:GetService("CoreGui")

local function getOrCreateFolder(Parent, ChildName) --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
	local ChildName1 = Parent:FindFirstChild(ChildName)
	
	if ChildName1 and ChildName1:IsA("Folder") then
		return ChildName1
	else
		local Folder = Instance.new("Folder")
		Folder.Name = ChildName
		Folder.Parent = Parent
		
		return Folder
	end
end

return function(ChildName, p1)
	-- upvalues: CoreGui (copy), getOrCreateFolder (copy)
	local p2 = p1 or CoreGui
	local MomentMedia = getOrCreateFolder(p2, "MomentMedia")
	local OrCreateFolder = getOrCreateFolder(MomentMedia, ChildName)
	return {
		folder = OrCreateFolder,
		dispose = function()
			-- upvalues: OrCreateFolder (copy), MomentMedia (copy)
			OrCreateFolder:Destroy()
			
			if #MomentMedia:GetChildren() == 0 then
				MomentMedia:Destroy()
			end
		end
	}
end