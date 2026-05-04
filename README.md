# bracken
Source-built `bracken` container.

## Quick Usage

```bash
# Pull the image
docker pull docker.io/picotainers/bracken:latest

# Run the tool
docker run --rm docker.io/picotainers/bracken:latest bracken -h
```

## Additional Example

```bash
docker run --rm -v "$(pwd):/data" docker.io/picotainers/bracken:latest bracken -h
```
