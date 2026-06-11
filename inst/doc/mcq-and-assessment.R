## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>")

## ----eval=FALSE---------------------------------------------------------------
# library(tutorizeR)
# 
# work_dir <- file.path(tempdir(), "tutorizeR-assessment")
# source_file <- file.path(work_dir, "lesson.qmd")
# 
# tutorize(source_file, output_dir = work_dir, assessment = "code")
# tutorize(source_file, output_dir = work_dir, assessment = "mcq")
# tutorize(source_file, output_dir = work_dir, assessment = "both")

## ----eval=FALSE---------------------------------------------------------------
# library(tutorizeR)
# 
# example_dir <- system.file("examples", "example_course_module", package = "tutorizeR")
# work_dir <- file.path(tempdir(), "tutorizeR-assessment")
# dir.create(work_dir, recursive = TRUE, showWarnings = FALSE)
# file.copy(file.path(example_dir, "lesson-source.qmd"), work_dir, overwrite = TRUE)
# file.copy(file.path(example_dir, "student_activity.csv"), work_dir, overwrite = TRUE)
# 
# qb <- load_question_bank(file.path(example_dir, "question-bank"))
# 
# report <- tutorize(
#   input = file.path(work_dir, "lesson-source.qmd"),
#   output_dir = work_dir,
#   assessment = "both",
#   question_bank = qb,
#   mcq_source = "mixed",
#   overwrite = TRUE,
#   verbose = FALSE
# )
# 
# print(report$mcq)

## ----eval=FALSE---------------------------------------------------------------
# lines <- readLines(report$output_file)
# any(grepl("learnr::question", lines, fixed = TRUE))

