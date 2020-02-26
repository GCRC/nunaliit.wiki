**Note: This is currently a work in progress**

# Table of Contents
1. [Guidelines](#guidelines)
2. [Issue Tracking](#issue-tracking)
3. [GitHub Flow](#github-flow)

# Guidelines

The following lightweight rules and processes are designed to ensure quality and consistency in developing the Nunaliit framework. These practices were taken from a variety of organizations who are getting things done well.

## Code Style Guidelines

1. When indenting, use tabs not spaces in all file formats.
2. Function names with a `_` prefix imply that the function is private (i.e. not to be used outside of that class).
3. Variables which represent jQuery selections are prefixed with a `$`. e.g. `var $foobar = $('#foobar')`.
4. When adding class names and ids to HTML elements using JavaScript, use snake case. e.g. `<div class="foo_bar">`
5. When creating lists of object properties, a comma should be at the start of the line beginning on the second list item.
```javascript
var foo = {
	a: 1
	,b: 'two'
	,c: true
}
```
6. When defining css style rules avoid defining them inline, instead try to break out the styling into an existing or new css document.

TODO

# Issue Tracking

Issues are organized using `Labels` and `Milestone`.

## Labels

Typically an issue is a `Bug` or an `Enhancement`, but there are other labels that can be applied.

Use the label `Important` to identify an issue that is critical to a milestone.  These issues should be worked on first.  __Use sparingly.__

## Milestones

Milestones are used to assign issues to releases (e.g., `2.2.9`). This is used for planning, and for developers to choose issues  on the upcoming release. 

## Creating Issues

Issues should be reasonably manageable in size, for the sake of frequent

Ideally a single issue won't be an epic.  If you have an epic issue, create a parent issue and add a task list that links to all the issues within the epic.  For example, in an epic issue, do the following:
```
[ ] Create requirements #1230
[ ] Database upgrades #1231
[ ] Design and implement UI changes #1232
```
# GitHub Flow

A work flow for using working on issues, from GitHub (more info:  https://guides.github.com/introduction/flow/).

1. _**Choose an issue**_ to work on.
1. _**Create a branch**_ off `master`.  Give it a descriptive name, like `refactor-authentication` or `add-atlas-document`.
1. _**Commit frequently**_, and push these commits to remote so you are backing up your work.  Always include the issue number and a useful commit message (e.g., `fix #123 Add atlas schema for future atlas document`).
1. _**Open a pull request**_, add two developers as reviewers.  Code reviews should encourage and capture discussions about the code and design, in addition to identifying coding style issues, or missing unit tests.
1. _**Merge into master**_. Once all reviewers are satisfied and your branch passes tests, the pull request can be merged into master.