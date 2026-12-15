FROM registry.cloud.college.ucsb.edu/ucsb/rstudio-base:latest

LABEL maintainer="LSIT Systems <lsitops@ucsb.edu>"

USER root

RUN mamba install -yc conda-forge gluonts orjson pyarrow pytorch-lightning r-astsa r-bsts scikit-image=0.25.2 && \
    /usr/local/bin/fix-permissions "${CONDA_DIR}" || true && \
    mamba clean -afy 

RUN pip install chronos-forecasting pytorch-forecasting pandas

# Workaround for python 3.14 autogluon
# Ref. https://github.com/autogluon/autogluon/issues/5861
RUN git clone https://github.com/celestinoxp/autogluon -b support-python-3.14 --single-branch && cd autogluon && sed -i 's,"onnx>=1.21.0.*,"onnx>=1.21.0"\,,g' tabular/setup.py && pip install autogluon/ core/ timeseries/ common/ features/ tabular/ multimodal/

USER $NB_USER
