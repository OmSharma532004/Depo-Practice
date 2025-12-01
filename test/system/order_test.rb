# require "application_system_test_case"

# class OrdersTest < ApplicationSystemTestCase
#   include ActiveJob::TestHelper  # <-- fix for perform_enqueued_jobs

#   test "check dynamic fields" do
#     visit store_index_url
#     click_on "Add to Cart", match: :first
#     click_on "Checkout"

#     # No fields visible initially
#     assert_no_selector "input[name='order[routing_number]']"
#     assert_no_selector "input[name='order[account_number]']"
#     assert_no_selector "input[name='order[credit_card_number]']"
#     assert_no_selector "input[name='order[expiration_date]']"
#     assert_no_selector "input[name='order[po_number]']"

#     # Selecting Check
#     select "Check", from: "Pay type"
#     assert_selector "input[name='order[routing_number]']", wait: 5
#     assert_selector "input[name='order[account_number]']", wait: 5
#     assert_no_selector "input[name='order[credit_card_number]']", wait: 5
#     assert_no_selector "input[name='order[expiration_date]']", wait: 5
#     assert_no_selector "input[name='order[po_number]']", wait: 5

#     # Selecting Credit Card
#     select "Credit card", from: "Pay type"
#     assert_no_selector "input[name='order[routing_number]']", wait: 5
#     assert_no_selector "input[name='order[account_number]']", wait: 5
#     assert_selector "input[name='order[credit_card_number]']", wait: 5
#     assert_selector "input[name='order[expiration_date]']", wait: 5
#     assert_no_selector "input[name='order[po_number]']", wait: 5

#     # Selecting Purchase Order
#     select "Purchase order", from: "Pay type"
#     assert_no_selector "input[name='order[routing_number]']", wait: 5
#     assert_no_selector "input[name='order[account_number]']", wait: 5
#     assert_no_selector "input[name='order[credit_card_number]']", wait: 5
#     assert_no_selector "input[name='order[expiration_date]']", wait: 5
#     assert_selector "input[name='order[po_number]']", wait: 5
#   end

#   test "check order and delivery" do
#     LineItem.delete_all
#     Order.delete_all

#     visit store_index_url
#     click_on "Add to Cart", match: :first
#     click_on "Checkout"

#     fill_in "order_name", with: "Dave Thomas"
#     fill_in "order_address", with: "123 Main Street"
#     fill_in "order_email", with: "dave@example.com"
#     select "Check", from: "Pay type"

#     fill_in "order_routing_number", with: "123456"
#     fill_in "order_account_number", with: "987654"

#     click_button "Place Order"

#     assert_text "Thank you for your order"

#     perform_enqueued_jobs  # now works because of ActiveJob::TestHelper

#     assert_performed_jobs 2

#     orders = Order.all
#     assert_equal 1, orders.size

#     order = orders.first
#     assert_equal "Dave Thomas", order.name
#     assert_equal "123 Main Street", order.address
#     assert_equal "dave@example.com", order.email
#     assert_equal "Check", order.pay_type
#     assert_equal 1, order.line_items.size

#     mail = ActionMailer::Base.deliveries.last
#     assert_equal ["dave@example.com"], mail.to
#     assert_equal "Sam Ruby <depot@example.com>", mail[:from].value
#     assert_equal "Pragmatic Store Order Confirmation", mail.subject
#   end
# end
