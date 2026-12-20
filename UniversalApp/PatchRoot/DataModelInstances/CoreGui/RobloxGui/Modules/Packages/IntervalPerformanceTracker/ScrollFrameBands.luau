local Tbl = {
	"under_16", "16_to_16_7", "16_7_to_17_5", "17_5_to_18", "18_to_21", "21_to_25",
	"over_25"
}
table.freeze(Tbl)

return table.freeze({
	FRAME_BUCKET_KEYS = Tbl,
	JANKY_FRAME_BANDS = table.freeze({ ["18_to_21"] = true, ["21_to_25"] = true, over_25 = true })
})