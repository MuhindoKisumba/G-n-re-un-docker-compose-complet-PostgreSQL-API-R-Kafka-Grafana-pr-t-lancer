FROM rocker/shiny

RUN R -e "install.packages(c('DBI','RPostgres','ggplot2'))"

COPY app.R /srv/shiny-server/

EXPOSE 3838
