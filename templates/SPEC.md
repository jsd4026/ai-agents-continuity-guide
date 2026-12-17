# Specification: [Project or release name]

Version: [n]. Every requirement has an ID and a pass/fail acceptance test. Don't use vague words ("fast", "easy", "good").

## Requirements
| ID | Requirement | Acceptance test (PASS when...) |
|---|---|---|
| S-001 | Example: Users can export their data as CSV. | Given 3 saved records, when the user clicks Export, a CSV with a header and exactly 3 rows downloads. |
| S-002 | Example: The search returns results within 2 seconds for 10,000 records. | The timed test over 10,000 seeded records completes under 2.0 s in 5 of 5 runs. |

## Non-negotiable constraints
- [Constraint, with the decision ID it comes from]

## Out of scope / Do not build
- [Item]

## To confirm (open; not guessed)
- [Question, with an owner]
