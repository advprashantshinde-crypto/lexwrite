# LexWrite Legal: Word add-in (Phase 1 + 2 + Live & Side-Window Verify)

High Court module (English). Works in Word for Microsoft 365 on Windows.

## What it does
- **Check:** structure checker for 8 document types, your prayer style (HENCE IT IS PRAYED THAT :- A.. B.. C..), legal phrase & spelling fixes, repeated words, long-sentence alerts, party-term consistency, CrPC/IPC to BNSS/BNS reference flags, Marathi translation-para flag, and one-click "Fix all safe"
- **Grammar:** LanguageTool (free), after masking phone, email, Aadhaar, PAN and names you list
- **Auto-format:** Times New Roman 13/14, 1.5 line spacing
- **Draft:** inserts cause title, document title, facts, grounds, formal paras, prayer, verification, advocate block, index, synopsis, quick court phrases, or a full skeleton
- **Live (NEW):** live drafting assistant that watches the active paragraph as you type or move the cursor — shows instant spelling, grammar, repeated-word, legal rule, sentence-construction, and AI enhancement suggestions with diff previews, 1-click Apply/Undo, and next-line continuation suggestions
- **AI + Side-Window Verification (NEW):** formal, shorter, persuasive, grounds from notes, English/Marathi translation, or custom instruction with word-level diff preview before applying; whole-draft Refine stages every change in the side window (`Verify each change`) with word-level diff, Locate, Edit, Accept, Reject, Undo, Accept All, and optional Word Track Changes

## Run it on your laptop (about 10 minutes)
1. Install Node.js (LTS) from nodejs.org.
2. Double-click `start-addin.bat` in this folder (or open Command Prompt in this folder and run):
   ```
   npx office-addin-dev-certs install
   npx http-server . -S -C "%USERPROFILE%\.office-addin-dev-certs\localhost.crt" -K "%USERPROFILE%\.office-addin-dev-certs\localhost.key" -p 3000
   ```
   Keep that window open while you use the add-in.
3. Create a folder such as `C:\LexWriteCatalog`, copy `manifest.xml` into it, right-click the folder, Properties, Sharing, Share.
4. In Word: File, Options, Trust Center, Trust Center Settings, Trusted Add-in Catalogs. Add the shared folder path (`\\YOUR-PC\LexWriteCatalog`), tick "Show in Menu", OK, then restart Word.
5. In Word: Insert, My Add-ins, Shared Folder, LexWrite Legal, Add.
6. Open Settings in the pane and paste your Gemini key (free, from Google AI Studio).

## Notes
- Model names change. If AI returns an error, update the model name in Settings.
- The CrPC to BNSS and IPC to BNS table is short and may carry sub-section differences. Verify every number against the Act.
- Margins cannot be set from the add-in; use Layout, Margins.
- Needs Word with the Edge WebView2 engine (current Microsoft 365). Very old Word versions will not run it.

## Next
- Phase 3: voice typing (English and Marathi)
- District Court, Civil Court, Collector and Commissioner modules
- Local search of your drafting library in the Windows app
