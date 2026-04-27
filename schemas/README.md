# Schemas

## Why This Folder Exists

Schemas describe the expected shape of project configuration files.

## What Goes Here

- JSON Schema files for checked-in YAML or JSON configuration
- validation rules used by scripts and editors

## What Uses It

`project.manifest.yaml`, editor tooling, and validation scripts use these files
to catch configuration mistakes early.

## How It Improves Quality

Schemas make configuration less ambiguous. They help students find spelling,
format, and missing-field errors before those errors break scripts.

## Student Notes

Most students should read schemas only when a manifest error is confusing.
Change schemas only when the configuration format itself changes.

## Related

- [Project manifest](../project.manifest.yaml): the main file these schemas help
  validate.
- [Scripts](../scripts/README.md): validation commands use these schemas.
- [Stack notes](../stacks/custom/README.md): stack choices referenced by the
  manifest.
