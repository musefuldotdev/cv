#let DATE_FORMAT = "[month repr:short] [year]"

#let template(language: "en", region: none, author, body) = {
  set document(
    title: author,
    author: author,
    date: none,
  )
  set page(
    paper: "a4",
    margin: 1.5cm,
  )
  set par(
    leading: 0.5em,
    spacing: 6pt,
  )
  set text(
    lang: language,
    region: region,
    font: "Arial",
    size: 11pt,
  )
  show title: set text(size: 20pt)
  show heading: set text(size: 13pt)
  body
}

#let header(title, ..contacts) = {
  std.title()
  text(size: 13pt, strong(title))
  v(4pt)
  contacts
    .pos()
    .map(contact => link(contact.link, contact.text))
    .join(" | ")
}

#let education(..entries) = {
  heading("Education")
  for entry in entries.pos() {
    v(4pt)
    par(
      strong(entry.title)
        + " | "
        + if entry.at("ongoing", default: false) [Expected]
        + entry.date.display(DATE_FORMAT)
    )
    par(entry.institution)
    parbreak()
    entry.description
  }
}

#let technical_skills(..entries) = {
  heading("Technical Skills")
  v(4pt)
  for entry in entries.pos() {
    par[*#entry.title:* #entry.items.join(", ")]
  }
}

#let projects(..entries) = {
  heading("Projects")
  for entry in entries.pos() {
    v(4pt)
    par(
      strong(entry.title)
        + " | "
        + entry.date.start.display(DATE_FORMAT)
        + [ -- ]
        + if "end" in entry.date {
          entry.date.end.display(DATE_FORMAT)
        } else [Present]
    )
    parbreak()
    entry.description
  }
}

#let awards(..entries) = {
  heading("Awards")
  for entry in entries.pos() {
    v(4pt)
    par(strong(entry.title))
    par(entry.institution)
  }
}

#let certifications(..entries) = {
  heading("Certifications")
  for entry in entries.pos() {
    v(4pt)
    par(strong(entry.title))
    par(entry.institution)
  }
}

#let languages(..entries) = {
  heading("Languages")
  v(4pt)
  entries
    .pos()
    .map(entry => [#entry.name (#entry.proficiency)])
    .join(", ")
}
