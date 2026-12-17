---
name: google-docs
description: Write a clean, well formatted document and put it into Google Docs, with links, pictures, line and page breaks, a header and a footer. Use when someone asks for a doc, report, plan, letter or brief to share in Google Docs.
---

# Skill: a formatted document in Google Docs

The Markdown file in the folder is the main copy. Google Docs is the copy for sharing
and comments. Change the file first, then update the doc from it.

## 1. Write it in Markdown

Save it in the folder of the thing it is about (see the map in `AGENTS.md`):
`<folder>/<doc-name>.md`. Pictures go next to it in `<folder>/images/`.

**Text**

- **Title** on top (`#`), then one or two lines: what this is and who it is for.
- **Main point first.** The answer in the first paragraph, details after.
- **Headings** (`##`, `###`) for each part. A reader gets the idea from headings alone.
- **Short paragraphs:** 2 to 4 sentences, one idea each.
- **Lists** for steps and options, **tables** for comparisons and numbers.
- **Bold** only for the few words a reader must not miss.
- **Simple words.** Many readers don't read in their first language.

**Formatting**

| What | How to write it |
| --- | --- |
| Link | `[event page](https://example.com/event)`, never a bare URL |
| Picture | `![Teams at work](images/teams.jpg)` on its own line, png or jpg |
| New paragraph | an empty line |
| Line break inside a paragraph (address, signature) | end the line with `\` |
| Page break before a part | see step 3 |
| Header and footer | see step 3 |

Keep pictures small: about 1600 px wide, jpg for photos. Big pictures make the doc slow
and may not upload.

**Before you share:** check the naughty list in `AGENTS.md`. No personal data,
no secrets, no faces of people who didn't agree.

## 2. Put it into Google Docs

Pick the first way that works. Ask the person before you upload anything: this shares
the content with Google and with whoever gets the link.

**A. Through a Word file (best without any setup).** Needs `pandoc`
(the agent can install it).

```
pandoc <folder>/doc.md --resource-path <folder> -o <folder>/doc.docx
```

Pictures, links, tables and line breaks go inside the `.docx`. Upload it to Google
Drive, then right click, Open with, Google Docs.

**B. Through the Google API (best for docs you update often).** If the team set up
access to Google Drive (a connector, or an OAuth client with the Drive and Docs APIs on),
the agent can do all of it itself:

- upload the Markdown as a new Google Doc: Drive API, file `mimeType`
  `application/vnd.google-apps.document`, content type `text/markdown`.
  Next time, update the same file by its id, so the link stays the same;
- local pictures: Google can't see files on your computer. Put each picture inside the
  text as a `data:image/png;base64,...` address before upload (keep the whole upload
  under 5 MB), or use a public link to the picture;
- then format with the Docs API (`documents.batchUpdate`), see step 3.

Write the doc link at the top of the `.md` file, so the next chat finds it.

**C. Quick, no pictures.** In Google Docs turn on Tools, Preferences,
"Enable Markdown". Copy the text and use Edit, "Paste from Markdown".

## 3. Header, footer and page breaks

Markdown has no header, footer or page break. Add them after the upload.

**With a Word file (way A):** make `reference.docx` once: an empty Word or Google Doc
with your logo in the header and a line in the footer (company, contacts, page number),
downloaded as `.docx`. Keep it next to this skill: `.agents/skills/google-docs/reference.docx`. Then build every doc with it:

```
pandoc doc.md --resource-path <folder> --reference-doc .agents/skills/google-docs/reference.docx -o doc.docx
```

Pandoc takes the header, footer, margins, fonts and colors from it. For a page break,
put this on its own lines in the Markdown:

````
```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```
````

**With the API (way B):** after every upload, in one `batchUpdate`:

- `createHeader` and `createFooter`, then `insertText` into them by their ids;
- a logo: `insertInlineImage` in the header. The picture must have a public link;
- `insertPageBreak` before the headings that start a new page.

Uploading again replaces the whole doc, header and page breaks too, so run this step
after each upload. A page number can't be added through the API: add it by hand
(Insert, Page numbers) or use way A.

## 4. Check it

Open the doc and look at it like the reader will: headings in the outline, every
picture in place, links open, no broken tables, header and footer on every page.
If people left comments in Google Docs, ask the person to paste or export them,
then fix the `.md` file and update the doc.
