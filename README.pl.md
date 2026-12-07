# qusnap MCP

[English](README.md)

qusnap oferuje fotografię nieruchomości na żądanie w Polsce. Platforma automatycznie przydziela fotografów na podstawie lokalizacji i dostępności. Publiczna integracja MCP pozwala asystentom AI i zgodnym klientom odczytać bieżącą ofertę, ceny bazowe i orientacyjne dni realizacji. Przydział fotografów, rezerwacje, zamówienia i płatności obsługuje platforma, poza integracją MCP.

## Podłączenie klienta

Użyj adresu Remote MCP `https://mcp.qusnap.pl/mcp` i transportu **Streamable HTTP**. Konto qusnap ani klucz API nie są wymagane. W VS Code skopiuj wpis serwera z [przykładowej konfiguracji](configs/vscode.json) do swojej konfiguracji MCP. Możesz też uruchomić [przykład w terminalu](examples/list-tools.sh) przy użyciu `sh`, `curl` i `jq`, aby nawiązać połączenie i wyświetlić narzędzia.

## Narzędzia

- `get_photo_packages`
- `calculate_photo_quote`
- `estimate_photo_area`

1. Pobierz pakiety, aby porównać aktualną ofertę i odczytać identyfikator pakietu albo produktu.
2. Poproś o cenę bazową dla aktualnego identyfikatora pakietu albo własnego zestawu. Kwoty netto, VAT i brutto są zwracane w groszach PLN. Podziel je przez 100, aby wyświetlić złote. Cena bazowa nie obejmuje dojazdu i dopłat Express.
3. Poproś o szacunek dla wybranych usług i miasta w Polsce. Opcjonalnie zawęź zapytanie do dzielnicy lub miesiąca. Gdy dostępny jest orientacyjny dzień, szacunek może uwzględniać dojazd i ewentualną dopłatę Express. Poprawna odpowiedź bez dni nadal zawiera cenę bazową. Błąd, limit lub przekroczenie czasu oznaczają brak wyniku.

Przykładowo poproś asystenta o aktualne pakiety, a potem o cenę bazową jednego z nich. Dodaj miasto, np. Warszawę, aby uzyskać szacunek obszarowy. Dni realizacji są orientacyjne i nie gwarantują terminu. Dokładna kwota jest dostępna po przyjęciu terminu przez fotografa. Podaj tylko dane potrzebne do szacunku. Pełny adres, dokładne współrzędne i dane osobowe są zbędne.

Obsługiwane parametry opisują [publiczne schematy wejścia](schemas/tools.json).

## Dokumentacja i wsparcie

- [Centrum AI qusnap](https://qusnap.pl/ai/) i [dokumentacja integracji](https://qusnap.pl/ai/dokumentacja/)
- [Regulamin](https://qusnap.pl/ai/regulamin/) i [polityka prywatności](https://qusnap.pl/ai/polityka-prywatnosci/)
- [Official MCP Registry](https://registry.modelcontextprotocol.io/?q=qusnap), [mcptry](https://mcptry.com/servers/pl.qusnap/mcp) i [Glama](https://glama.ai/mcp/connectors/pl.qusnap/mcp)
- [Wsparcie qusnap](https://qusnap.pl/kontakt/) i [zgłaszanie podatności](SECURITY.md)

## Licencje

QUSNAP Sp. z o.o. udostępnia dokumentację repozytorium (`README.md`, `README.pl.md`, `CHANGELOG.md` i `SECURITY.md`) na licencji [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Przy udostępnianiu lub adaptacji dokumentacji podaj QUSNAP Sp. z o.o. jako autora.

Przykład `examples/list-tools.sh` i konfiguracja `configs/vscode.json` są objęte [licencją MIT](README.md#mit-license-for-the-examples). Prawa do znaków towarowych i logo qusnap są zastrzeżone. Zasady korzystania z hostowanej usługi określa podlinkowany wyżej regulamin.
