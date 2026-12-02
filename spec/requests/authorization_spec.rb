require "rails_helper"

RSpec.describe "Task authorization" do
  let(:alice) { create(:user) }
  let(:bob) { create(:user) }
  let!(:alices_task) { create(:task, owner: alice, title: "Alice's task") }
  let!(:bobs_task) { create(:task, owner: bob, title: "Bob's task") }

  def listed_titles
    get root_path
    inertia.props[:tasks].pluck("title")
  end

  context "as a regular user" do
    before { sign_in alice }

    it "lists only the user's own tasks" do
      expect(listed_titles).to eq([ "Alice's task" ])
    end

    it "treats another user's task like a missing one" do
      get task_path(bobs_task)
      expect(response).to have_http_status(:not_found)
      expect_inertia.to render_component("Tasks/NotFound")

      get edit_task_path(bobs_task)
      expect(response).to have_http_status(:not_found)

      patch task_path(bobs_task), params: { task: { title: "Hijacked" } }
      expect(response).to have_http_status(:not_found)

      delete task_path(bobs_task)
      expect(response).to have_http_status(:not_found)

      expect(bobs_task.reload.title).to eq("Bob's task")
    end

    it "creates tasks owned by the current user, ignoring owner_id" do
      post tasks_path, params: { task: { title: "Mine", owner_id: bob.id } }

      expect(Task.find_by!(title: "Mine").owner).to eq(alice)
    end
  end

  context "as an admin" do
    before { sign_in create(:user, :admin) }

    it "lists every task" do
      expect(listed_titles).to contain_exactly("Alice's task", "Bob's task")
    end

    it "shares the admin flag for the sidebar" do
      get root_path

      expect(inertia.props[:currentUser]).to include("admin" => true)
    end

    it "updates and deletes other users' tasks" do
      patch task_path(bobs_task), params: { task: { title: "Edited by admin" } }
      expect(bobs_task.reload.title).to eq("Edited by admin")

      expect { delete task_path(alices_task) }.to change(Task, :count).by(-1)
    end
  end

  it "applies a role change on the next request" do
    sign_in alice
    alice.update!(role: :admin)

    expect(listed_titles).to include("Bob's task")
  end
end
