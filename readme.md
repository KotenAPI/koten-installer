<p align="center">
  <a href="https://koten.dk"><img src="Logo.png" alt="Koten" width="420"></a>
</p>

<h3 align="center">Værktøjer til Revit, der tager det kedelige arbejde, så du får tid til det sjove.</h3>

<p align="center">
  <a href="https://github.com/KotenAPI/koten-installer/releases/latest/download/koten-installer.exe"><b>⬇ Download installeren</b></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/KotenAPI/koten-installer/releases/latest">Seneste version</a>
  &nbsp;·&nbsp;
  <a href="https://koten.dk">koten.dk</a>
</p>

---

## Hvad kan Koten?

- **Keynote:** Redigér keynotes direkte i tabellen, arbejd offline, og få hjælp af AI Chat til nye keynotes, ensretning og strukturtjek.
- **LCA:** Beregn klimapåvirkning ud fra din model.
- **Ændringslog:** Følg ændringer pr. ark og view, sæt revisionsskyer, og eksportér til Excel.
- **PDF-eksport:** Eksportér ark med faste navne og profiler.
- **Color tabs:** Farv view-faner efter projekt og familie. Slås til i Indstillinger.

Gratis start: Du får en lille AI-pulje én gang. Koten Pro giver en månedlig AI-pulje pr. licens. Se priser på [koten.dk](https://koten.dk).

## Installér

1. Hent [koten-installer.exe](https://github.com/KotenAPI/koten-installer/releases/latest/download/koten-installer.exe).
2. Kør filen som administrator og følg guiden.
3. Genstart Revit. Koten ligger nu i båndet.
4. Log ind med din mail. Du får tilsendt en kode.

**Kompatibilitet:** Revit 2025, 2026 og 2027.

### Uden administratorrettigheder

Spørg din IT-afdeling først. Kan du ikke få installeret med administratorrettigheder, kan du lægge filerne ud manuelt:

1. Hent "Source code (zip)" under den seneste version, og pak den ud et sted, du har skriverettigheder.
2. Kopiér mappen for din Revit-version (`2025`, `2026` eller `2027`) til en fast placering, fx `C:\Users\DITNAVN\Koten\2025`.
3. Kopiér `Koten.addin` fra mappen til `C:\Users\DITNAVN\AppData\Roaming\Autodesk\Revit\Addins\2025\`.
4. Åbn `Koten.addin` i en teksteditor, og ret linjen `<Assembly>…</Assembly>`, så den peger på `Koten.dll` i den mappe, du kopierede til.
5. Start Revit.

## Hjælp og links

- Vejledninger: [koten.dk/support](https://koten.dk/support)
- Funktioner: [koten.dk/features](https://koten.dk/features)
- Kontakt: kontakt@koten.dk

## Bygget med

Installeren er lavet med [NSIS](https://nsis.sourceforge.io/Main_Page).

## Licens

Se `License.rtf`, som vises i installeren.
