"""Writes tests/random.json: names made at random and the answer Python gives for each."""
import json
import random
import unicodedata

random.seed(3492)
SCRIPTS = {
    'arabic': [c for c in range(0x0621, 0x064B) if c != 0x0640] + list(range(0x0660, 0x066A)) + [0x067E, 0x0686, 0x06A9, 0x06AF, 0x06CC],
    'latin': list(range(0x00DF, 0x00F7)) + list(range(0x00F8, 0x0100)) + [c for c in range(0x0101, 0x0180) if unicodedata.category(chr(c)) == 'Ll'],
    'greek': [0x03AC, 0x03AD, 0x03AE, 0x03AF] + list(range(0x03B1, 0x03CF)),
    'cyrillic': list(range(0x0430, 0x0460)),
    'hebrew': list(range(0x05D0, 0x05EB)),
    'devanagari': list(range(0x0915, 0x093A)),
    'thai': list(range(0x0E01, 0x0E2F)),
    'han': list(range(0x4E00, 0x9000)),
    'hangul': list(range(0xAC00, 0xD7A4)),
    'far': list(range(0x20000, 0x2A6DE)),
}
# leave out letters that a domain name never keeps, such as the long s
SCRIPTS = {name: [c for c in chars if unicodedata.normalize('NFKC', chr(c)) == chr(c)] for name, chars in SCRIPTS.items()}
ASCII = [ord(c) for c in 'abcdefghijklmnopqrstuvwxyz0123456789']


def ascii_form(label):
    if all(ord(c) < 128 for c in label):
        return label
    return 'xn--' + label.encode('punycode').decode()


names = []
while len(names) < 400:
    chars = SCRIPTS[random.choice(list(SCRIPTS))]
    mix = random.choice([0, 0, .3, .7])
    label = ''.join(chr(random.choice(ASCII if random.random() < mix else chars)) for _ in range(random.randint(1, 20)))
    if random.random() < .2 and len(label) > 3:
        label = label[:2] + '-' + label[2:]
    # letters that join into another one when they meet
    if unicodedata.normalize('NFKC', label) != label or len(ascii_form(label)) > 63:
        continue
    names.append([label + '.com', ascii_form(label) + '.com', label + '.com'])
    # the same name in capitals has the same answer
    if chars is SCRIPTS['cyrillic'] or chars is SCRIPTS['latin']:
        big = ''.join(c.upper() if len(c.upper()) == 1 and c.upper().lower() == c else c for c in label)
        names.append([big + '.COM', ascii_form(label) + '.com', label + '.com'])

with open('tests/random.json', 'w', encoding='utf-8') as out:
    json.dump(names, out, ensure_ascii=False)
print(len(names), 'names written')
