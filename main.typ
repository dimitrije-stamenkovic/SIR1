#import "template.typ": template
#import "utils.typ": todo, mid-fig

#let title = "Explainable Artificial Intelligence"
#let thesis_type = "Seminarski rad"
#let author = "Dimitrije Stamenković, 1495/2023"
#let advisors = (
  "Prof. Dr. Aleksandar Stanimirović",
)
#let department = "Elektronski Fakultet u Nisu, Univerzitet u Nisu"

#show: doc => template(
  title,
  thesis_type,
  author,
  advisors,
  department,
  doc
)

#set cite(style: "chicago-author-date")
#show link: underline

#include "introduction.typ"
#include "background/main.typ"
#include "lime/main.typ"
#include "shap/main.typ"
#include "counterfactuals/main.typ"
#include "lrp/main.typ"
#include "conclusion.typ"
