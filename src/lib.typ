/*
 * Entry point for the package
 */

/* Packages */
#import "./cv.typ": *
#import "./letter.typ": *
#import "./utils/lang.typ": isNonLatin
#import "./utils/styles.typ": fs, latinFontList, latinHeaderFont, overwriteFonts

/// Resolve the (regularFonts, headerFont) pair for a given metadata.
/// Applies the metadata's [layout.fonts] override if present, then injects
/// a non-Latin font into both lists when the language requires it.
#let _resolveFonts(metadata) = {
  let resolved = overwriteFonts(metadata, latinFontList, latinHeaderFont)
  let regularFonts = resolved.regularFonts
  let headerFont = resolved.headerFont
  if isNonLatin(metadata.language) {
    let nl = metadata.lang.non_latin.font
    regularFonts.insert(2, nl)
    headerFont = nl
  }
  (regularFonts: regularFonts, headerFont: headerFont)
}

// Maximum additions to the existing section, entry, and credit-row gaps.
#let _sectionSpread = 8pt
#let _entrySpread = 6pt
#let _creditSpread = 1.5pt

#let _spreadCv(scale, body) = {
  show <cv-section-gap>: gap => context {
    if counter(<cv-section-gap>).get().first() > 1 {
      v(gap.amount + scale * _sectionSpread)
    } else {
      gap
    }
  }
  show <cv-entry-gap>: gap => v(gap.amount + scale * _entrySpread)
  show <cv-credits>: set table(row-gutter: scale * _creditSpread)
  body
}

#let _breatheCv(body) = context {
  let end = query(<cv-body-end>)
  let scale = none
  if end.len() == 1 {
    let marker = end.first()
    let pos = marker.location().position()
    if marker.value != none {
      // Keep the decision from the natural layout, not the expanded endpoint.
      // Fall back to the original flow if something still pushes the body down.
      scale = if pos.page == 1 and pos.y <= 735pt { marker.value } else { 0 }
    } else {
      scale = 0
      if pos.page == 1 and pos.y < 710pt {
        // Read actual, naturally paginated content. Each tagged gap contributes
        // at most its cap, so there is no need to measure or reflow a copy.
        let sectionGaps = calc.max(0, query(<cv-section-gap>).len() - 1)
        let entryGaps = query(<cv-entry-gap>).len()
        let creditGaps = query(<cv-credits>)
          .map(tab => {
            calc.max(0, tab.children.len() / tab.columns.len() - 1)
          })
          .sum(default: 0)
        let capacity = (
          sectionGaps * _sectionSpread
            + entryGaps * _entrySpread
            + creditGaps * _creditSpread
        )
        if capacity > 0pt { scale = calc.min(1, (720pt - pos.y) / capacity) }
      }
    }
  }
  if scale != none and scale > 0 { _spreadCv(scale, body) } else { body }
  [#std.metadata(scale)<cv-body-end>]
}

/* Layout */
#let cv(
  metadata,
  profilePhoto: image("./avatar.png"),
  breathe: true,
  doc,
) = {
  let fonts = _resolveFonts(metadata)
  let noFooter = sys.inputs.at("no_footer", default: "false") == "true"

  set text(font: fonts.regularFonts, weight: "regular", size: fs(10pt))
  set align(left)
  set page(
    paper: "us-letter",
    margin: (left: 1.4cm, right: 1.4cm, top: 1.3cm, bottom: 1.3cm),
    footer: if noFooter { none } else { _cvFooter(metadata) },
  )

  let header = if metadata.layout.header.at("display_header", default: true) {
    _cvHeader(
      metadata,
      profilePhoto,
      fonts.headerFont,
      regularColors,
      awesomeColors,
    )
  }
  if breathe and not noFooter {
    _breatheCv({
      header
      doc
    })
  } else {
    header
    doc
  }
}

#let coverLetter(
  metadata,
  profilePhoto: image("./avatar.png"),
  doc,
) = {
  let fonts = _resolveFonts(metadata)

  set text(font: fonts.regularFonts, weight: "regular", size: fs(11pt))
  set align(left)
  set page(
    paper: "us-letter",
    margin: (left: 1.4cm, right: 1.4cm, top: 1.1cm, bottom: 1.1cm),
    footer: _coverLetterFooter(metadata),
  )
  set par(leading: 0.75em, spacing: 1.4em)

  _cvHeader(
    metadata,
    profilePhoto,
    fonts.headerFont,
    regularColors,
    awesomeColors,
  )
  doc
}

#let letter(
  metadata,
  doc,
  myAddress: "Your Address Here",
  recipientName: "Company Name Here",
  recipientAddress: "Company Address Here",
  date: datetime.today().display(),
  subject: "Subject: Hey!",
  signature: "",
) = {
  let fonts = _resolveFonts(metadata)

  set text(font: fonts.regularFonts, weight: "regular", size: fs(9pt))
  set align(left)
  set page(
    paper: "us-letter",
    margin: (left: 1.4cm, right: 1.4cm, top: .8cm, bottom: .4cm),
    footer: letterHeader(
      myAddress: myAddress,
      recipientName: recipientName,
      recipientAddress: recipientAddress,
      date: date,
      subject: subject,
      metadata: metadata,
      awesomeColors: awesomeColors,
    ),
  )
  set text(size: fs(12pt))

  doc

  if signature != "" {
    letterSignature(signature)
  }
}
