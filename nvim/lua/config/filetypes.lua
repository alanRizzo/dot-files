-- Reconocer Jenkinsfile y variantes (Jenkinsfile_*, Jenkinsfile.*) como Groovy
vim.filetype.add({
  pattern = {
    ["Jenkinsfile.*"] = "groovy",
    [".*Jenkinsfile"] = "groovy",
  },
  filename = {
    ["Jenkinsfile"] = "groovy",
  },
})
