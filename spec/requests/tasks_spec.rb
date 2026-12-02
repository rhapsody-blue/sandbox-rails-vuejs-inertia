require "rails_helper"

RSpec.describe "Tasks" do
  let(:user) { create(:user) }

  before { sign_in user }

  describe "GET /" do
    it "renders the list with tasks newest first" do
      create(:task, owner: user, title: "Older", created_at: 2.days.ago)
      create(:task, owner: user, title: "Newer", created_at: 1.day.ago)

      get root_path

      expect(response).to have_http_status(:ok)
      expect_inertia.to render_component("Tasks/Index")
      expect(inertia.props[:tasks].pluck(:title)).to eq(%w[Newer Older])
    end

    it "sends each task in the shape the pages expect" do
      task = create(:task, owner: user, title: "Shape", description: nil, status: :in_progress)

      get root_path

      expect(inertia.props[:tasks]).to eq([ {
        "id" => task.id, "title" => "Shape", "description" => nil,
        "status" => "in_progress", "statusLabel" => "In progress"
      } ])
    end

    it "renders the HTML shell with the page data for a first visit" do
      get root_path

      expect(response.body).to match(%r{<script data-page="app" type="application/json" nonce="[^"]+">\{"component":"Tasks/Index"})
      expect(response.body).to include(%(<div id="app"></div>))
    end
  end

  describe "GET /tasks/:id" do
    it "renders the task" do
      task = create(:task, owner: user, title: "Visible task", status: :done)

      get task_path(task)

      expect_inertia.to render_component("Tasks/Show")
      expect(inertia.props[:task]).to include("title" => "Visible task", "statusLabel" => "Done")
    end

    it "renders Task not found for a missing task" do
      get task_path(SecureRandom.uuid)

      expect(response).to have_http_status(:not_found)
      expect_inertia.to render_component("Tasks/NotFound")
    end

    it "renders Task not found for a malformed ID" do
      get task_path("not-a-uuid")

      expect(response).to have_http_status(:not_found)
      expect_inertia.to render_component("Tasks/NotFound")
    end
  end

  describe "GET /tasks/:id/edit" do
    it "renders the form with the status options" do
      task = create(:task, owner: user)

      get edit_task_path(task)

      expect_inertia.to render_component("Tasks/Edit")
      expect(inertia.props[:statusOptions].pluck(:value)).to eq(%w[todo in_progress done])
    end
  end

  describe "POST /tasks" do
    it "creates a to-do task and redirects to it" do
      expect {
        post tasks_path, params: { task: { title: "  New task  ", description: "Details" } }
      }.to change(Task, :count).by(1)

      task = Task.last
      expect(task).to have_attributes(title: "New task", description: "Details", status: "todo")
      expect(response).to redirect_to(task_path(task))
    end

    it "accepts the JSON body Inertia sends" do
      post tasks_path, params: { task: { title: "From Vue" } }, as: :json

      expect(response).to redirect_to(task_path(Task.last))
    end

    it "redirects back to the form with the errors when invalid" do
      expect {
        post tasks_path, params: { task: { title: " " } }
      }.not_to change(Task, :count)

      expect(response).to redirect_to(new_task_path)
      follow_redirect!
      expect_inertia.to render_component("Tasks/New")
      expect(inertia.props[:errors]).to eq("title" => [ "Title is required" ])
    end

    it "rejects a request without task params" do
      post tasks_path, params: {}

      expect(response).to have_http_status(:bad_request)
    end
  end

  describe "PATCH /tasks/:id" do
    let(:task) { create(:task, owner: user, title: "Before") }

    it "updates the title and status" do
      patch task_path(task), params: { task: { title: "After", status: "in_progress" } }

      expect(response).to redirect_to(task_path(task))
      expect(task.reload).to have_attributes(title: "After", status: "in_progress")
    end

    it "redirects with 303 so Inertia follows with GET" do
      patch task_path(task), params: { task: { title: "After" } }, headers: { "X-Inertia" => "true" }

      expect(response).to have_http_status(:see_other)
    end

    it "ignores attributes that are not permitted" do
      patch task_path(task), params: { task: { title: "After", priority: "high" } }

      expect(task.reload.priority).to eq("medium")
    end

    it "redirects back to the form with the errors for an invalid status" do
      patch task_path(task), params: { task: { title: "After", status: "ARCHIVED" } }

      expect(response).to redirect_to(edit_task_path(task))
      follow_redirect!
      expect(inertia.props[:errors]).to eq("status" => [ "Status is not a valid status" ])
      expect(task.reload.title).to eq("Before")
    end

    it "renders Task not found when the task was deleted" do
      task.destroy!

      patch task_path(task), params: { task: { title: "Too late" } }

      expect(response).to have_http_status(:not_found)
      expect_inertia.to render_component("Tasks/NotFound")
    end
  end

  describe "DELETE /tasks/:id" do
    it "deletes the task and redirects to the list with 303" do
      task = create(:task, owner: user)

      expect { delete task_path(task) }.to change(Task, :count).by(-1)
      expect(response).to redirect_to(root_path)
      expect(response).to have_http_status(:see_other)
    end

    it "renders Task not found when the task was already deleted" do
      delete task_path(SecureRandom.uuid)

      expect(response).to have_http_status(:not_found)
      expect_inertia.to render_component("Tasks/NotFound")
    end
  end
end
