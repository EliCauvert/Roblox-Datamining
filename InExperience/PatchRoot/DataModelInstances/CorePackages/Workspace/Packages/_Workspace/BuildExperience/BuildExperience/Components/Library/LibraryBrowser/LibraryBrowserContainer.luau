-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local LibraryBrowserViewModule = require(script.Parent.LibraryBrowserView)
local UseLibraryBrowserViewModelModule = require(script.Parent.useLibraryBrowserViewModel)

return function(p1)
	-- upvalues: UseLibraryBrowserViewModelModule (copy), ReactModule (copy), LibraryBrowserViewModule (copy)
	return ReactModule.createElement(LibraryBrowserViewModule, (UseLibraryBrowserViewModelModule(p1)))
end