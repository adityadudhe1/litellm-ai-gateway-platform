#!/bin/bash
#LiteLLM Fallback
#Qwen -> GPT-4.1-nano

kubectl scale deployment vllm --replicas=0 -n vllm

echo "Scale down vLLM before running this test"

curl -v http://localhost:4000/v1/chat/completions \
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
