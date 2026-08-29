 locals {
  # Example: peh3.sctp-sandbox.com or peh3-api.sctp-sandbox.com
  custom_domain_name = "${local.name_prefix}.sctp-sandbox.com"
  hosted_zone_name   = "sctp-sandbox.com"
}

data "aws_route53_zone" "zone" {
   name = local.hosted_zone_name
 }

 module "acm" {
   source  = "terraform-aws-modules/acm/aws"
   version = "~> 4.0"

#   domain_name       = "${local.name_prefix}.sctp-sandbox.com"
   domain_name       = local.custom_domain_name
   zone_id           = data.aws_route53_zone.zone.zone_id
   validation_method = "DNS"
 }

 resource "aws_apigatewayv2_api_mapping" "http_api" {
   api_id      = aws_apigatewayv2_api.http_api.id
   domain_name = aws_apigatewayv2_domain_name.http_api.id
   stage       = aws_apigatewayv2_stage.default.id
 }

 resource "aws_apigatewayv2_domain_name" "http_api" {
   #domain_name = "${local.name_prefix}.sctp-sandbox.com"
    domain_name = local.custom_domain_name

   domain_name_configuration {
     certificate_arn = module.acm.acm_certificate_arn
     endpoint_type   = "REGIONAL"
     security_policy = "TLS_1_2"
   }
 }

 resource "aws_route53_record" "http_api" {
   name    = local.name_prefix
   #name    = aws_apigatewayv2_domain_name.http_api.domain_name
   type    = "A"
   zone_id = data.aws_route53_zone.zone.zone_id

   alias {
     name                   = aws_apigatewayv2_domain_name.http_api.domain_name_configuration[0].target_domain_name
     zone_id                = aws_apigatewayv2_domain_name.http_api.domain_name_configuration[0].hosted_zone_id
     evaluate_target_health = true
   }
 }