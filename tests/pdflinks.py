"""Prints the links of a PDF, one on a line, and checks them against a list."""
import sys

from pypdf import PdfReader

found = []
for page in PdfReader(sys.argv[1]).pages:
    for note in page.get('/Annots') or []:
        action = note.get_object().get('/A')
        if action and '/URI' in action.get_object():
            uri = action.get_object()['/URI']
            found.append(uri.decode('latin-1') if isinstance(uri, bytes) else str(uri))
wanted = [line.rstrip('\n') for line in open(sys.argv[2], encoding='utf-8') if line.strip()]
print('\n'.join(found))
missing = [w for w in wanted if w not in found]
extra = [f for f in found if f not in wanted]
if missing or extra:
    sys.exit('missing: %s\nnot expected: %s' % (missing, extra))
