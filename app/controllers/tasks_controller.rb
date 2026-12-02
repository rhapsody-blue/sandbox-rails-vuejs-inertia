class TasksController < InertiaController
  before_action :set_task, only: %i[show edit update destroy]

  # Unknown, malformed, or already deleted task IDs all render "Task not found."
  rescue_from ActiveRecord::RecordNotFound, with: :task_not_found

  def index
    render inertia: "Tasks/Index", props: {
      tasks: visible_tasks.newest_first.map { |task| task_props(task) }
    }
  end

  def show
    render inertia: "Tasks/Show", props: { task: task_props(@task) }
  end

  def new
    render inertia: "Tasks/New"
  end

  def edit
    render inertia: "Tasks/Edit", props: {
      task: task_props(@task),
      statusOptions: Task.status_options
    }
  end

  # Invalid forms redirect back with the errors (Inertia's validation flow).
  # The Vue form keeps the entered values and shows the messages.
  def create
    task = Current.user.tasks.build(task_params)

    if task.save
      redirect_to task
    else
      redirect_to new_task_path, inertia: { errors: inertia_errors(task) }
    end
  end

  def update
    if @task.update(task_params)
      redirect_to @task
    else
      redirect_to edit_task_path(@task), inertia: { errors: inertia_errors(@task) }
    end
  end

  def destroy
    @task.destroy!
    redirect_to root_path, status: :see_other
  end

  private
    # Tasks outside the user's scope raise RecordNotFound like missing ones,
    # so other users' task IDs are not disclosed.
    def set_task
      @task = visible_tasks.find(params.expect(:id))
    end

    def visible_tasks
      Task.visible_to(Current.user)
    end

    def task_params
      params.expect(task: %i[title description status])
    end

    # The JSON the pages receive (see app/frontend/types/task.ts).
    def task_props(task)
      {
        id: task.id,
        title: task.title,
        description: task.description,
        status: task.status,
        statusLabel: Task.human_status(task.status)
      }
    end

    def task_not_found
      render inertia: "Tasks/NotFound", status: :not_found
    end
end
