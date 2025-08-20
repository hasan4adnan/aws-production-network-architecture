# Hosted Zone (örnek domain: myproject.com)
resource "aws_route53_zone" "primary" {
  name = "myproject.com"

  tags = {
    Name = "myproject-zone"
  }
}

# A Record → CloudFront Distribution
resource "aws_route53_record" "app_record" {
  zone_id = aws_route53_zone.primary.zone_id
  name    = "app.myproject.com"
  type    = "A"

  alias {
    name                   = aws_cloudfront_distribution.cf_dist.domain_name
    zone_id                = aws_cloudfront_distribution.cf_dist.hosted_zone_id
    evaluate_target_health = false
  }
}
