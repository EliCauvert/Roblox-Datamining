-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1, Callback: (any, any) -> (), Callback1)
	local StoryRoots = p1.storyRoots
	local MapStoryFunction = p1.mapStory
	Callback("SHOULD run all stories with no issue", function()
		-- upvalues: StoryRoots (copy), Callback1 (copy), MapStoryFunction (copy)
		for _, StoryRoot in ipairs(StoryRoots) do
			for _, ModuleScript in ipairs(StoryRoot:GetDescendants()) do
				if ModuleScript:IsA("ModuleScript") and ModuleScript.Name:find(".story$") then
					Callback1("SHOULD mount: " .. ModuleScript:GetFullName(), function(p2)
						-- upvalues: ModuleScript (copy), MapStoryFunction (upval)
						local Module = require(ModuleScript)
						local _, MountFrameResult2 = p2.UnitTestHelpers.mountFrame((MapStoryFunction(function()
							-- upvalues: Module (copy)
							return Module
						end)()))
						MountFrameResult2()
					end)
				end
			end
		end
	end)
end