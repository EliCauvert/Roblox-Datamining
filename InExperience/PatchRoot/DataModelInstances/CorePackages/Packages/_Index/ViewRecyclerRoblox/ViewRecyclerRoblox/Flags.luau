local ViewRecyclerReact08 = game:DefineFastFlag("ViewRecyclerReact08", false)
local ViewRecyclerReact084 = game:DefineFastFlag("ViewRecyclerReact084", false)
local ViewRecyclerReact085 = game:DefineFastFlag("ViewRecyclerReact085", false)

return table.freeze({
	FFlagViewRecyclerReact08 = ViewRecyclerReact08,
	FFlagViewRecyclerReact084 = ViewRecyclerReact08 and ViewRecyclerReact084,
	FFlagViewRecyclerReact085 = ViewRecyclerReact08 and (ViewRecyclerReact084 and ViewRecyclerReact085)
})