FROM scratch

COPY resources/ /usr/local/share/ai-harness-improvements-mixin/

ENV OPENCODE_DB=/home/agent/.local/share/opencode-history/opencode.db
