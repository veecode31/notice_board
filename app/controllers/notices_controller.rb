class NoticesController < ApplicationController

  # GET /notices
  def index
    @notices = Notice.ordered.by_category(params[:category])
    @categories = Notice::CATEGORIES
    @selected_category = params[:category]
  end

  # GET /notices/:id
  def show
    @notice = Notice.find(params[:id])
  end

  # GET /notices/new
  def new
    @notice = Notice.new
    @categories = Notice::CATEGORIES
  end

  # POST /notices
  def create
    @notice = Notice.new(notice_params)
    if @notice.save
      redirect_to notices_path, notice: "Notice posted successfully!"
    else
      @categories = Notice::CATEGORIES
      flash.now[:alert] = "Please fix the errors below."
      render :new, status: :unprocessable_entity
    end
  end

  # DELETE /notices/:id
  def destroy
    @notice = Notice.find(params[:id])
    @notice.destroy
    redirect_to notices_path, notice: "Notice deleted."
  end

  private

  def notice_params
    params.require(:notice).permit(:title, :body, :author_name, :category, :pinned)
  end

end