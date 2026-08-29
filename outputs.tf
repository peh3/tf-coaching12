output "invoke_url" {
  value = trimsuffix(aws_apigatewayv2_stage.default.invoke_url, "/")
}

output "custom_domain_url" {
  value       = "https://${local.custom_domain_name}"
  description = "Friendly Custom Domain Invoke URL"
}
/*
resource "local_file" "send_requests" {
  filename        = "${path.module}/${local.name_prefix}_send_requests.sh"
  file_permission = "0755"

  content = <<-EOF
#!/bin/bash

INVOKE_URL="${aws_apigatewayv2_stage.default.invoke_url}"

echo "Testing API at: $INVOKE_URL"

# 1. Add movie (PUT)
echo -e "\n1. Adding movie for 2013..."
curl -s -X PUT \
  -H "Content-Type: application/json" \
  -d '{"year": "2013", "title": "The Amazing Spider"}' \
  "$${INVOKE_URL}/topmovies"
echo ""

# 2. Get all movies (GET)
echo -e "\n2. Fetching all movies..."
curl -s "$${INVOKE_URL}/topmovies"
echo ""

# 3. Get movie by year (GET)
echo -e "\n3. Fetching movie for 2013..."
curl -s "$${INVOKE_URL}/topmovies/2013"
echo ""

# 4. Delete movie (DELETE)
echo -e "\n4. Deleting movie for 2013..."
curl -s -X DELETE "$${INVOKE_URL}/topmovies/2013"
echo ""
EOF
}
*/