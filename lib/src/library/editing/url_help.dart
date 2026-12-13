const String updateUrlsHelp = '''
The Update URLs feature works by replacing the beginning of URLs, or even entire URLs, of "Old prefix" with "New prefix"

You can enter multiple old prefixes by separating them with the | pipe symbol
In Settings you can create Update URLs presets which will then be available here

Using single old prefix:
• Old prefix: http://pastebin.com/raw.php?i=
• New prefix: https://pastebin.com/raw/

If your mod contains: http://pastebin.com/raw.php?i=1234, http://pastebin.com/raw.php?i=example
They will be updated to: https://pastebin.com/raw/1234, https://pastebin.com/raw/example

Using multiple old prefixes:
• Old prefixes: http://pastebin.com/raw.php?i=|http://pastebin.com/raw/|http://pastebin.com/
• New prefix: https://pastebin.com/raw/

If your mod contains: http://pastebin.com/raw.php?i=abcd, http://pastebin.com/raw/5678, http://pastebin.com/example2
They will be updated to: https://pastebin.com/raw/abcd, https://pastebin.com/raw/5678, https://pastebin.com/raw/example2''';
const String updateUrlsInstruction = '''
You can enter multiple old prefixes by separating them with the | pipe symbol

For example: http://pastebin.com/raw.php?i=|http://pastebin.com/raw/|http://pastebin.com/
There must be exactly one new prefix, for example: https://pastebin.com/raw/''';
