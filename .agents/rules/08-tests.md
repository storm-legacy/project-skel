# Tests

- Write tests for all new and changed code in the same change.
- When SonarQube is configured, coverage of new code must meet the coverage condition of the project's quality gate. Run `mise run sonar`, then read the gate and coverage from `mise run sonar-issues`. Meet the condition even when the gate ignores it for a small change.
- When SonarQube is not configured, keep coverage of new code at 80% or more, measured with the project's coverage tool.
