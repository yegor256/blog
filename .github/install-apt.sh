#!/usr/bin/env bash

# SPDX-FileCopyrightText: Copyright (c) 2014-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

set -ex -o pipefail

apt-get update --yes --fix-missing

apt-get install --yes --no-install-recommends \
    aspell=* aspell-en=* \
    graphviz=* gnuplot=* \
    s3cmd=* \
    liblapack-dev=* \
    cmake=* \
    libxml2-utils=* \
    shellcheck=* \
    default-jre-headless=*
apt-get clean
rm -rf /var/lib/apt/lists/*

mkdir -p /usr/local/share/plantuml
curl --fail --silent --show-error --location \
    --output /usr/local/share/plantuml/plantuml.jar \
    https://github.com/plantuml/plantuml/releases/download/v1.2026.10/plantuml-1.2026.10.jar
printf '#!/usr/bin/env bash\nexec java -jar /usr/local/share/plantuml/plantuml.jar "$@"\n' \
    > /usr/local/bin/plantuml
chmod +x /usr/local/bin/plantuml

plantuml -version
aspell --version
gnuplot --version
cmake --version
shellcheck --version
