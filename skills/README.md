# Skills voor een AI-assistent

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Vier instructiesets uit de **Energy Agent Harness** van TNO (Vrijlandt, Barkhof, Saini), ongewijzigd overgenomen. Een assistent die skills kan laden, leest de `SKILL.md` die bij de taak past.

| Skill | Waarvoor |
|---|---|
| [`esdl-authoring`](esdl-authoring/SKILL.md) | een ESDL-bestand maken of aanpassen met pyESDL |
| [`profile-handling`](profile-handling/SKILL.md) | profielen maken, koppelen en inlezen |
| [`essim-esdl`](essim-esdl/SKILL.md) | ESDL geschikt maken voor ESSIM, met een [checklist vooraf](essim-esdl/essim-preflight.md) |
| [`essim-scenario-design`](essim-scenario-design/SKILL.md) | een ESSIM-scenario ontwerpen |

## Wat hier anders is dan in de harness

De skills zijn geschreven voor de harness. In deze repo ontbreekt een deel van die omgeving:

| In de skill | Hier |
|---|---|
| het tool `generate_esdl` | draai je script zelf: `python3 werk/<naam>.py`. Begin met `voorbeelden/generator_sjabloon.py` |
| het tool `esdl_schema_lookup` | `python3 gereedschap/schema.py <Klasse>` |
| `/workspace/` | de map `werk/` |
| push naar MapEditor, leaderboard | niet beschikbaar. Inleveren gaat via `inleveren/README.md` |
| ESSIM draaien | niet beschikbaar in deze repo. De ESSIM-skills helpen alleen bij het schrijven |

Let op bij `reken.py`: dat leest het elektrische net (knopen, kabels, trafo's, vraag, opwek, opslag) en het zijbestand `<naam>.electrical.json`. Warmte, gas en regelstrategieën uit de ESSIM-skills rekent het niet door.
