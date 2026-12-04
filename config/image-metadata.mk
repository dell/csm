# Copyright © 2026 Dell Inc. or its subsidiaries. All Rights Reserved.
#
# Dell Technologies, Dell and other trademarks are trademarks of Dell Inc.
# or its subsidiaries. Other trademarks may be trademarks of their respective
# owners.

# Shared image metadata handling for component image Makefiles.
#
# The caller may provide IMAGE_METADATA_REQUIRED for image families with
# multiple component-specific versions. Normal images use VERSION and RELEASE.

IMAGE_VERSION_ARG ?= $(patsubst v%,%,$(IMAGE_VERSION))
IMAGE_RELEASE_ARG ?= $(patsubst v%,%,$(IMAGE_RELEASE))
IMAGE_METADATA_REQUIRED ?= $(IMAGE_VERSION_ARG) $(IMAGE_RELEASE_ARG)

# Image builds require metadata. Binary-only Docker stages do not resolve it.
ifneq ($(filter images image image-build-%,$(MAKECMDGOALS)),)
ifeq ($(wildcard $(RELEASE_CONFIG)),)
$(error Failed to resolve image metadata: RELEASE_CONFIG='$(RELEASE_CONFIG)' does not exist)
endif
ifeq ($(strip $(IMAGE_METADATA_REQUIRED)),)
$(error Failed to resolve IMAGE_VERSION or IMAGE_RELEASE; ensure yq is installed, RELEASE_CONFIG='$(RELEASE_CONFIG)' is valid, and the component/image mapping exists)
endif
endif
