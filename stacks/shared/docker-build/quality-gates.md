# Docker Build Quality Gates

This pack is advisory-only by default because container layouts vary across
projects. The executable contract is documentation plus a checklist, not a
generic runnable job. Treat these checks as the baseline to customize:

- build the intended image or images from explicit Dockerfile paths
- verify the expected build context and target stage
- smoke-test that the image can start or load its main process
- keep deployment-specific registry push logic outside the generic quality gate
