---
name: screenshot
description: Take a screenshot of a web page or a screen to use as an example in a doc, a deck or a chat. Use when someone says "take a screenshot", "show how it looks", or needs a picture of a page.
---

# Skill: screenshots for examples

## Where to save

Save pictures next to the work they belong to (see the map in `AGENTS.md`): `<folder>/images/`.
Name files by what they show and the date: `event-page-2026-12-17.png`.

## A web page

Use Playwright with the Chrome already on the computer (nothing big to download):

```
npx playwright screenshot --channel chrome --viewport-size "1440,900" --wait-for-timeout 2000 https://example.com <folder>/images/page.png
```

- whole page, not only the first screen: add `--full-page`;
- how it looks on a phone: replace the size with `--device "iPhone 13"`;
- dark mode: add `--color-scheme dark`.

If Playwright doesn't work, use Chrome headless:

- Mac: `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --window-size=1440,900 --screenshot=page.png https://example.com`
- Windows: the same with `"C:\Program Files\Google\Chrome\Application\chrome.exe"`

Some agents have their own browser tool: if yours does, you can use it instead.

## A page behind a login, or an app on the screen

The agent can't see it. Ask the person to take the screenshot:

- Mac: `Cmd + Shift + 4`, then select the area (`Cmd + Shift + 5` for more options);
- Windows: `Win + Shift + S`.

Then ask them to drop the file into the folder, and move it to the right place.

## Before you use it

- **Look at the picture yourself.** Open the file and check it shows what was asked:
  no cookie banner on top, no half-loaded page, nothing cut off.
- **Naughty list.** Names, emails, phone numbers, prices for clients, private
  messages: blur or crop them before the picture goes into a doc or to git.
  If you can't, tell the person and don't add the picture.
