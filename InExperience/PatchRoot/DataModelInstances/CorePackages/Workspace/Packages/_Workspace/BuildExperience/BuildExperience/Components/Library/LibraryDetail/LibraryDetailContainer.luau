-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local LibraryDetailViewModule = require(script.Parent.LibraryDetailView)
local UseLibraryDetailViewModelModule = require(script.Parent.useLibraryDetailViewModel)

return function(p1)
	-- upvalues: UseLibraryDetailViewModelModule (copy), ReactModule (copy), LibraryDetailViewModule (copy)
	return ReactModule.createElement(LibraryDetailViewModule, (UseLibraryDetailViewModelModule(p1)))
end