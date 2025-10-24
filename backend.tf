terraform {
  backend "remote" {
    organization = "YamunaInfra"         
    workspaces {
      name = "createInfra"              
    }
  }
}