require "test_helper"

class AssignmentTest < ActiveSupport::TestCase
  test "expense calculates correctly" do
    assignment = assignments(:one)
    expected_expense = assignment.hours * assignment.staff.rate
    assert_equal expected_expense, assignment.expense
  end
end
