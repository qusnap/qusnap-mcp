---
name: qusnap
description: Compare qusnap real estate photography packages, calculate base prices, or check estimated prices and service days for a city in Poland using the public qusnap MCP tools.
---

# qusnap photography in Poland

Use only these read-only tools on the `qusnap` MCP server. Hermes may show their names with the `mcp__qusnap__` prefix. Follow the schemas returned by the server.

1. Use `get_photo_packages` without arguments to list the current offer and resolve package or product IDs. Use the IDs returned by the catalog.
2. Use `calculate_photo_quote` for a base price. Supply `selection.compositionId` for a package or `selection.cart` for a custom selection. The base price excludes travel and Express surcharges.
3. Use `estimate_photo_area` for indicative days and an area estimate. Supply the selection and `area.city` in Poland. Add a district if relevant. If the city is ambiguous, ask for the voivodeship or county as needed. If the district is invalid, ask for a correction or permission to check the city alone. When the user specifies a month, supply `period.year` and `period.month` together. Set `bookingMode` or `language` only when the user requests a service mode or session language.

Send only the fields needed for the request. If the user provides a full address, use only the city and any relevant district. Keep conversation text, street addresses, postal codes, coordinates, names, contact details, and credentials out of tool arguments.

Display net, VAT, and gross amounts in PLN by dividing the returned grosz values by 100. Label base prices and estimates clearly. An area estimate applies to the first available day shown and can include travel and Express surcharges. Report indicative days without adding times or guarantees. If the server reports a valid result with no days, show the returned base price and explain the result for the requested area and period. If the request fails or is rate-limited, say that the result is temporarily unavailable. Relay any retry guidance and let the user decide when to retry.

Share the returned `offerUrl` as an information link when relevant. Explain that any booking or payment requires the user to act on the qusnap platform. The exact amount is available after a photographer accepts the appointment.
