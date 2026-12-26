-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local LibraryAudioPlayerViewModule = require(script.Parent.LibraryAudioPlayerView)
local UseLibraryAudioPlayerViewModelModule = require(script.Parent.useLibraryAudioPlayerViewModel)

return function(p1)
	-- upvalues: UseLibraryAudioPlayerViewModelModule (copy), ReactModule (copy), LibraryAudioPlayerViewModule (copy)
	return ReactModule.createElement(LibraryAudioPlayerViewModule, (UseLibraryAudioPlayerViewModelModule(p1)))
end