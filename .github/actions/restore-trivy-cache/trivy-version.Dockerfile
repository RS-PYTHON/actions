# Copyright 2023-2026 Airbus, CS Group
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Version of Trivy used by all the Trivy scans of the RS-PYTHON projects.
#
# This file is never built, hence its explicit name: it only declares the Trivy version so that Dependabot
# (`docker` ecosystem, see .github/dependabot.yml) opens a pull request for each new Trivy release.
# The restore-trivy-cache action reads the tag below and returns it in its `trivy-version` output,
# which is passed to the `version` input of aquasecurity/trivy-action.
FROM aquasec/trivy:0.76.2

# Only to satisfy the Trivy (DS-0002, DS-0026) and SonarQube (docker:S6471) checks of Dockerfiles
USER nobody
HEALTHCHECK NONE
