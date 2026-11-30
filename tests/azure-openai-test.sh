#!/bin/bash
#LiteLLM -> Azure OpenAI -> GPT-4.1-nano

curl http://localhost:4000/v1/chat/completions \
-H "Authorization: Bearer <sk-litellm-master-key>" \
-H "Content-Type: application/json" \
-d '{
  "model":"gpt-4.1-nano",
  "messages":[
    {
      "role":"user",
      "content":"hello"
    }
  ]
}'
