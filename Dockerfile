FROM rapidsai/base:26.12-cuda13

COPY requirements-docker.txt .
RUN conda install --yes --file requirements-docker.txt

COPY . floodml
WORKDIR /home/rapids/floodml
CMD /bin/bash
