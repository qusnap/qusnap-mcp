# qusnap for Hermes

QUSNAP Sp. z o.o. maintains this integration for its on-demand real estate photography service in Poland. Use it to compare packages, check base prices, and request indicative pricing and service days. The integration is read-only. Booking, payment, and account access take place on the qusnap platform.

## Install

Use Hermes Agent 1.0.8 or newer. Once the catalog entry is published, install it by name and enable it after reviewing the disclosure below.

```sh
hermes plugins install qusnap --no-enable
hermes plugins enable qusnap
```

To validate a local copy, run `hermes plugins validate /absolute/path/to/hermes`. Start a new session after enabling the plugin. Hermes exposes the `qusnap:qusnap` skill and discovers the remote tools listed below with the `mcp__qusnap__` prefix. Use `hermes plugins disable qusnap` and start a new session to stop the package from supplying the skill and server.

## Public tools

| MCP tool | What it does |
| --- | --- |
| `get_photo_packages` | Lists the current packages and products with public IDs and base prices. Takes no arguments. |
| `calculate_photo_quote` | Calculates the base price for a selected package or custom cart. Base prices exclude travel and Express surcharges. |
| `estimate_photo_area` | Uses a selection and a Polish service city to return indicative days and, when available, an estimate for the first available day. An optional district or month can narrow the request. |

Prices are returned in PLN grosz, with net, VAT, and gross amounts. Indicative days carry no time or reservation. The exact amount is available after a photographer accepts the appointment.

Try asking “List the current qusnap packages for property photography. Then estimate the price and possible days in Warsaw for the package I choose.”

## Network and privacy disclosure

- **Network.** Once enabled, Hermes connects to `https://mcp.qusnap.pl/mcp` for tool discovery and sends the arguments of each tool call over HTTPS using its built-in Streamable HTTP client. The endpoint is public and requires no qusnap account, API key, or OAuth. Cloudflare handles the connection and may process technical data such as the connecting IP address and HTTP metadata.
- **Tool data.** Send only the service selection and, for an area estimate, the city and relevant optional area or scheduling fields. Keep conversation history, names, contact details, full addresses, postal codes, coordinates, and credentials out of tool arguments.
- **Existing service diagnostics.** The hosted qusnap service records tool results and selected transport failures in Cloudflare Workers Logs. Depending on the event, the application records fields such as the tool name, outcome, error category, duration, and software version. The application diagnostic records omit tool arguments, conversation text, request and response bodies, credentials, and IP addresses. Cloudflare adds technical metadata such as request identifiers, timestamps, and the request method and path. Service diagnostics apply to requests made through this integration and have no per-client opt-in. The package includes no telemetry or usage reporting of its own.
- **Local behavior.** The package contains only declarative configuration and documentation. It adds no executable code, shell execution, background processes, credential storage, local file reads outside the package, or additional dependencies.

[Privacy policy](https://qusnap.pl/ai/polityka-prywatnosci/) · [Terms](https://qusnap.pl/ai/regulamin/) · [Integration documentation](https://qusnap.pl/ai/dokumentacja/) · [qusnap support](https://qusnap.pl/kontakt/)
