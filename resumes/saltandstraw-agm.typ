#import "../src/lib.typ": cv
#import "../src/meta.typ": importModules, makeMeta
#import "../modules/experience.typ": experience
#import "../modules/skills.typ": skills

#let metadata = makeMeta("saltandstraw-agm-metadata.toml")

#show: cv.with(metadata)

#experience(
  metadata,
  title: "Food Service & Leadership",
  only: (
    "shift-coordinator",
    "house-manager",
    "student-ambassador",
    "concessions",
  ),
)
#experience(
  metadata,
  title: "Additional Experience",
  only: ("developer-relations", "voiceover"),
)
#skills(metadata)
#importModules(("education",))
