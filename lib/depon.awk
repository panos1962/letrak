BEGIN {
	depon_select()
}

function depon_select(				query, deltio) {
	query = "SELECT `kodikos` FROM `letrak`.`deltio` " \
		"WHERE `imerominia` BETWEEN " spawk_escape(apo)  " " \
		"AND " spawk_escape(eos) " " \
		"ORDER BY `imerominia`, `kodikos`"

	if (spawk_submit(query) != 3)
	fatal(query ": SQL failed")

	while (spawk_fetchrow(deltio))
	deltio_process(deltio[1])
}

function deltio_process(deltio,			query, parousia) {
	query = "SELECT `ipalilos`, `adidos`, `adapo`, `adeos` " \
		"FROM `letrak`.`parousia` " \
		"WHERE `deltio` = " deltio " " \
		"AND `adidos` <> ''"

	if (spawk_submit(query, "ASSOC") != 3)
	fatal(query ": SQL failed")

	while (spawk_fetchrow(parousia))
	print parousia["ipalilos"], parousia["adidos"], parousia["adapo"], parousia["adeos"]
}
