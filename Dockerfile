FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y build-essential dotnet8 libz-dev

RUN rm -rf /var/cache/apt/archives /var/lib/apt/lists/*


COPY libomtnet/ /root/libomtnet

WORKDIR /root/libomtnet
RUN dotnet build libomtnet.sln -c Release


COPY libomt/ /root/libomt

# or arm64
ENV ARCH=x64
WORKDIR /root/libomt
RUN dotnet publish libomt.sln -r linux-$ARCH -c Release

RUN mkdir /out
RUN cp bin/Release/*/*/publish/* /out/

WORKDIR /root
