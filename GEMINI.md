# Mini Project Budget Tracker

This project is a "Mini Project Budget Tracker" developed as a full-stack Ruby on Rails application. Its purpose is to demonstrate good code quality and provide a functional code sample for an interview. It allows users to manage projects, assign staff to projects, track hours, and monitor project budgets against actual expenses.

## Tech Stack:
*   **Backend:** Ruby on Rails (Full-stack)
*   **Database:** SQLite3 (default for development, can be easily switched to PostgreSQL)
*   **Frontend:** ERB templates with basic HTML/CSS (Bootstrap was intended for styling, but paused for functionality)

## Building and Running:

To set up and run the application:

1.  **Clone the repository:**
    ```bash
    git clone <repository_url>
    cd monograph-sample
    ```
2.  **Install dependencies:**
    ```bash
    bundle install
    ```
3.  **Set up the database:**
    ```bash
    rails db:migrate
    ```
4.  **Start the Rails server:**
    ```bash
    rails s
    ```
    The application will be accessible at `http://localhost:3000`.

5.  **Run Tests:**
    ```bash
    rails test
    ```

## Data Model:

The application uses three main models:

*   **`Project`**: Represents a project with a name and a budget.
    *   `name`: `string`, `presence: true`, `uniqueness: true`
    *   `budget`: `decimal`, `presence: true`, `numericality: { greater_than_or_equal_to: 0 }`
    *   `has_many :assignments, dependent: :destroy`
    *   `has_many :staffs, through: :assignments`
    *   `total_expenses`: Calculates the sum of all assignment expenses for the project.
    *   `over_budget?`: Checks if the project's total expenses exceed its budget.

*   **`Staff`**: Represents a staff member with a name and an hourly rate.
    *   `name`: `string`, `presence: true`, `uniqueness: true`
    *   `rate`: `decimal`, `presence: true`, `numericality: { greater_than_or_equal_to: 0 }`
    *   `has_many :assignments, dependent: :destroy`
    *   `has_many :projects, through: :assignments`

*   **`Assignment`**: Links a staff member to a project for a certain number of hours.
    *   `project_id`: `references` to `Project`
    *   `staff_id`: `references` to `Staff`
    *   `hours`: `integer`, `presence: true`, `numericality: { only_integer: true, greater_than_or_equal_to: 0 }`
    *   `belongs_to :project`
    *   `belongs_to :staff`
    *   `expense`: Calculates the cost of the individual assignment (`hours * staff.rate`).

## Key Features:

*   **Project Management:** Create, view, edit, and delete projects.
*   **Staff Management:** Create, view, edit, and delete staff members.
*   **Assignment Management:** Assign staff to projects with specified hours.
*   **Budget Tracking:**
    *   Calculates total expenses for each project.
    *   Determines if a project is over budget.
    *   Displays remaining budget for projects.
*   **User-Friendly Forms:** Dynamic dropdowns for selecting projects and staff when creating assignments.
*   **Nested Resources:** Assignments are nested under projects for logical URL structure and streamlined workflow.
*   **Data Validation:** Ensures data integrity for all models.

## Future Enhancements:

*   **Enhanced UI/UX:** Implement a CSS framework (e.g., Bootstrap) for a more polished and responsive user interface.
*   **Authentication/Authorization:** Add user authentication and role-based authorization to restrict access.
*   **Reporting:** Generate reports on project expenses, staff utilization, and budget adherence.
*   **Time Tracking:** Integrate more detailed time tracking features for staff.
*   **Search and Filtering:** Implement search and filtering capabilities for projects, staff, and assignments.
*   **API Endpoints:** Develop JSON API endpoints for potential frontend integration (e.g., with Next.js).
*   **Error Handling:** More robust error handling and user feedback.
