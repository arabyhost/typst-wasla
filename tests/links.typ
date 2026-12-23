// The links of a finished PDF; tests/links.txt holds what each of them must be.
#import "/src/lib.typ": *
#idn-link("موقع.مصر")
#idn-link("https://bücher.example/über-uns?a=1&b=2#top", show-as: "both")
#idn-link("info@موقع.مصر", show-as: "ascii")
#idn-link("موقع.مصر", body: [our website], scheme: "http")

#show link: idn-target
#link("https://例え.テスト/a_b")
#link("https://موقع.مصر/من-نحن")[about us]
#link("https://typst.app")
#link("tel:+442079460958")
#link(<end>)[the end]
= End <end>
