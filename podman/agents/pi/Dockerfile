FROM localhost/dev-base
LABEL local.project="dev-agents"

#
# Pi Coding Agent
#
ARG PI_VERSION=latest

RUN npm install -g @earendil-works/pi-coding-agent@${PI_VERSION} && pi --version

RUN mkdir -p /workspace /home/node/.pi/agent \
    && chown -R node:node /workspace /home/node/.pi

ENV HOME=/home/node
ENV PI_CODING_AGENT_DIR=/home/node/.pi/agent

#
# Container use
#
USER node
WORKDIR /workspace
ENTRYPOINT ["pi"]
