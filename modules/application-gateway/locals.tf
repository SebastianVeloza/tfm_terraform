# locals{
# http_listener = [
#     {
#       name                           = "appgw_listener"
#       frontend_ip_configuration_name = "appGatewayFrontendIP-private"
#       frontend_port_name             = "appGatewayFrontendPort"
#       protocol                       = "Http"
#       host_name                      = "appgw"
#       require_sni                    = false
#     }
#   ]

#   backend_address_pools = [
#     {
#       name = "appgw_beap"
#     }
#   ]

#   backend_http_settings = [
#     {
#       name                  = "appgw_be-htst"
#       cookie_based_affinity = "Disabled"
#       path                  = "/path1/"
#       port                  = 80
#       protocol              = "Http"
#       request_timeout       = 60
#     }
#   ]

#   request_routing_rules = [
#     {
#       name                       = "appgw_rule"
#       rule_type                  = "Basic"
#       http_listener_name         = "appgw_listener"
#       backend_address_pool_name  = "appgw_beap"
#       backend_http_settings_name = "appgw_be-htst"
#       priority                   = 10
#     }
#   ]

#   probe =[
#     {
#       name                = "appgw_probe"
#       path                = "/path1/"
#       protocol            = "Http"
#       host                = "127.0.0.1"
#       interval            = 60
#       timeout             = 300
#       unhealthy_threshold = 5
#     }
#   ]

#   autoscale_configuration = {
#     min_capacity = 1
#     max_capacity = 2
#   }
# }