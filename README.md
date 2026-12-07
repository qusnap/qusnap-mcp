# qusnap MCP

[Polski](README.pl.md)

qusnap provides on-demand real estate photography in Poland. The qusnap platform automatically assigns photographers based on location and availability. Its public MCP integration gives AI assistants and compatible clients read-only access to the current offer, base prices, and indicative service dates. Assignments, reservations, orders, and payments are handled by the platform and are outside the MCP integration.

## Connect a client

Use the Remote MCP endpoint `https://mcp.qusnap.pl/mcp` with **Streamable HTTP**. A qusnap account and API key are unnecessary. In VS Code, copy the server entry from [the example configuration](configs/vscode.json) into your MCP configuration. You can also run [the command-line example](examples/list-tools.sh) with `sh`, `curl`, and `jq` to initialize the connection and list the tools.

## Tools

- `get_photo_packages`
- `calculate_photo_quote`
- `estimate_photo_area`

1. List packages to compare the current offer and obtain a package or product ID.
2. Request a base quote with a current package ID or a custom selection. Net, VAT, and gross amounts are in PLN grosz. Divide by 100 to display PLN. A base quote excludes travel and Express surcharges.
3. Request an area estimate with the selected services and a city in Poland. A district or month can narrow the request. When an indicative day is available, the estimate can include travel and an Express surcharge where applicable. A valid response with no available days still includes the base price. A timeout, error, or rate limit means the result is unavailable.

For example, ask an assistant to list the current packages, then ask for the base price of one package. Add a city such as Warsaw for an area estimate. Dates are indicative and do not guarantee a time. The exact amount is available after a photographer accepts the appointment. Send only the details needed for the estimate. A full address, precise coordinates, or personal data are unnecessary.

See the [published input schemas](schemas/tools.json) for the accepted parameters.

## Documentation and support

- [qusnap AI](https://qusnap.pl/ai/) and [integration documentation](https://qusnap.pl/ai/dokumentacja/)
- [Terms](https://qusnap.pl/ai/regulamin/) and [privacy policy](https://qusnap.pl/ai/polityka-prywatnosci/)
- [Official MCP Registry](https://registry.modelcontextprotocol.io/?q=qusnap), [mcptry](https://mcptry.com/servers/pl.qusnap/mcp), and [Glama](https://glama.ai/mcp/connectors/pl.qusnap/mcp)
- [qusnap support](https://qusnap.pl/kontakt/) and [security reporting](SECURITY.md)

## Licenses

QUSNAP Sp. z o.o. licenses the repository documentation (`README.md`, `README.pl.md`, `CHANGELOG.md`, and `SECURITY.md`) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Attribute the documentation to QUSNAP Sp. z o.o. when sharing or adapting it. Rights to the qusnap trademarks and logo are reserved. Use of the hosted service is governed by the terms linked above.

### MIT license for the examples

The MIT license below applies to `examples/list-tools.sh` and `configs/vscode.json`.

Copyright (c) 2026 QUSNAP Sp. z o.o.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
