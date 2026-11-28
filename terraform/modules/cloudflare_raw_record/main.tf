terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

locals {
  split_raw_record = split(" ", var.raw_record)

  # Amplify returns FQDNs with a trailing dot, strip it so the checks below
  # compare clean names.
  raw_name = trimsuffix(local.split_raw_record[0], ".")
  type     = local.split_raw_record[1]
  content  = local.split_raw_record[2]

  # cloudflare_dns_record (v5) requires name to be the full FQDN: the API
  # returns FQDNs, so "@" and bare labels show a diff on every plan.
  # Amplify returns the apex name as empty and other names as a bare label
  # or a full hostname, so normalise here: empty -> the zone apex, a name
  # already ending with the zone -> as-is, bare label -> label.zone.
  name = (
    local.raw_name == "" ? var.zone_name :
    endswith(local.raw_name, var.zone_name) ? local.raw_name :
    "${local.raw_name}.${var.zone_name}"
  )
}

resource "cloudflare_dns_record" "dns_record" {
  zone_id = var.zone_id
  name    = local.name
  content = local.content
  type    = local.type
  ttl     = 1
}

moved {
  from = cloudflare_record.dns_record
  to   = cloudflare_dns_record.dns_record
}
