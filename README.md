# ODS-API-Upgrade-Scripts

[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/Ed-Fi-Alliance-OSS/ODS-API-Upgrade-Scripts/badge)](https://securityscorecards.dev/viewer/?uri=github.com/Ed-Fi-Alliance-OSS/ODS-API-Upgrade-Scripts)

This repository hosts database upgrade scripts for minor version updates of the ODS API.

## Available Upgrade Paths

The repository currently provides upgrade scripts for the following version transitions:

- [v7.1 to v7.2](./v7.1-to-v7.2/readme.md)
- [v7.2 to v7.3](./v7.2-to-v7.3/readme.md)
- [v7.3.2 to v7.3.3](./v7.3.2-to-v7.3.3/readme.md) (Data Standard v6.1 to v6.2)

Each version upgrade directory contains:
- Database migration instructions and scripts
- Application migration instructions

## Getting Started

1. Identify your current ODS API version
2. Navigate to the appropriate upgrade directory (e.g., `v7.2-to-v7.3`) listed above
3. Follow the instructions in the version-specific readme files
4. Review and execute the migration scripts in the outlined order

## See also
* For more information about the ODS API, go to [Ed-Fi
  Docs](https://docs.ed-fi.org/).
* For ODS API source code see the
  [Ed-Fi-ODS](https://github.com/Ed-Fi-Alliance-OSS/Ed-Fi-ODS) and
  [Ed-Fi-ODS-Implementation](https://github.com/Ed-Fi-Alliance-OSS/Ed-Fi-ODS-Implementation) repositories.
* To submit an Issue go to [Ed-Fi Community Hub](https://success.ed-fi.org).

## Legal Information

Copyright (c) 2021 Ed-Fi Alliance, LLC and contributors.

Licensed under the [Apache License, Version 2.0](LICENSE) (the "License").

Unless required by applicable law or agreed to in writing, software distributed
under the License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
CONDITIONS OF ANY KIND, either express or implied. See the License for the
specific language governing permissions and limitations under the License.

See [NOTICES](NOTICES.md) for additional copyright and license notifications.
