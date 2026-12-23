// Every ASCII form the package writes, compared with what it must be.
#import "/src/lib.typ": *
#import "/src/address.typ": parse

#let is(typed, wanted) = assert.eq(to-ascii(typed), wanted)
#is("example.com", "example.com")
#is("Example.COM", "example.com")
#is("example.com.", "example.com.")
#is("موقع.مصر", "xn--4gbrim.xn--wgbh1c")
#is("رسيل.السعودية", "xn--wgbe5cxa.xn--mgberp4a5d4ar")
#is("اتصالات.امارات", "xn--mgbaakc7dvf.xn--mgbaam7a8h")
#is("عربي-هوست.com", "xn----0mchzm6a9gip.com")
#is("bücher.example", "xn--bcher-kva.example")
#is("BÜCHER.example", "xn--bcher-kva.example")
#is("bu\u{308}cher.example", "xn--bcher-kva.example")
#is("ПРЕЗИДЕНТ.РФ", "xn--d1abbgf6aiiy.xn--p1ai")
#is("ελλάδα.ελ", "xn--hxakic4aa.xn--qxam")
#is("例え。テスト", "xn--r8jz45g.xn--zckzah")
#is("straße.de", "xn--strae-oqa.de")
#is("\u{200F}موقع.مصر\u{200F}", "xn--4gbrim.xn--wgbh1c")

#let is(typed, wanted) = assert.eq(idn-url(typed), wanted)
#is("موقع.مصر", "https://xn--4gbrim.xn--wgbh1c")
#is("https://موقع.مصر/", "https://xn--4gbrim.xn--wgbh1c/")
#is("HTTPS://موقع.مصر:8443/a?b=c#d", "https://xn--4gbrim.xn--wgbh1c:8443/a?b=c#d")
#is("موقع.مصر:8443", "https://xn--4gbrim.xn--wgbh1c:8443")
#is("https://موقع.مصر/من-نحن", "https://xn--4gbrim.xn--wgbh1c/%D9%85%D9%86-%D9%86%D8%AD%D9%86")
#is("https://example.com/a%20b/%D9%85", "https://example.com/a%20b/%D9%85")
#is("https://example.com/a_b/~me/#x", "https://example.com/a_b/~me/#x")
#is("https://example.com/a b", "https://example.com/a%20b")
#is("https://example.com/?q=€&r=👋", "https://example.com/?q=%E2%82%AC&r=%F0%9F%91%8B")
#is("https://example.com/@موقع", "https://example.com/@%D9%85%D9%88%D9%82%D8%B9")
#is("https://me@موقع.مصر/", "https://me@xn--4gbrim.xn--wgbh1c/")
#is("https://[2001:db8::1]:8443/x", "https://[2001:db8::1]:8443/x")
#is("info@موقع.مصر", "mailto:info@xn--4gbrim.xn--wgbh1c")
#is("mailto:info@موقع.مصر?subject=سؤال", "mailto:info@xn--4gbrim.xn--wgbh1c?subject=%D8%B3%D8%A4%D8%A7%D9%84")
#is("معلومات@موقع.مصر", "mailto:%D9%85%D8%B9%D9%84%D9%88%D9%85%D8%A7%D8%AA@xn--4gbrim.xn--wgbh1c")
#assert.eq(idn-url("موقع.مصر", scheme: "http"), "http://xn--4gbrim.xn--wgbh1c")

#let is(typed, wanted) = assert.eq(to-unicode(typed), wanted)
#is("xn--4gbrim.xn--wgbh1c", "موقع.مصر")
#is("XN--4GBRIM.xn--wgbh1c", "موقع.مصر")
#is("www.xn--bcher-kva.example", "www.bücher.example")
// not Punycode, or not the way anybody would write it
#is("xn--99999999999.com", "xn--99999999999.com")
#is("xn--abc-.com", "xn--abc-.com")
#is("xn--.com", "xn--.com")
#is("example.com", "example.com")

// Names made at random, and the answer Python gives
#let names = json("random.json")
#assert(names.len() >= 400)
#for (typed, ascii, plain) in names {
  assert.eq(to-ascii(typed), ascii)
  assert.eq(to-unicode(ascii), plain)
}
#names.len() names
