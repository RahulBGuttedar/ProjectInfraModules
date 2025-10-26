terraform {
  cloud{
    organization = "YamunaInfra"         
    workspaces {
      name = "createInfra"              
    }
  }
}
