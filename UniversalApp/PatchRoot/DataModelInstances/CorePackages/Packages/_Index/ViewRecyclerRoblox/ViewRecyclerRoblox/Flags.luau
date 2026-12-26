-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ViewRecyclerReact08 = game:DefineFastFlag("ViewRecyclerReact08", false)
local ViewRecyclerReact084 = game:DefineFastFlag("ViewRecyclerReact084", false)
local ViewRecyclerReact085 = game:DefineFastFlag("ViewRecyclerReact085", false)

return table.freeze({
	FFlagViewRecyclerReact08 = ViewRecyclerReact08,
	FFlagViewRecyclerReact084 = ViewRecyclerReact08 and ViewRecyclerReact084,
	FFlagViewRecyclerReact085 = ViewRecyclerReact08 and (ViewRecyclerReact084 and ViewRecyclerReact085)
})