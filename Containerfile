FROM registry.cloud.college.ucsb.edu/ucsb/rstudio-base:latest

LABEL maintainer="LSIT Systems <lsitops@ucsb.edu>"

USER root

RUN mamba install -yc conda-forge gluonts orjson pyarrow pytorch-lightning r-astsa r-bsts

RUN pip install chronos-forecasting pytorch-forecasting pandas

# Workaround for python 3.14 autogluon
# Ref. https://github.com/autogluon/autogluon/issues/5861
RUN pip install -U uv && git clone https://github.com/autogluon/autogluon && cd autogluon && uv sync --all-extras --index https://download.pytorch.org/whl/cpu || ./full_install.sh

USER $NB_USER
