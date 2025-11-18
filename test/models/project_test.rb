require "test_helper"

class ProjectTest < ActiveSupport::TestCase
  test "total_expenses calculates correctly" do
    project = projects(:one)
    # project_one has assignment_for_project_one: 10 hours * john.rate (50.00) = 500.00
    assert_equal 500.00, project.total_expenses
  end

  test "over_budget? returns true when over budget" do
    project = projects(:over_budget)
    # project_over_budget has assignment_for_over_budget_project: 3 hours * john.rate (50.00) = 150.00
    # project_over_budget budget is 100.00, so 150.00 > 100.00, should be true
    assert project.over_budget?
  end

  test "over_budget? returns false when under budget" do
    project = projects(:one)
    # project_one total_expenses is 500.00, budget is 1000.00, so 500.00 <= 1000.00, should be false
    assert_not project.over_budget?
  end
end
