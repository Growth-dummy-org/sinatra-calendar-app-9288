# Ruby Sinatra calendar app (build variant 2)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-calendar-123"

ITEMS = []

get "/calendars" do
  ITEMS.join("\n")
end

post "/calendars" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
