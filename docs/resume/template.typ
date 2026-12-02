#let resume(
  author: "",
  location: "",
  contacts: (),
  accent: rgb("#1F3A5F"),
  ink: rgb("#1A1A1A"),
  muted: rgb("#555555"),
  font: ("Inter", "Noto Sans CJK TC"),
  body,
) = {
  set document(author: author, title: author + " Resume")
  set text(font: font, size: 10pt, lang: "en", fill: ink, ligatures: false, hyphenate: false)
  set page(paper: "a4", margin: 0.5in)
  set par(justify: false, leading: 0.6em)
  set list(spacing: 0.8em)
  show heading.where(level: 2): set block(above: 1.5em)

  show link: it => box(text(fill: accent, it))

  show heading.where(level: 2): it => [
    #set text(fill: accent, size: 11pt, weight: 700)
    #pad(top: 0pt, bottom: -10pt, it.body)
    #line(length: 100%, stroke: 0.8pt + accent)
  ]

  text(size: 20pt, weight: 700, fill: accent, author)
  h(1fr)
  text(size: 9pt, fill: muted, location)
  v(-0.3em)
  text(size: 9pt, fill: muted, contacts.join(" · "))
  v(0.2em)

  body
}

#let job(title: "", company: "", location: "", dates: "") = [
  #strong(title) #h(1fr) #dates \
  #text(weight: 600, company) #h(1fr) #text(fill: rgb("#555555"), location)
]

#let proj(name, repo, stack, dates) = [
  #strong(link("https://github.com/" + repo, name)) | #emph(stack) #h(1fr) #dates
]
