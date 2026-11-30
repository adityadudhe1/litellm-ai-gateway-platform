#!/bin/bash

curl http://localhost:4000/v1/models \
-H "Authorization: Bearer <sk-litellm-master-key>"

#Expected:
#{
#  "id":"qwen"
#}
#{
#  "id":"gpt-4.1-nano"
#}
