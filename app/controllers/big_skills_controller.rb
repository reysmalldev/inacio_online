class BigSkillsController < ApplicationController
  before_action :set_big_skill, only: %i[ show edit update destroy ]

  # GET /big_skills or /big_skills.json
  def index
    @big_skills = BigSkill.all
  end

  # GET /big_skills/1 or /big_skills/1.json
  def show
  end

  # GET /big_skills/new
  def new
    @big_skill = BigSkill.new
  end

  # GET /big_skills/1/edit
  def edit
  end

  # POST /big_skills or /big_skills.json
  def create
    @big_skill = BigSkill.new(big_skill_params)

    respond_to do |format|
      if @big_skill.save
        format.html { redirect_to @big_skill, notice: "Big skill was successfully created." }
        format.json { render :show, status: :created, location: @big_skill }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @big_skill.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /big_skills/1 or /big_skills/1.json
  def update
    respond_to do |format|
      if @big_skill.update(big_skill_params)
        format.html { redirect_to @big_skill, notice: "Big skill was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @big_skill }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @big_skill.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /big_skills/1 or /big_skills/1.json
  def destroy
    @big_skill.destroy!

    respond_to do |format|
      format.html { redirect_to big_skills_path, notice: "Big skill was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_big_skill
      @big_skill = BigSkill.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def big_skill_params
      params.expect(big_skill: [ :name, :icon_class_css ])
    end
end
