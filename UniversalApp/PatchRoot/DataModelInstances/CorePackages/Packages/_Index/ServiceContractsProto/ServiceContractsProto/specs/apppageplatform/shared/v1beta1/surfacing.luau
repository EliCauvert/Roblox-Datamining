return {
	messages = {
		Surfacing = "Surfacing|1,peek_view,,m,PeekView,oneof:kind;2,full_page,,m,FullPage,oneof:kind",
		PeekView = "PeekView|1,height_offset,,i,,optional",
		FullPage = "FullPage|1,content_top_padding,,i,,optional;2,cover_bottom_navigation,,b,,optional;3,force_dark_mode,,b,,optional"
	},
	enums = {},
	exports = { "Surfacing", "PeekView", "FullPage" }
}