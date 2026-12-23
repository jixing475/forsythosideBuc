# project name ---------------------------------------------
library("usethis")
library("sinew")
# available::available("siyuan")
#  🚀 project init -------------------------------------------------------------
golem::create_golem(path = "~/Desktop/forsythosideBuc")

# 💫 golem: 01_start.R ------------------------------------------------------------
usethis::edit_file("dev/01_start.R")


#usethis::use_github(credentials = git2r::cred_ssh_key(), auth_token = usethis::github_token(), protocol = "https", private = FALSE)
#  🐱 Rstudio & github ------------------------------------------------------------
# Use git
usethis::use_pipe()
usethis::use_git()

# ignore data fold
stringr::str_glue("cat >> .gitignore <<EOF
analysis/data/*
*.Rproj

EOF") %>% system()


# + + Set Proxy =============================
system("env | grep -i proxy")
Sys.setenv(http_proxy="http://127.0.0.1:28809")
Sys.setenv(https_proxy="http://127.0.0.1:28809")
system("env | grep -i proxy")

# + + use github ==============================
usethis::use_github(protocol = "https")
system("git push -u origin master")

# + + Unset Proxy =============================
Sys.unsetenv("http_proxy")
Sys.unsetenv("https_proxy")
system("env | grep -i proxy")


#  🔨 drake ==============================
fs::dir_create("drake")
fs::file_create("drake/set_up.R")
fs::file_create("drake/plan.R")

# 📊analysis fold ==============================
rrtools::use_analysis(location = "top_level",
                      template = "paper.Rmd",
                      data_in_git = TRUE)


fs::dir_create("analysis/notebooks")
fs::dir_create("analysis/repo")
c("01_data_process.Rmd", "02_analysis.Rmd", "03_result_clean.Rmd") %>%
  purrr::walk(~ fs::file_create("analysis/notebooks", .x))
c("figures", "paper", "templates") %>%
  purrr::walk(~ fs::dir_delete(here::here("analysis", .x)))

# 📝 manuscript init -------------------------------------------------------------

# 方法 1: create new project by steve academic template

steveproj::create_project("ms")
rstudioapi::initializeProject("ms")


# 方法 2

# 这个博主写的非常的好
#[RMarkdown Template that Manages Academic Affiliations – docx or PDF output | The Lab-R-torian](http://labrtorian.com/2019/08/26/rmarkdown-template-that-manages-academic-affiliations/)


# 🛢 use data  ==============================

# Add the `raw files` (csv, excel, etc.) that you want to turn into your accessible datasets in raw-data fold.
# prep_data.R: In this file prepare your datasets.

fs::dir_create("raw-data")
fs::file_create("raw-data", "prep_data.R")
fs::dir_create("data")


# do some cleaning in prep_data.R file


# save this datasets in *.rda format to raw-data fold Pick the name carefully, as you will have to live with it for a long time.
# Then use the data
saveRDS(sportsdata, "data-raw/sportsdata.Rdata")
usethis::use_data(sportsdata, overwrite = TRUE)


#  📦  -------------------------------------------------------------

# ++ fusen -------------------------------------------------------------
# 使用 fusen 的好处是方便管理函数以及写测试
library(fusen)
fusen::add_dev_history() # add dev/dev_history.Rmd template
# delete chunk and code dont need:
# development, description, dir.create(here::here("inst"))
fusen::inflate(rmd = "dev/dev_history.Rmd")


# + + 解决函数 定义文件, 自动识别引入包的名字 -------------------------------------------------------------
# 1. usethis::use_r("vec_detect_keep")
# 2. run function in global env
# 3. select function name then use addin:createOxygen or ctrl + f


# + + 增添依赖包到 description file -------------------------------------------------------------
sinew::makeImport("R", format = "description") %>%
  stringr::str_remove("Imports: ") %>%
  manuscriptsR::string2vector(., ",") %>%
  purrr::walk(~ usethis::use_package(.x))

# + + 设置 install and restart 时自动编译文档 或者执行以下命令 -------------------------------------------------------------
devtools::check()
devtools::document()
devtools::build()
devtools::install()

# + + 检查代码规范化 -------------------------------------------------------------
goodpractice::gp()

# + + pkgdown ---------------------------------------------------
usethis::use_pkgdown()
usethis::use_pipe()
pkgdown::build_site()

## add article say by day
usethis::use_vignette("test")
pkgdown::build_article("test")
# 编译所有的
#pkgdown::build_articles()


# cheack list(检查清单) -------------------------------------------------------------
#remotes::install_github("DataStrategist/amitFuncs")
amitFuncs::packageMakerList()





