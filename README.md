# action-abuild

GitHub Action that builds Alpine Linux packages

## Usage

See [action.yml](./action.yml) for comprehensive list of options.

```yaml
name: "Build Alpine package"
on:
  schedule:
  - cron: "0 0 * * *"

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
    - name: Check out aports
      uses: actions/checkout@master
    - name: Try building the new release version
      id: abuild
      uses: acj/action-abuild@v1
      with:
        package_path: "main/curl"
        release_version: "1.2.3"
    - name: Show where the packages landed
      run: echo "Built packages in ${{ steps.abuild.outputs.packages_dir }}"
```
