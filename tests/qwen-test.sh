#!/bin/bash
#LiteLLM -> vLLM -> Qwen

kubectl port-forward svc/vllm -n vllm 8000:8000

curl http://localhost:4000/v1/chat/completions \
-H "Authorization: Bearer <sk-litellm-master-key>" \
-H "Content-Type: application/json" \
-d '{
  "model":"qwen",
  "messages":[
    {
      "role":"user",
      "content":"hello"
    }
  ]
}'
